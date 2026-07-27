//+------------------------------------------------------------------+
//|                     MarketStructure.mqh                          |
//|                 Smart Money Concepts Scalper EA                  |
//|                           Part 1 / 4                             |
//+------------------------------------------------------------------+
#ifndef __MARKETSTRUCTURE_MQH__
#define __MARKETSTRUCTURE_MQH__

#include "Utils.mqh"
#include "Indicators.mqh"

//====================================================
// Is Swing High
//====================================================

bool IsSwingHigh(const int shift,const int length)
{
   if(shift < length)
      return(false);

   if(shift + length >= ArraySize(Rates))
      return(false);

   const double high = Rates[shift].high;

   for(int i=1;i<=length;i++)
   {
      if(high <= Rates[shift-i].high)
         return(false);

      if(high <= Rates[shift+i].high)
         return(false);
   }

   return(true);
}

//====================================================
// Is Swing Low
//====================================================

bool IsSwingLow(const int shift,const int length)
{
   if(shift < length)
      return(false);

   if(shift + length >= ArraySize(Rates))
      return(false);

   const double low = Rates[shift].low;

   for(int i=1;i<=length;i++)
   {
      if(low >= Rates[shift-i].low)
         return(false);

      if(low >= Rates[shift+i].low)
         return(false);
   }

   return(true);
}

//====================================================
// Find External Swings
//====================================================

bool FindExternalSwings()
{
   Context.LastSwingHigh = 0.0;
   Context.LastSwingLow  = 0.0;

   Context.LastSwingHighIndex = -1;
   Context.LastSwingLowIndex  = -1;

   bool highFound = false;
   bool lowFound  = false;

   for(int i=InpSwingLength+1; i<ArraySize(Rates)-InpSwingLength; i++)
   {
      if(!highFound && IsSwingHigh(i,InpSwingLength))
      {
         Context.LastSwingHigh      = Rates[i].high;
         Context.LastSwingHighIndex = i;
         Context.LastSwingHighTime  = Rates[i].time;

         highFound = true;
      }

      if(!lowFound && IsSwingLow(i,InpSwingLength))
      {
         Context.LastSwingLow      = Rates[i].low;
         Context.LastSwingLowIndex = i;
         Context.LastSwingLowTime  = Rates[i].time;

         lowFound = true;
      }

      if(highFound && lowFound)
         break;
   }

   return(highFound && lowFound);
}
//====================================================
// Find Internal Trend
//====================================================

void FindInternalStructure()
{
   Context.InternalBullish = false;
   Context.InternalBearish = false;

   double lastHigh = 0.0;
   double lastLow  = 0.0;

   bool highFound = false;
   bool lowFound  = false;

   for(int i=InpInternalSwingLength+1; i<ArraySize(Rates)-InpInternalSwingLength; i++)
   {
      if(!highFound && IsSwingHigh(i,InpInternalSwingLength))
      {
         lastHigh = Rates[i].high;
         highFound = true;
      }

      if(!lowFound && IsSwingLow(i,InpInternalSwingLength))
      {
         lastLow = Rates[i].low;
         lowFound = true;
      }

      if(highFound && lowFound)
         break;
   }

   if(highFound && GetBid() > lastHigh)
      Context.InternalBullish = true;

   if(lowFound && GetBid() < lastLow)
      Context.InternalBearish = true;
}

//====================================================
// Detect Break Of Structure
//====================================================

void DetectBOS()
{
   Context.BullishBOS = false;
   Context.BearishBOS = false;

   if(!InpUseBOS)
      return;

   if(Context.LastSwingHigh > 0.0)
   {
      if(GetBid() > Context.LastSwingHigh)
      {
         Context.BullishBOS = true;
         Context.LastBOSLevel = Context.LastSwingHigh;
      }
   }

   if(Context.LastSwingLow > 0.0)
   {
      if(GetBid() < Context.LastSwingLow)
      {
         Context.BearishBOS = true;
         Context.LastBOSLevel = Context.LastSwingLow;
      }
   }
}
//====================================================
// Detect Change Of Character
//====================================================

void DetectCHOCH()
{
   Context.BullishCHOCH = false;
   Context.BearishCHOCH = false;

   if(!InpUseCHOCH)
      return;

   // Зміна з ведмежого на бичачий
   if(Context.Trend == TREND_BEARISH &&
      Context.BullishBOS)
   {
      Context.BullishCHOCH = true;
      Context.LastCHOCHLevel = Context.LastSwingHigh;
   }

   // Зміна з бичачого на ведмежий
   if(Context.Trend == TREND_BULLISH &&
      Context.BearishBOS)
   {
      Context.BearishCHOCH = true;
      Context.LastCHOCHLevel = Context.LastSwingLow;
   }
}

//====================================================
// Update Trend
//====================================================

void UpdateTrend()
{
   // Якщо відбувся CHOCH — він має найвищий пріоритет
   if(Context.BullishCHOCH)
   {
      Context.Trend = TREND_BULLISH;
      return;
   }

   if(Context.BearishCHOCH)
   {
      Context.Trend = TREND_BEARISH;
      return;
   }

   // Якщо CHOCH немає — використовуємо BOS
   if(Context.BullishBOS)
   {
      Context.Trend = TREND_BULLISH;
      return;
   }

   if(Context.BearishBOS)
   {
      Context.Trend = TREND_BEARISH;
      return;
   }
}

//====================================================
// Update Bias
//====================================================

void UpdateBias()
{
   Context.BullishBias = false;
   Context.BearishBias = false;

   if(Context.Trend == TREND_BULLISH)
      Context.BullishBias = true;

   if(Context.Trend == TREND_BEARISH)
      Context.BearishBias = true;

   // Internal Structure має підтверджувати напрямок
   if(Context.BullishBias && !Context.InternalBullish)
      Context.BullishBias = false;

   if(Context.BearishBias && !Context.InternalBearish)
      Context.BearishBias = false;
}
//====================================================
// Update Structure
//====================================================

void UpdateStructure()
{
   Context.Structure = STRUCTURE_NONE;

   if(Context.BullishCHOCH || Context.BearishCHOCH)
   {
      Context.Structure = STRUCTURE_CHOCH;
      return;
   }

   if(Context.BullishBOS || Context.BearishBOS)
   {
      Context.Structure = STRUCTURE_BOS;
      return;
   }
}

//====================================================
// Update Market Structure
//====================================================

bool UpdateMarketStructure()
{
   if(!UpdateRates())
      return(false);

   ResetMarketContext(Context);

   if(!FindExternalSwings())
      return(false);

   FindInternalStructure();

   DetectBOS();

   DetectCHOCH();

   UpdateTrend();

   UpdateBias();

   UpdateStructure();

   Context.ReadyForBuy =
      Context.BullishBias &&
      Context.BullishBOS &&
      !Context.BearishCHOCH;

   Context.ReadyForSell =
      Context.BearishBias &&
      Context.BearishBOS &&
      !Context.BullishCHOCH;

   return(true);
}

#endif // __MARKETSTRUCTURE_MQH__