//+------------------------------------------------------------------+
//|                        Indicators.mqh                            |
//|                 Smart Money Concepts Scalper EA                  |
//+------------------------------------------------------------------+
#ifndef __INDICATORS_MQH__
#define __INDICATORS_MQH__

#include "Globals.mqh"
#include "Utils.mqh"

//====================================================
// Initialize Indicators
//====================================================

bool InitializeIndicators()
{
   EMAHandle=iMA(
      _Symbol,
      InpTimeframe,
      InpEMAPeriod,
      0,
      MODE_EMA,
      PRICE_CLOSE);

   if(EMAHandle==INVALID_HANDLE)
   {
      Print("EMA initialization failed");
      return(false);
   }

   MACDHandle=iMACD(
      _Symbol,
      InpTimeframe,
      InpMACDFast,
      InpMACDSlow,
      InpMACDSignal,
      PRICE_CLOSE);

   if(MACDHandle==INVALID_HANDLE)
   {
      Print("MACD initialization failed");
      return(false);
   }

   ADXHandle=iADX(
      _Symbol,
      InpTimeframe,
      InpADXPeriod);

   if(ADXHandle==INVALID_HANDLE)
   {
      Print("ADX initialization failed");
      return(false);
   }

   ATRHandle=iATR(
      _Symbol,
      InpTimeframe,
      InpATRPeriod);

   if(ATRHandle==INVALID_HANDLE)
   {
      Print("ATR initialization failed");
      return(false);
   }

   ArraySetAsSeries(EMABuffer,true);

   ArraySetAsSeries(MACDMainBuffer,true);
   ArraySetAsSeries(MACDSignalBuffer,true);
   ArraySetAsSeries(MACDHistogramBuffer,true);

   ArraySetAsSeries(ADXBuffer,true);
   ArraySetAsSeries(PlusDIBuffer,true);
   ArraySetAsSeries(MinusDIBuffer,true);

   ArraySetAsSeries(ATRBuffer,true);

   return(true);
}

//====================================================
// Release
//====================================================

void ReleaseIndicators()
{
   if(EMAHandle!=INVALID_HANDLE)
      IndicatorRelease(EMAHandle);

   if(MACDHandle!=INVALID_HANDLE)
      IndicatorRelease(MACDHandle);

   if(ADXHandle!=INVALID_HANDLE)
      IndicatorRelease(ADXHandle);

   if(ATRHandle!=INVALID_HANDLE)
      IndicatorRelease(ATRHandle);

   EMAHandle=INVALID_HANDLE;
   MACDHandle=INVALID_HANDLE;
   ADXHandle=INVALID_HANDLE;
   ATRHandle=INVALID_HANDLE;
}

//====================================================
// Copy EMA
//====================================================

bool UpdateEMA()
{
   if(CopyBuffer(EMAHandle,0,0,3,EMABuffer)<3)
      return(false);

   Indicators.EMA=EMABuffer[0];

   return(true);
}

//====================================================
// Copy MACD
//====================================================

bool UpdateMACD()
{
   if(CopyBuffer(MACDHandle,0,0,3,MACDMainBuffer)<3)
      return(false);

   if(CopyBuffer(MACDHandle,1,0,3,MACDSignalBuffer)<3)
      return(false);

   MACDHistogramBuffer[0]=MACDMainBuffer[0]-MACDSignalBuffer[0];
   MACDHistogramBuffer[1]=MACDMainBuffer[1]-MACDSignalBuffer[1];
   MACDHistogramBuffer[2]=MACDMainBuffer[2]-MACDSignalBuffer[2];

   Indicators.MACDMain      = MACDMainBuffer[0];
   Indicators.MACDSignal    = MACDSignalBuffer[0];
   Indicators.MACDHistogram = MACDHistogramBuffer[0];

   return(true);
}
//====================================================
// Copy ADX
//====================================================

bool UpdateADX()
{
   if(CopyBuffer(ADXHandle,0,0,3,ADXBuffer)<3)
      return(false);

   if(CopyBuffer(ADXHandle,1,0,3,PlusDIBuffer)<3)
      return(false);

   if(CopyBuffer(ADXHandle,2,0,3,MinusDIBuffer)<3)
      return(false);

   Indicators.ADX     = ADXBuffer[0];
   Indicators.PlusDI  = PlusDIBuffer[0];
   Indicators.MinusDI = MinusDIBuffer[0];

   return(true);
}

//====================================================
// Copy ATR
//====================================================

bool UpdateATR()
{
   if(CopyBuffer(ATRHandle,0,0,3,ATRBuffer)<3)
      return(false);

   Indicators.ATR=ATRBuffer[0];

   return(true);
}

//====================================================
// Update All Indicators
//====================================================

bool UpdateIndicators()
{
   if(!UpdateEMA())
      return(false);

   if(!UpdateMACD())
      return(false);

   if(!UpdateADX())
      return(false);

   if(!UpdateATR())
      return(false);

   return(true);
}

//====================================================
// Getters
//====================================================

double GetEMA()
{
   return(Indicators.EMA);
}

double GetATR()
{
   return(Indicators.ATR);
}

double GetADX()
{
   return(Indicators.ADX);
}

double GetPlusDI()
{
   return(Indicators.PlusDI);
}

double GetMinusDI()
{
   return(Indicators.MinusDI);
}

double GetMACDMain()
{
   return(Indicators.MACDMain);
}

double GetMACDSignal()
{
   return(Indicators.MACDSignal);
}

double GetMACDHistogram()
{
   return(Indicators.MACDHistogram);
}

//====================================================
// Filters
//====================================================

bool IsBullishTrend()
{
   return(GetBid()>Indicators.EMA);
}

bool IsBearishTrend()
{
   return(GetBid()<Indicators.EMA);
}

bool IsADXStrong()
{
   return(Indicators.ADX>=InpADXMinimum);
}

bool IsMACDBullish()
{
   return(Indicators.MACDMain>Indicators.MACDSignal);
}

bool IsMACDBearish()
{
   return(Indicators.MACDMain<Indicators.MACDSignal);
}

//====================================================
// End
//====================================================

#endif // __INDICATORS_MQH__