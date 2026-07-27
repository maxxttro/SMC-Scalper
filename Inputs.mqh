//+------------------------------------------------------------------+
//|                          Inputs.mqh                              |
//|                 Smart Money Concepts Scalper EA                  |
//|                         Part 1 / 2                               |
//+------------------------------------------------------------------+
#ifndef __INPUTS_MQH__
#define __INPUTS_MQH__

//====================================================
// General
//====================================================

input ENUM_TIMEFRAMES InpTimeframe      = PERIOD_M5;
input long            InpMagicNumber    = 20260727;
input string          InpTradeComment   = "SMC Scalper";

//====================================================
// Trading
//====================================================

input bool   InpAllowBuy               = true;
input bool   InpAllowSell              = true;
input bool   InpOnePositionOnly        = true;

//====================================================
// Risk Management
//====================================================

input bool   InpUseAutoLot             = true;
input double InpRiskPercent            = 1.0;
input double InpFixedLot               = 0.01;

input double InpRiskReward             = 2.0;

input bool   InpUseBreakEven           = true;
input double InpBreakEvenTrigger       = 1.0;

input bool   InpUseTrailingStop        = true;
input double InpTrailingStart          = 1.5;
input double InpTrailingDistance       = 1.0;
input double InpTrailingStep           = 0.5;

//====================================================
// Filters
//====================================================

input double InpMaxSpreadPips          = 20.0;

input bool   InpUseSessionFilter       = true;

input int    InpSessionStartHour       = 8;
input int    InpSessionEndHour         = 22;

//====================================================
// EMA
//====================================================

input bool InpUseEMA                   = true;
input int  InpEMAPeriod                = 200;

//====================================================
// MACD
//====================================================

input bool InpUseMACD                  = true;
input int  InpMACDFast                 = 12;
input int  InpMACDSlow                 = 26;
input int  InpMACDSignal               = 9;

//====================================================
// ADX
//====================================================

input bool   InpUseADX                 = true;
input int    InpADXPeriod              = 14;
input double InpADXMinimum             = 20.0;

//====================================================
// ATR
//====================================================

input bool InpUseATR                   = true;
input int  InpATRPeriod                = 14;
//====================================================
// Market Structure
//====================================================

input int    InpSwingLength            = 5;
input int    InpInternalSwingLength    = 3;

input bool   InpUseBOS                 = true;
input bool   InpUseCHOCH               = true;

//====================================================
// Order Block
//====================================================

input bool   InpUseOrderBlocks         = true;
input int    InpOrderBlockLookback     = 20;
input double InpOrderBlockMinSize      = 5.0;

//====================================================
// Fair Value Gap
//====================================================

input bool   InpUseFVG                 = true;
input int    InpFVGLookback            = 20;
input double InpMinimumFVGSize         = 3.0;

//====================================================
// Liquidity
//====================================================

input bool   InpUseLiquidity           = true;
input int    InpLiquidityLookback      = 30;

//====================================================
// Optimal Trade Entry
//====================================================

input bool   InpUseOTE                 = true;

input double InpOTEHighLevel           = 0.79;
input double InpOTELowLevel            = 0.62;

//====================================================
// Volume
//====================================================

input bool   InpUseVolumeFilter        = false;
input double InpVolumeMultiplier       = 1.50;

//====================================================
// Execution
//====================================================

input int    InpSlippage               = 10;

//====================================================
// Debug
//====================================================

input bool   InpEnableDebug            = true;
input bool   InpPrintSignals           = true;
input bool   InpPrintStatistics        = true;

//====================================================
// Visualization
//====================================================

input bool   InpDrawSwingPoints        = true;
input bool   InpDrawOrderBlocks        = true;
input bool   InpDrawFVG                = true;
input bool   InpDrawLiquidity          = true;
input bool   InpDrawOTE                = true;

//====================================================
// Alerts
//====================================================

input bool   InpPopupAlert             = false;
input bool   InpPushNotification       = false;
input bool   InpSoundAlert             = false;

//====================================================
// End
//====================================================

#endif // __INPUTS_MQH__