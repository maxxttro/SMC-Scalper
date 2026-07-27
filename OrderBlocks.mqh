//+------------------------------------------------------------------+
//|                       OrderBlocks.mqh                            |
//|              Smart Money Concepts Scalper EA                     |
//+------------------------------------------------------------------+
#ifndef __ORDERBLOCKS_MQH__
#define __ORDERBLOCKS_MQH__

//====================================================
// Reset Order Block
//====================================================

void ResetOrderBlock(OrderBlock &ob)
{
   ob.Type  = ZONE_NONE;
   ob.High  = 0.0;
   ob.Low   = 0.0;
   ob.Time  = 0;
   ob.Valid = false;
}

//====================================================
// Reset All Order Blocks
//====================================================

void ResetOrderBlocks()
{
   ResetOrderBlock(BullOrderBlock);
   ResetOrderBlock(BearOrderBlock);
}

//====================================================
// Order Block Size
//====================================================

double GetOrderBlockSize(const OrderBlock &ob)
{
   if(!ob.Valid)
      return(0.0);

   return(PriceToPips(ob.High - ob.Low));
}

//====================================================
// Size Validation
//====================================================

bool IsOrderBlockSizeValid(const OrderBlock &ob)
{
   if(!ob.Valid)
      return(false);

   return(GetOrderBlockSize(ob) >= InpOrderBlockMinSize);
}

//====================================================
// Lookback Validation
//====================================================

bool IsOrderBlockFresh(const OrderBlock &ob)
{
   if(!ob.Valid)
      return(false);

   int bars = ArraySize(Rates);

   for(int i=0; i<bars; i++)
   {
      if(Rates[i].time != ob.Time)
         continue;

      return(i <= InpOrderBlockLookback);
   }

   return(false);
}

//====================================================
// Bullish Order Block Search
//====================================================

bool FindBullishOrderBlock()
{
   ResetOrderBlock(BullOrderBlock);

   if(!Context.BullishBOS)
      return(false);

   int start = Context.LastSwingHighIndex;

   if(start < 1)
      return(false);

   for(int i=start; i>=1; i--)
   {
      if(Rates[i].close >= Rates[i].open)
         continue;

      BullOrderBlock.Type  = ZONE_BULLISH;
      BullOrderBlock.High  = Rates[i].high;
      BullOrderBlock.Low   = Rates[i].low;
      BullOrderBlock.Time  = Rates[i].time;
      BullOrderBlock.Valid = true;

      return(true);
   }

   return(false);
}

//====================================================
// Bearish Order Block Search
//====================================================

bool FindBearishOrderBlock()
{
   ResetOrderBlock(BearOrderBlock);

   if(!Context.BearishBOS)
      return(false);

   int start = Context.LastSwingLowIndex;

   if(start < 1)
      return(false);

   for(int i=start; i>=1; i--)
   {
      if(Rates[i].close <= Rates[i].open)
         continue;

      BearOrderBlock.Type  = ZONE_BEARISH;
      BearOrderBlock.High  = Rates[i].high;
      BearOrderBlock.Low   = Rates[i].low;
      BearOrderBlock.Time  = Rates[i].time;
      BearOrderBlock.Valid = true;

      return(true);
   }

   return(false);
}
//====================================================
// Price Inside Bullish Order Block
//====================================================

bool IsInsideBullOrderBlock()
{
   if(!BullOrderBlock.Valid)
      return(false);

   double price = GetBid();

   return(price >= BullOrderBlock.Low &&
          price <= BullOrderBlock.High);
}

//====================================================
// Price Inside Bearish Order Block
//====================================================

bool IsInsideBearOrderBlock()
{
   if(!BearOrderBlock.Valid)
      return(false);

   double price = GetBid();

   return(price >= BearOrderBlock.Low &&
          price <= BearOrderBlock.High);
}

//====================================================
// Bullish Order Block Retest
//====================================================

bool IsBullOrderBlockRetest()
{
   if(!BullOrderBlock.Valid)
      return(false);

   return(Rates[0].low  <= BullOrderBlock.High &&
          Rates[0].high >= BullOrderBlock.Low);
}

//====================================================
// Bearish Order Block Retest
//====================================================

bool IsBearOrderBlockRetest()
{
   if(!BearOrderBlock.Valid)
      return(false);

   return(Rates[0].low  <= BearOrderBlock.High &&
          Rates[0].high >= BearOrderBlock.Low);
}

//====================================================
// Validate Bullish Order Block
//====================================================

bool ValidateBullOrderBlock()
{
   if(!BullOrderBlock.Valid)
      return(false);

   if(!IsOrderBlockSizeValid(BullOrderBlock))
   {
      BullOrderBlock.Valid = false;
      return(false);
   }

   if(!IsOrderBlockFresh(BullOrderBlock))
   {
      BullOrderBlock.Valid = false;
      return(false);
   }

   return(true);
}

//====================================================
// Validate Bearish Order Block
//====================================================

bool ValidateBearOrderBlock()
{
   if(!BearOrderBlock.Valid)
      return(false);

   if(!IsOrderBlockSizeValid(BearOrderBlock))
   {
      BearOrderBlock.Valid = false;
      return(false);
   }

   if(!IsOrderBlockFresh(BearOrderBlock))
   {
      BearOrderBlock.Valid = false;
      return(false);
   }

   return(true);
}
//====================================================
// Update Bullish Order Block
//====================================================

bool UpdateBullOrderBlock()
{
   ResetOrderBlock(BullOrderBlock);

   if(!FindBullishOrderBlock())
      return(false);

   return(ValidateBullOrderBlock());
}

//====================================================
// Update Bearish Order Block
//====================================================

bool UpdateBearOrderBlock()
{
   ResetOrderBlock(BearOrderBlock);

   if(!FindBearishOrderBlock())
      return(false);

   return(ValidateBearOrderBlock());
}

//====================================================
// Update All Order Blocks
//====================================================

void UpdateOrderBlocks()
{
   ResetOrderBlocks();

   if(!InpUseOrderBlocks)
      return;

   if(Context.BullishBias)
      UpdateBullOrderBlock();

   if(Context.BearishBias)
      UpdateBearOrderBlock();
}

//====================================================
// Bullish Order Block Ready
//====================================================

bool IsBullOrderBlockReady()
{
   if(!BullOrderBlock.Valid)
      return(false);

   if(!IsInsideBullOrderBlock())
      return(false);

   if(!IsBullOrderBlockRetest())
      return(false);

   return(true);
}

//====================================================
// Bearish Order Block Ready
//====================================================

bool IsBearOrderBlockReady()
{
   if(!BearOrderBlock.Valid)
      return(false);

   if(!IsInsideBearOrderBlock())
      return(false);

   if(!IsBearOrderBlockRetest())
      return(false);

   return(true);
}

#endif // __ORDERBLOCKS_MQH__