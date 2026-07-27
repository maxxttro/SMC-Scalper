//+------------------------------------------------------------------+
//|                           Types.mqh                              |
//|                 Smart Money Concepts Scalper EA                  |
//+------------------------------------------------------------------+
#ifndef __TYPES_MQH__
#define __TYPES_MQH__

//====================================================
// Trend
//====================================================

enum ENUM_TREND
{
   TREND_UNKNOWN = 0,
   TREND_BULLISH,
   TREND_BEARISH,
   TREND_SIDEWAYS
};

//====================================================
// Market Structure
//====================================================

enum ENUM_STRUCTURE
{
   STRUCTURE_NONE = 0,
   STRUCTURE_BOS,
   STRUCTURE_CHOCH
};

//====================================================
// Trade Signal
//====================================================

enum ENUM_SIGNAL
{
   SIGNAL_NONE = 0,
   SIGNAL_BUY,
   SIGNAL_SELL
};

//====================================================
// Order Block Type
//====================================================

enum ENUM_ZONE_TYPE
{
   ZONE_NONE = 0,
   ZONE_BULLISH,
   ZONE_BEARISH
};

//====================================================
// Reject Reason
//====================================================

enum ENUM_REJECT_REASON
{
   REJECT_NONE = 0,
   REJECT_TREND,
   REJECT_STRUCTURE,
   REJECT_ORDERBLOCK,
   REJECT_FVG,
   REJECT_LIQUIDITY,
   REJECT_OTE,
   REJECT_VOLUME,
   REJECT_SPREAD,
   REJECT_SESSION,
   REJECT_RISK,
   REJECT_POSITION
};

//====================================================
// Swing Point
//====================================================

struct SwingPoint
{
   int index;
   datetime time;
   double price;
   bool valid;
};

//====================================================
// Internal Structure
//====================================================

struct InternalStructure
{
   ENUM_TREND Trend;
   ENUM_STRUCTURE Structure;

   SwingPoint High;
   SwingPoint Low;

   bool Bullish;
   bool Bearish;
};

//====================================================
// External Structure
//====================================================

struct ExternalStructure
{
   ENUM_TREND Trend;
   ENUM_STRUCTURE Structure;

   SwingPoint High;
   SwingPoint Low;

   bool Bullish;
   bool Bearish;
};

//====================================================
// Order Block
//====================================================

struct OrderBlock
{
   ENUM_ZONE_TYPE Type;

   double High;
   double Low;

   datetime Time;

   bool Valid;
};

//====================================================
// Fair Value Gap
//====================================================

struct FairValueGap
{
   ENUM_ZONE_TYPE Type;

   double High;
   double Low;

   datetime Time;

   bool Valid;
};
//====================================================
// Liquidity Sweep
//====================================================

struct LiquiditySweep
{
   ENUM_ZONE_TYPE Type;

   double Level;
   double SweepPrice;

   datetime Time;

   bool Valid;
};

//====================================================
// OTE Zone
//====================================================

struct OTEZone
{
   ENUM_ZONE_TYPE Type;

   double High;
   double Low;

   double Entry38;
   double Entry50;
   double Entry62;
   double Entry79;

   bool Valid;
};

//====================================================
// Market Context
//====================================================

struct MarketContext
{
   ENUM_TREND Trend;

   ENUM_STRUCTURE Structure;

   // Direction
   bool BullishBias;
   bool BearishBias;
   
   // Internal Structure
   bool InternalBullish;
   bool InternalBearish;

   // Structure Events
   bool BullishBOS;
   bool BearishBOS;

   bool BullishCHOCH;
   bool BearishCHOCH;

   // Swing Levels
   double LastSwingHigh;
   double LastSwingLow;

   int LastSwingHighIndex;
   int LastSwingLowIndex;

   datetime LastSwingHighTime;
   datetime LastSwingLowTime;

   // Structure Levels
   double LastBOSLevel;
   double LastCHOCHLevel;

   // Liquidity
   bool LiquidityTaken;

   // Trading
   bool ReadyForBuy;
   bool ReadyForSell;
};


//====================================================
// Trade Signal
//====================================================

struct TradeSignal
{
   ENUM_SIGNAL Type;

   double EntryPrice;
   double StopLoss;
   double TakeProfit;

   double RiskReward;

   bool Valid;

   datetime Time;
};

//====================================================
// Risk Data
//====================================================

struct RiskData
{
   double Balance;
   double Equity;
   double FreeMargin;

   double RiskPercent;

   double RiskMoney;

   double LotSize;

   double StopDistance;

   double TakeDistance;
};

//====================================================
// Trailing Stop
//====================================================

struct TrailingData
{
   bool Enabled;

   bool BreakEvenActivated;

   bool TrailingActivated;

   double BreakEvenPrice;

   double LastStopLoss;
};

//====================================================
// Trading Session
//====================================================

struct SessionInfo
{
   bool Allowed;

   int StartHour;

   int EndHour;

   int CurrentHour;
};
//====================================================
// Position State
//====================================================

struct PositionState
{
   bool Exists;

   ENUM_POSITION_TYPE Type;

   ulong Ticket;

   double Volume;

   double OpenPrice;

   double StopLoss;

   double TakeProfit;

   double Profit;

   datetime OpenTime;
};

//====================================================
// Statistics
//====================================================

struct StatisticsData
{
   long TotalSignals;

   long BuySignals;
   long SellSignals;

   long TotalTrades;

   long WinningTrades;
   long LosingTrades;

   double GrossProfit;
   double GrossLoss;

   double NetProfit;

   double WinRate;

   double ProfitFactor;

   double MaxDrawdown;
};

//====================================================
// Debug
//====================================================

struct DebugData
{
   bool Enabled;

   string LastMessage;

   ENUM_REJECT_REASON LastRejectReason;

   datetime LastSignalTime;

   datetime LastTradeTime;
};

//====================================================
// Runtime
//====================================================

struct RuntimeState
{
   bool Initialized;

   bool NewBar;

   datetime LastBarTime;

   ulong LastTicket;

   int Digits;

   double Point;

   double Pip;

   double TickSize;

   double TickValue;
};

//====================================================
// Indicator Values
//====================================================

struct IndicatorValues
{
   double EMA;

   double ATR;

   double ADX;

   double PlusDI;

   double MinusDI;

   double MACDMain;

   double MACDSignal;

   double MACDHistogram;
};

//====================================================
// Symbol Data
//====================================================

struct SymbolData
{
   string Name;

   int Digits;

   double Point;

   double TickSize;

   double TickValue;

   double ContractSize;

   double MinLot;

   double MaxLot;

   double LotStep;

   double StopsLevel;

   bool Tradable;
};

//====================================================
// Trade Result
//====================================================

struct TradeResultData
{
   bool Success;

   ulong Ticket;

   double EntryPrice;

   double StopLoss;

   double TakeProfit;

   double Volume;

   double Profit;

   int Retcode;

   string Comment;
};

//====================================================
// Reject Counters
//====================================================

struct RejectCounters
{
   long Trend;

   long Structure;

   long OrderBlock;

   long FVG;

   long Liquidity;

   long OTE;

   long Volume;

   long Spread;

   long Session;

   long Risk;

   long Position;
};
//====================================================
// Reset Functions
//====================================================

void ResetSwingPoint(SwingPoint &s)
{
   s.index = -1;
   s.time = 0;
   s.price = 0.0;
   s.valid = false;
}

//----------------------------------------------------

void ResetMarketContext(MarketContext &c)
{
   c.Trend = TREND_UNKNOWN;
   c.Structure = STRUCTURE_NONE;

   c.BullishBias = false;
   c.BearishBias = false;
   
   c.InternalBullish = false;
   c.InternalBearish = false;

   c.BullishBOS = false;
   c.BearishBOS = false;

   c.BullishCHOCH = false;
   c.BearishCHOCH = false;

   c.LastSwingHigh = 0.0;
   c.LastSwingLow = 0.0;

   c.LastSwingHighIndex = -1;
   c.LastSwingLowIndex = -1;

   c.LastSwingHighTime = 0;
   c.LastSwingLowTime = 0;

   c.LastBOSLevel = 0.0;
   c.LastCHOCHLevel = 0.0;

   c.LiquidityTaken = false;

   c.ReadyForBuy = false;
   c.ReadyForSell = false;
}

//----------------------------------------------------

void ResetTradeSignal(TradeSignal &s)
{
   s.Type = SIGNAL_NONE;

   s.EntryPrice = 0.0;
   s.StopLoss = 0.0;
   s.TakeProfit = 0.0;

   s.RiskReward = 0.0;

   s.Valid = false;

   s.Time = 0;
}

//----------------------------------------------------

void ResetStatistics(StatisticsData &s)
{
   s.TotalSignals = 0;

   s.BuySignals = 0;
   s.SellSignals = 0;

   s.TotalTrades = 0;

   s.WinningTrades = 0;
   s.LosingTrades = 0;

   s.GrossProfit = 0.0;
   s.GrossLoss = 0.0;

   s.NetProfit = 0.0;

   s.WinRate = 0.0;

   s.ProfitFactor = 0.0;

   s.MaxDrawdown = 0.0;
}

//----------------------------------------------------

void ResetRejectCounters(RejectCounters &r)
{
   r.Trend = 0;
   r.Structure = 0;
   r.OrderBlock = 0;
   r.FVG = 0;
   r.Liquidity = 0;
   r.OTE = 0;
   r.Volume = 0;
   r.Spread = 0;
   r.Session = 0;
   r.Risk = 0;
   r.Position = 0;
}

//----------------------------------------------------

void ResetRuntime(RuntimeState &r)
{
   r.Initialized = false;

   r.NewBar = false;

   r.LastBarTime = 0;

   r.LastTicket = 0;

   r.Digits = 0;

   r.Point = 0.0;
   r.Pip = 0.0;

   r.TickSize = 0.0;
   r.TickValue = 0.0;
}

//----------------------------------------------------

void ResetIndicators(IndicatorValues &i)
{
   i.EMA = 0.0;

   i.ATR = 0.0;

   i.ADX = 0.0;
   i.PlusDI = 0.0;
   i.MinusDI = 0.0;

   i.MACDMain = 0.0;
   i.MACDSignal = 0.0;
   i.MACDHistogram = 0.0;
}

//----------------------------------------------------

void ResetPositionState(PositionState &p)
{
   p.Exists = false;

   p.Type = (ENUM_POSITION_TYPE)-1;

   p.Ticket = 0;

   p.Volume = 0.0;

   p.OpenPrice = 0.0;

   p.StopLoss = 0.0;
   p.TakeProfit = 0.0;

   p.Profit = 0.0;

   p.OpenTime = 0;
}

//----------------------------------------------------

void ResetRiskData(RiskData &r)
{
   r.Balance = 0.0;
   r.Equity = 0.0;
   r.FreeMargin = 0.0;

   r.RiskPercent = 0.0;
   r.RiskMoney = 0.0;

   r.LotSize = 0.0;

   r.StopDistance = 0.0;
   r.TakeDistance = 0.0;
}

//----------------------------------------------------

void ResetDebug(DebugData &d)
{
   d.Enabled = false;

   d.LastMessage = "";

   d.LastRejectReason = REJECT_NONE;

   d.LastSignalTime = 0;
   d.LastTradeTime = 0;
}

//----------------------------------------------------

void ResetTradeResult(TradeResultData &t)
{
   t.Success = false;

   t.Ticket = 0;

   t.EntryPrice = 0.0;

   t.StopLoss = 0.0;
   t.TakeProfit = 0.0;

   t.Volume = 0.0;

   t.Profit = 0.0;

   t.Retcode = 0;

   t.Comment = "";
}

#endif // __TYPES_MQH__