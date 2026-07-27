//+------------------------------------------------------------------+
//|                           Utils.mqh                              |
//|                 Smart Money Concepts Scalper EA                  |
//+------------------------------------------------------------------+
#ifndef __UTILS_MQH__
#define __UTILS_MQH__

#include "Globals.mqh"

//====================================================
// Price Helpers
//====================================================

double NormalizePrice(double price)
{
   return NormalizeDouble(price,Runtime.Digits);
}

double PipToPrice(double pips)
{
   return pips*Runtime.Pip;
}

double PriceToPips(double price)
{
   if(Runtime.Pip<=0.0)
      return(0.0);

   return(price/Runtime.Pip);
}

//====================================================
// Prices
//====================================================

double GetBid()
{
   return(SymbolInfoDouble(_Symbol,SYMBOL_BID));
}

double GetAsk()
{
   return(SymbolInfoDouble(_Symbol,SYMBOL_ASK));
}

double GetMidPrice()
{
   return((GetBid()+GetAsk())*0.5);
}

//====================================================
// Spread
//====================================================

double GetSpreadPips()
{
   return(PriceToPips(GetAsk()-GetBid()));
}

bool IsSpreadAcceptable()
{
   return(GetSpreadPips()<=InpMaxSpreadPips);
}

//====================================================
// Time
//====================================================

datetime GetCurrentBarTime()
{
   return(iTime(_Symbol,InpTimeframe,0));
}

bool IsNewBar()
{
   datetime bar=GetCurrentBarTime();

   if(bar!=Runtime.LastBarTime)
   {
      Runtime.LastBarTime=bar;
      Runtime.NewBar=true;
      return(true);
   }

   Runtime.NewBar=false;
   return(false);
}

//====================================================
// Rates
//====================================================

bool UpdateRates(int bars=300)
{
   ArraySetAsSeries(Rates,true);

   int copied=CopyRates(_Symbol,InpTimeframe,0,bars,Rates);

   return(copied>0);
}

//====================================================
// Trading Session
//====================================================

bool IsTradingSession()
{
   if(!InpUseSessionFilter)
      return(true);

   MqlDateTime tm;
   TimeToStruct(TimeCurrent(),tm);

   if(InpSessionStartHour<=InpSessionEndHour)
      return(tm.hour>=InpSessionStartHour &&
             tm.hour<InpSessionEndHour);

   return(tm.hour>=InpSessionStartHour ||
          tm.hour<InpSessionEndHour);
}
//====================================================
// Position
//====================================================

bool HasOpenPosition()
{
   return(PositionSelect(_Symbol));
}

ENUM_POSITION_TYPE GetPositionType()
{
   if(!PositionSelect(_Symbol))
      return((ENUM_POSITION_TYPE)-1);

   return((ENUM_POSITION_TYPE)PositionGetInteger(POSITION_TYPE));
}

//====================================================
// Lot
//====================================================

double RoundLot(double lots)
{
   double step = CurrentSymbolData.LotStep;
   double min  = CurrentSymbolData.MinLot;
   double max  = CurrentSymbolData.MaxLot;

   if(step<=0.0)
      return(lots);

   lots = MathMax(min,lots);
   lots = MathMin(max,lots);

   lots = MathRound(lots/step)*step;

   return(NormalizeDouble(lots,2));
}

//====================================================
// Account
//====================================================

double GetBalance()
{
   return(AccountInfo.Balance());
}

double GetEquity()
{
   return(AccountInfo.Equity());
}

double GetFreeMargin()
{
   return(AccountInfo.FreeMargin());
}

//====================================================
// Trade
//====================================================

bool IsTradeAllowed()
{
   if(!ExpertReady)
      return(false);

   if(!CurrentSymbolData.Tradable)
      return(false);

   if(TerminalInfoInteger(TERMINAL_TRADE_ALLOWED)==0)
      return(false);

   if(MQLInfoInteger(MQL_TRADE_ALLOWED)==0)
      return(false);

   if(!IsSpreadAcceptable())
      return(false);

   if(!IsTradingSession())
      return(false);

   return(true);
}

//====================================================
// Reject Counters
//====================================================

void IncreaseRejectCounter(ENUM_REJECT_REASON reason)
{
   switch(reason)
   {
      case REJECT_TREND:
         Rejects.Trend++;
         break;

      case REJECT_STRUCTURE:
         Rejects.Structure++;
         break;

      case REJECT_ORDERBLOCK:
         Rejects.OrderBlock++;
         break;

      case REJECT_FVG:
         Rejects.FVG++;
         break;

      case REJECT_LIQUIDITY:
         Rejects.Liquidity++;
         break;

      case REJECT_OTE:
         Rejects.OTE++;
         break;

      case REJECT_VOLUME:
         Rejects.Volume++;
         break;

      case REJECT_SPREAD:
         Rejects.Spread++;
         break;

      case REJECT_SESSION:
         Rejects.Session++;
         break;

      case REJECT_RISK:
         Rejects.Risk++;
         break;

      case REJECT_POSITION:
         Rejects.Position++;
         break;

      default:
         break;
   }
}

//====================================================
// Statistics
//====================================================

void IncreaseSignalCounter(bool buy)
{
   Stats.TotalSignals++;

   if(buy)
      Stats.BuySignals++;
   else
      Stats.SellSignals++;
}

void IncreaseTradeCounter()
{
   Stats.TotalTrades++;
}

//====================================================
// Debug
//====================================================

void PrintDebug(string message)
{
   if(!InpEnableDebug)
      return;

   DebugInfo.LastMessage = message;

   Print("[DEBUG] ",message);
}

void PrintReject(ENUM_REJECT_REASON reason,string message)
{
   if(!InpEnableDebug)
      return;

   DebugInfo.LastRejectReason = reason;
   DebugInfo.LastMessage      = message;

   IncreaseRejectCounter(reason);

   Print("[REJECT] ",message);
}

//====================================================
// Helpers
//====================================================

void ResetCurrentSignal()
{
   ResetTradeSignal(CurrentSignal);
}

bool RefreshMarket()
{
   return(UpdateRates());
}

//====================================================
// End
//====================================================

#endif // __UTILS_MQH__