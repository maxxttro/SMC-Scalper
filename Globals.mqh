//+------------------------------------------------------------------+
//|                          Globals.mqh                             |
//|                 Smart Money Concepts Scalper EA                  |
//|                        Part 1 / 2                                |
//+------------------------------------------------------------------+
#ifndef __GLOBALS_MQH__
#define __GLOBALS_MQH__

#include "Types.mqh"
#include "Inputs.mqh"

#include <Trade/Trade.mqh>
#include <Trade/PositionInfo.mqh>
#include <Trade/AccountInfo.mqh>
#include <Trade/SymbolInfo.mqh>

//====================================================
// Trade Classes
//====================================================

CTrade         TradeEngine;
CPositionInfo  PositionInfo;
CAccountInfo   AccountInfo;
CSymbolInfo    CurrentSymbol;

//====================================================
// Indicator Handles
//====================================================

int EMAHandle  = INVALID_HANDLE;
int MACDHandle = INVALID_HANDLE;
int ADXHandle  = INVALID_HANDLE;
int ATRHandle  = INVALID_HANDLE;

//====================================================
// Indicator Buffers
//====================================================

double EMABuffer[];

double MACDMainBuffer[];
double MACDSignalBuffer[];
double MACDHistogramBuffer[];

double ADXBuffer[];
double PlusDIBuffer[];
double MinusDIBuffer[];

double ATRBuffer[];

//====================================================
// Rates
//====================================================

MqlRates Rates[];

//====================================================
// Runtime Objects
//====================================================

RuntimeState Runtime;

MarketContext Context;

IndicatorValues Indicators;

TradeSignal CurrentSignal;

RiskData Risk;

SessionInfo Session;

PositionState Position;

StatisticsData Stats;

DebugData DebugInfo;

RejectCounters Rejects;

SymbolData CurrentSymbolData;

TradeResultData LastTradeResult;

//====================================================
// Swing Points
//====================================================

SwingPoint LastSwingHigh;
SwingPoint LastSwingLow;

SwingPoint PreviousSwingHigh;
SwingPoint PreviousSwingLow;

//====================================================
// Market Structures
//====================================================

InternalStructure InternalStructureData;

ExternalStructure ExternalStructureData;

//====================================================
// Smart Money Objects
//====================================================

OrderBlock BullOrderBlock;
OrderBlock BearOrderBlock;

FairValueGap BullFVG;
FairValueGap BearFVG;

LiquiditySweep BullLiquidity;
LiquiditySweep BearLiquidity;

OTEZone BullOTE;
OTEZone BearOTE;

//====================================================
// Expert State
//====================================================

bool ExpertReady=false;
//====================================================
// Reset Globals
//====================================================

void ResetGlobals()
{
   ResetMarketContext(Context);
   ResetTradeSignal(CurrentSignal);
   ResetStatistics(Stats);
   ResetRejectCounters(Rejects);

   ResetSwingPoint(LastSwingHigh);
   ResetSwingPoint(LastSwingLow);
   ResetSwingPoint(PreviousSwingHigh);
   ResetSwingPoint(PreviousSwingLow);

   Runtime.Initialized=false;
   Runtime.NewBar=false;
   Runtime.LastBarTime=0;
   Runtime.LastTicket=0;

   Runtime.Digits=0;
   Runtime.Point=0.0;
   Runtime.Pip=0.0;
   Runtime.TickSize=0.0;
   Runtime.TickValue=0.0;

   ExpertReady=false;

   EMAHandle=INVALID_HANDLE;
   MACDHandle=INVALID_HANDLE;
   ADXHandle=INVALID_HANDLE;
   ATRHandle=INVALID_HANDLE;

   ArrayFree(Rates);

   ArrayFree(EMABuffer);

   ArrayFree(MACDMainBuffer);
   ArrayFree(MACDSignalBuffer);
   ArrayFree(MACDHistogramBuffer);

   ArrayFree(ADXBuffer);
   ArrayFree(PlusDIBuffer);
   ArrayFree(MinusDIBuffer);

   ArrayFree(ATRBuffer);
}

//====================================================
// Release Indicator Handles
//====================================================

void ReleaseIndicatorHandles()
{
   if(EMAHandle!=INVALID_HANDLE)
   {
      IndicatorRelease(EMAHandle);
      EMAHandle=INVALID_HANDLE;
   }

   if(MACDHandle!=INVALID_HANDLE)
   {
      IndicatorRelease(MACDHandle);
      MACDHandle=INVALID_HANDLE;
   }

   if(ADXHandle!=INVALID_HANDLE)
   {
      IndicatorRelease(ADXHandle);
      ADXHandle=INVALID_HANDLE;
   }

   if(ATRHandle!=INVALID_HANDLE)
   {
      IndicatorRelease(ATRHandle);
      ATRHandle=INVALID_HANDLE;
   }
}

//====================================================
// Initialize Runtime
//====================================================

bool InitializeRuntime()
{
   if(!CurrentSymbol.Name(_Symbol))
      return(false);

   Runtime.Initialized=true;
   Runtime.NewBar=false;
   Runtime.LastBarTime=0;
   Runtime.LastTicket=0;

   Runtime.Digits=CurrentSymbol.Digits();
   Runtime.Point=CurrentSymbol.Point();

   if(Runtime.Digits==3 || Runtime.Digits==5)
      Runtime.Pip=Runtime.Point*10.0;
   else
      Runtime.Pip=Runtime.Point;

   Runtime.TickSize=CurrentSymbol.TickSize();
   Runtime.TickValue=CurrentSymbol.TickValue();

   CurrentSymbolData.Name=_Symbol;
   CurrentSymbolData.Digits=Runtime.Digits;
   CurrentSymbolData.Point=Runtime.Point;
   CurrentSymbolData.TickSize=Runtime.TickSize;
   CurrentSymbolData.TickValue=Runtime.TickValue;

   CurrentSymbolData.ContractSize=CurrentSymbol.ContractSize();

   CurrentSymbolData.MinLot=CurrentSymbol.LotsMin();
   CurrentSymbolData.MaxLot=CurrentSymbol.LotsMax();
   CurrentSymbolData.LotStep=CurrentSymbol.LotsStep();

   CurrentSymbolData.StopsLevel=
      (double)SymbolInfoInteger(_Symbol,SYMBOL_TRADE_STOPS_LEVEL);

   ENUM_SYMBOL_TRADE_MODE trade_mode =
   (ENUM_SYMBOL_TRADE_MODE)SymbolInfoInteger(_Symbol,SYMBOL_TRADE_MODE);

CurrentSymbolData.Tradable =
   (trade_mode != SYMBOL_TRADE_MODE_DISABLED);

   ArraySetAsSeries(Rates,true);

   ArraySetAsSeries(EMABuffer,true);

   ArraySetAsSeries(MACDMainBuffer,true);
   ArraySetAsSeries(MACDSignalBuffer,true);
   ArraySetAsSeries(MACDHistogramBuffer,true);

   ArraySetAsSeries(ADXBuffer,true);
   ArraySetAsSeries(PlusDIBuffer,true);
   ArraySetAsSeries(MinusDIBuffer,true);

   ArraySetAsSeries(ATRBuffer,true);

   ExpertReady=true;

   return(true);
}

//====================================================
// Is Expert Ready
//====================================================

bool IsExpertReady()
{
   return(ExpertReady);
}

//====================================================
// End
//====================================================

#endif // __GLOBALS_MQH__