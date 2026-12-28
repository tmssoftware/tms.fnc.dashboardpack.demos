unit UDemo;

{ TMS FNC Dashboard Pack - Trends and KPIs

  The sales overview of an outdoor shop. The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB):
  * four KPI cards show the total of the chosen period, the change against the period before and a sparkline of
    the last periods; the return rate has good, warning and bad bands;
  * the product table has a sparkline per product (line with its maximum, area, bars, line with its minimum);
  * the orders of today are a trend indicator with its lowest and highest hour, the conversion is an arrow that
    turns up or down against the period before, the way from visit to order is a funnel (distribution indicator);
  * the TTMSFNCThemeManager themes the widgets in Fluent Light or Fluent Dark; the panels and labels are the
    framework's own controls, colored from the theme whenever it changes.

  This unit keeps the orders of today per hour: the cards, the products, the orders of today and the funnel all
  count them, on top of the days of the chosen period (Day, Week, Month or Quarter) before today, which it makes
  up. The visits and orders that come in at every tick of the timer go into the current hour. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetKPICard,
  VCL.TMSFNCWidgetSparkline, VCL.TMSFNCWidgetTrendIndicator, VCL.TMSFNCWidgetArrow,
  VCL.TMSFNCWidgetDistributionIndicator;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetKPICard,
  FMX.TMSFNCWidgetSparkline, FMX.TMSFNCWidgetTrendIndicator, FMX.TMSFNCWidgetArrow,
  FMX.TMSFNCWidgetDistributionIndicator;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls,
  WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCWidgetGraphicsTypes,
  WEBLib.TMSFNCWidgetKPICard, WEBLib.TMSFNCWidgetSparkline, WEBLib.TMSFNCWidgetTrendIndicator,
  WEBLib.TMSFNCWidgetArrow, WEBLib.TMSFNCWidgetDistributionIndicator;
  {$ENDIF}

type
  { the bars and panels of the page: a rectangle on FMX, a panel on VCL and WEB }
  {$IFDEF FMX}
  TDemoBar = TRectangle;
  TDemoPanel = TLayout;
  {$ELSE}
  TDemoBar = TPanel;
  TDemoPanel = TPanel;
  {$ENDIF}

  TDemoPeriod = (dpDay, dpWeek, dpMonth, dpQuarter);

  { the sales of an hour of today: the orders, their revenue and the part of it of each product of the table }
  THourSales = record
    Orders: Integer;
    Revenue: Double;
    Products: array[0..3] of Double;
  end;

  { a row of the product table: its sparkline, its total and its change against the revenue per day of the period
    before, and the part of its last point before today (the days of the current week of the quarter before
    today) }
  TProductRow = record
    Spark: TTMSFNCWidgetSparkline;
    ValueLabel: TLabel;
    ChangeLabel: TLabel;
    Previous: Double;
    Earlier: Double;
  end;

  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    LiveTimer: TTimer;
    Header: TDemoBar;
    HeaderLine: TDemoBar;
    TitleLabel: TLabel;
    PeriodTools: TDemoPanel;
    DayButton: TDemoBar;
    WeekButton: TDemoBar;
    MonthButton: TDemoBar;
    QuarterButton: TDemoBar;
    RangeLabel: TLabel;
    LightButton: TDemoBar;
    DarkButton: TDemoBar;
    {$IFDEF FMX}
    DayText: TLabel;
    WeekText: TLabel;
    MonthText: TLabel;
    QuarterText: TLabel;
    LightText: TLabel;
    DarkText: TLabel;
    {$ENDIF}
    {$IFDEF FMX}
    BodyScroll: TVertScrollBox;
    {$ELSE}
    BodyScroll: TScrollBox;
    {$ENDIF}
    Body: TDemoBar;
    KpiRow: TDemoBar;
    RevenueCard: TTMSFNCWidgetKPICard;
    OrdersCard: TTMSFNCWidgetKPICard;
    AverageCard: TTMSFNCWidgetKPICard;
    ReturnsCard: TTMSFNCWidgetKPICard;
    ProductPanel: TDemoBar;
    ProductHead: TDemoBar;
    ProductHeadName: TLabel;
    ProductHeadSeries: TLabel;
    ProductHeadValue: TLabel;
    ProductHeadChange: TLabel;
    ProductHeadLine: TDemoBar;
    Product1: TDemoBar;
    Product1Info: TDemoBar;
    Product1Name: TLabel;
    Product1Category: TLabel;
    Product1Spark: TTMSFNCWidgetSparkline;
    Product1Value: TLabel;
    Product1Change: TLabel;
    Product1Line: TDemoBar;
    Product2: TDemoBar;
    Product2Info: TDemoBar;
    Product2Name: TLabel;
    Product2Category: TLabel;
    Product2Spark: TTMSFNCWidgetSparkline;
    Product2Value: TLabel;
    Product2Change: TLabel;
    Product2Line: TDemoBar;
    Product3: TDemoBar;
    Product3Info: TDemoBar;
    Product3Name: TLabel;
    Product3Category: TLabel;
    Product3Spark: TTMSFNCWidgetSparkline;
    Product3Value: TLabel;
    Product3Change: TLabel;
    Product3Line: TDemoBar;
    Product4: TDemoBar;
    Product4Info: TDemoBar;
    Product4Name: TLabel;
    Product4Category: TLabel;
    Product4Spark: TTMSFNCWidgetSparkline;
    Product4Value: TLabel;
    Product4Change: TLabel;
    SidePanel: TDemoBar;
    SideRow: TDemoBar;
    OrdersTile: TDemoBar;
    OrdersHead: TDemoBar;
    OrdersTitle: TLabel;
    OrdersNote: TLabel;
    OrdersTrend: TTMSFNCWidgetTrendIndicator;
    ConversionTile: TDemoBar;
    ConversionHead: TDemoBar;
    ConversionTitle: TLabel;
    ConversionNote: TLabel;
    ConversionArrow: TTMSFNCWidgetArrow;
    FunnelTile: TDemoBar;
    FunnelHead: TDemoBar;
    FunnelTitle: TLabel;
    FunnelNote: TLabel;
    Funnel: TTMSFNCWidgetDistributionIndicator;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure LiveTimerTimer(Sender: TObject);
    procedure PeriodButtonClick(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure ConversionArrowGetValueText(Sender: TObject; var AText: string);
  private
    FPeriod: TDemoPeriod;
    FProducts: array[0..3] of TProductRow;
    FDay: TDateTime;
    FHours: array of THourSales;
    FEarlierOrders: Double;
    FEarlierRevenue: Double;
    FOrdersPerDay: array of Double;
    FRevenuePerDay: array of Double;
    FPreviousConversion: Double;
    FGoodColor: TTMSFNCGraphicsColor;
    FBadColor: TTMSFNCGraphicsColor;
    FPanelHeight: Single;
    FProductWidth: Single;
    FHeaderRow: Single;
    FPeriodsLeft: Single;
    procedure StartDay;
    procedure AddHours;
    procedure FillToday;
    procedure AddOrder(AHour: Integer);
    procedure AddVisits(AMSecs: Double);
    function TodaySales: THourSales;
    function PeriodSoFar: Double;
    procedure ShowPeriod;
    procedure ShowSwitches;
    procedure FillCards;
    procedure FillProducts;
    procedure FillFunnel;
    procedure ShowSales;
    procedure ShowOrdersToday(const AToday: THourSales);
    procedure ShowProductSales(AIndex: Integer; const AToday: THourSales);
    procedure ShowProduct(AIndex: Integer);
    function Conversion: Double;
    procedure ShowConversion;
    procedure ThemeChanged(Sender: TObject);
    procedure FormResize(Sender: TObject);
    function ScaledSize(ASize: Single): Single;
    procedure FitHeader;
    procedure ArrangeBody;
    {$IFNDEF WEBLIB}
    procedure FitToScreen;
    {$ENDIF}
    {$IFDEF VCL}
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);
    {$ENDIF}
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ELSE}
{$R *.dfm}
{$ENDIF}

const
  CLightTheme = 'Fluent Light';
  CDarkTheme = 'Fluent Dark';
  CPeriodDays: array[TDemoPeriod] of Integer = (1, 7, 30, 91);
  { the points of a product sparkline: the hours of the day (the ones so far), the days of the week and the month,
    the weeks of the quarter }
  CPeriodPoints: array[TDemoPeriod] of Integer = (24, 7, 30, 13);
  CPeriodName: array[TDemoPeriod] of string = ('Today', 'This week', 'This month', 'This quarter');
  CPointName: array[TDemoPeriod] of string = ('per hour', 'per day', 'per day', 'per week');
  CPreviousName: array[TDemoPeriod] of string = ('vs yesterday', 'vs last week', 'vs last month', 'vs last quarter');
  CRange = '%s '#8211' %s '#183' all regions';
  CDay = '%s '#183' all regions';
  CConversion = '%.1f %%';
  { the KPI cards show this many periods in their sparkline }
  CHistoryCount = 12;
  { the least width of a side tile, in pixels at 100 %: in a narrower body the side tiles go under the product table }
  CTileMinWidth = 180;
  { the least width of the window, in pixels at 100 %; a browser window can be narrower: there the body keeps this
    width and scrolls }
  CMinWidth = 720;
  { an order is worth between these amounts; an average day of the shop has this many orders, and this percentage
    of the orders comes back }
  COrderLow = 40;
  COrderHigh = 140;
  COrderAverage = (COrderLow + COrderHigh) / 2;
  CDayOrders = 2400;
  CDayRevenue = CDayOrders * COrderAverage;
  CReturnRate = 2.8;
  { the part of the revenue of the shop of each product in the table }
  CProductShare: array[0..3] of Double = (0.145, 0.1, 0.075, 0.06);
  { the visits, product views, carts, checkouts and orders of an average day }
  CFunnelDay: array[0..4] of Double = (83000, 39600, 12000, 5100, CDayOrders);

{ a factor of 1 that is off by at most ASpread (0.1: between 0.9 and 1.1) }
function Noise(ASpread: Double): Double;
begin
  Result := 1 + (2 * Random - 1) * ASpread;
end;

{ how many of ADayCount (the count of an average day) come in AMSecs: the part of the day, at random }
function Arrivals(ADayCount, AMSecs: Double): Integer;
begin
  Result := Trunc(ADayCount * AMSecs / MSecsPerDay * Noise(0.5) + Random);
end;

{ the product of the table an order is for, each as often as its share of the revenue; -1 for another product of
  the shop }
function RandomProduct: Integer;
var
  pick: Double;
  I: Integer;
begin
  pick := Random;
  for I := 0 to High(CProductShare) do
  begin
    if pick < CProductShare[I] then
      Exit(I);
    pick := pick - CProductShare[I];
  end;
  Result := -1;
end;

procedure PaintBars(const ABars: array of TDemoBar; AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to High(ABars) do
  begin
    {$IFDEF FMX}
    ABars[I].Fill.Color := AColor;
    {$ELSE}
    {$IFDEF VCL}
    // a VCL panel shows its color without the bevel and the parent background (the WEB form file has neither)
    ABars[I].BevelOuter := bvNone;
    ABars[I].ParentBackground := False;
    {$ENDIF}
    ABars[I].Color := AColor;
    {$ENDIF}
  end;
end;

procedure PaintTexts(const ALabels: array of TLabel; AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to High(ALabels) do
    {$IFDEF FMX}
    ALabels[I].TextSettings.FontColor := AColor;
    {$ELSE}
    ALabels[I].Font.Color := AColor;
    {$ENDIF}
end;

{ a button of a switch (period, theme): the accent color when it is the one in effect }
procedure PaintSwitch(AButton: TDemoBar; ASelected: Boolean; ATheme: TTMSFNCResolvedTheme);
var
  text: TTMSFNCGraphicsColor;
begin
  if ASelected then
  begin
    PaintBars([AButton], ATheme[ttAccent]);
    text := ATheme[ttTextOnAccent];
  end
  else
  begin
    PaintBars([AButton], ATheme[ttHover]);
    text := ATheme[ttText];
  end;
  {$IFDEF FMX}
  PaintTexts([AButton.Controls[0] as TLabel], text);
  {$ELSE}
  AButton.Font.Color := text;
  {$ENDIF}
end;

{$IFDEF FMX}
{ the form file keeps no tab order for a rectangle (FMX does not publish it): the rows, panels and tiles join the tab
  order of their parent here, so that Tab reaches the widgets in them }
procedure AddToTabOrder(const ABars: array of TDemoBar);
var
  I: Integer;
  parent: ITabStopController;
begin
  for I := 0 to High(ABars) do
    if Supports(ABars[I].Parent, ITabStopController, parent) then
      parent.TabList.Add(ABars[I]);
end;
{$ENDIF}

procedure SetText(ALabel: TLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

{ the cards share their row, AColumns to a line, as wide as the row allows; the row is as high as its lines }
procedure ArrangeCards(ARow: TDemoBar; const ACards: array of TTMSFNCWidgetKPICard; AColumns: Integer; AGap: Single);
var
  I: Integer;
  w, h: Single;
begin
  h := ACards[0].Height;
  w := (ARow.Width - (AColumns - 1) * AGap) / AColumns;
  for I := 0 to High(ACards) do
    {$IFDEF FMX}
    ACards[I].SetBounds((I mod AColumns) * (w + AGap), (I div AColumns) * (h + AGap), w, h);
    {$ELSE}
    ACards[I].SetBounds(Round((I mod AColumns) * (w + AGap)), Round((I div AColumns) * (h + AGap)), Round(w),
      Round(h));
    {$ENDIF}
  ARow.Height := Round((High(ACards) div AColumns + 1) * (h + AGap) - AGap);
end;

{ the note of a tile shows at the right of its title while it fits }
procedure FitNote(AHead: TDemoBar; ATitle, ANote: TLabel; AGap: Single);
begin
  ANote.Visible := ATitle.Width + AGap + ANote.Width <= AHead.Width;
end;

{ a card gets the totals of the last periods: its sparkline, the change against the period before and the value
  of the current period }
procedure FillCard(ACard: TTMSFNCWidgetKPICard; const AValues: array of Double);
var
  I: Integer;
begin
  ACard.History.Clear;
  ACard.AddToHistory := True;
  for I := 0 to High(AValues) do
    ACard.Value := AValues[I];
  ACard.AddToHistory := False;
end;

{ a new total of the current period: the value of the card and the last point of its sparkline }
procedure SetCurrent(ACard: TTMSFNCWidgetKPICard; AValue: Double);
begin
  ACard.History[ACard.History.Count - 1].Value := AValue;
  ACard.Value := AValue;
end;

{ the totals of a card: the periods before are counted up to the same moment as the current one (ADays), so they
  grow with the clock and the change compares like with like }
procedure SetTotals(ACard: TTMSFNCWidgetKPICard; const APerDay: array of Double; ADays, ACurrent: Double);
var
  I: Integer;
begin
  for I := 0 to High(APerDay) - 1 do
    ACard.History[I].Value := APerDay[I] * ADays;
  ACard.PreviousValue := APerDay[High(APerDay) - 1] * ADays;
  SetCurrent(ACard, ACurrent);
end;

function SparkTotal(ASpark: TTMSFNCWidgetSparkline): Double;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to ASpark.Values.Count - 1 do
    Result := Result + ASpark.Values[I].Value;
end;

function ProductRow(ASpark: TTMSFNCWidgetSparkline; AValueLabel, AChangeLabel: TLabel): TProductRow;
begin
  Result.Spark := ASpark;
  Result.ValueLabel := AValueLabel;
  Result.ChangeLabel := AChangeLabel;
  Result.Previous := 0;
  Result.Earlier := 0;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF FMX}
  AddToTabOrder([Body, KpiRow, ProductPanel, Product1, Product2, Product3, Product4, SidePanel, SideRow, OrdersTile,
    ConversionTile, FunnelTile]);
  {$ENDIF}
  // the panels keep the height, the product table the width and a row of the header the height of their design; VCL
  // keeps them at 96 DPI, ScaledSize scales them to the DPI of the monitor the window is on (Delphi 10.4 and later)
  FPanelHeight := ProductPanel.Height;
  FProductWidth := ProductPanel.Width;
  FHeaderRow := Header.Height;
  FPeriodsLeft := DayButton.Margins.Left;
  {$IFDEF VCL}{$IF CompilerVersion >= 34}
  FPanelHeight := FPanelHeight / ScaleFactor;
  FProductWidth := FProductWidth / ScaleFactor;
  FHeaderRow := FHeaderRow / ScaleFactor;
  FPeriodsLeft := FPeriodsLeft / ScaleFactor;
  Constraints.MinWidth := ScaleValue(CMinWidth);
  {$ELSE}
  Constraints.MinWidth := CMinWidth;
  {$IFEND}{$ENDIF}
  {$IFDEF FMX}{$IF CompilerVersion >= 35}
  Constraints.MinWidth := CMinWidth;
  {$IFEND}{$ENDIF}
  FProducts[0] := ProductRow(Product1Spark, Product1Value, Product1Change);
  FProducts[1] := ProductRow(Product2Spark, Product2Value, Product2Change);
  FProducts[2] := ProductRow(Product3Spark, Product3Value, Product3Change);
  FProducts[3] := ProductRow(Product4Spark, Product4Value, Product4Change);
  FPeriod := dpMonth;
  FillToday;
  ShowPeriod;
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
  OnResize := {$IFDEF WEBLIB}@{$ENDIF}FormResize;
  FormResize(Self);
  {$IFNDEF WEBLIB}
  FitToScreen;
  {$ENDIF}
  {$IFDEF VCL}
  OnMouseWheel := FormMouseWheel;
  {$ENDIF}
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

{ today }

{ a new day starts without orders }
procedure TForm1.StartDay;
begin
  FDay := Date;
  SetLength(FHours, 0);
  AddHours;
end;

{ the hours of today up to the current one; a new hour starts without orders }
procedure TForm1.AddHours;
begin
  while Length(FHours) <= Trunc(Frac(Now) * HoursPerDay) do
    SetLength(FHours, Length(FHours) + 1);
end;

{ the orders of today before the start: each hour those of an average hour, the current one as far as it has gone }
procedure TForm1.FillToday;
var
  h, I: Integer;
begin
  StartDay;
  for h := 0 to High(FHours) do
    for I := 1 to Round(CDayOrders / HoursPerDay * Min(1.0, Frac(Now) * HoursPerDay - h) * Noise(0.3)) do
      AddOrder(h);
end;

{ an order in an hour of today: its amount adds to the revenue of the hour and to the product it is for }
procedure TForm1.AddOrder(AHour: Integer);
var
  amount: Double;
  p: Integer;
begin
  amount := COrderLow + Random * (COrderHigh - COrderLow);
  FHours[AHour].Orders := FHours[AHour].Orders + 1;
  FHours[AHour].Revenue := FHours[AHour].Revenue + amount;
  p := RandomProduct;
  if p >= 0 then
    FHours[AHour].Products[p] := FHours[AHour].Products[p] + amount;
end;

{ the visits of AMSecs run through the funnel: some look at a product, fewer fill a cart and check out }
procedure TForm1.AddVisits(AMSecs: Double);
var
  I: Integer;
begin
  for I := 0 to Funnel.Values.Count - 2 do
    Funnel.Values[I].Value := Funnel.Values[I].Value + Arrivals(CFunnelDay[I], AMSecs);
end;

{ the sales of today so far: the hours added up }
function TForm1.TodaySales: THourSales;
var
  h, p: Integer;
begin
  Result.Orders := 0;
  Result.Revenue := 0;
  for p := 0 to High(Result.Products) do
    Result.Products[p] := 0;
  for h := 0 to High(FHours) do
  begin
    Result.Orders := Result.Orders + FHours[h].Orders;
    Result.Revenue := Result.Revenue + FHours[h].Revenue;
    for p := 0 to High(Result.Products) do
      Result.Products[p] := Result.Products[p] + FHours[h].Products[p];
  end;
end;

{ the period }

{ the days of the period up to now: the days before today and the part of today that has gone. The periods before
  are counted up to the same moment, so that a change compares like with like }
function TForm1.PeriodSoFar: Double;
begin
  Result := CPeriodDays[FPeriod] - 1 + Frac(Now);
end;

procedure TForm1.PeriodButtonClick(Sender: TObject);
begin
  if Sender = DayButton then
    FPeriod := dpDay
  else if Sender = WeekButton then
    FPeriod := dpWeek
  else if Sender = QuarterButton then
    FPeriod := dpQuarter
  else
    FPeriod := dpMonth;
  ShowPeriod;
  ShowSwitches;
end;

procedure TForm1.ShowPeriod;
begin
  if FPeriod = dpDay then
    SetText(RangeLabel, Format(CDay, [FormatDateTime('d mmm yyyy', Date)]))
  else
    SetText(RangeLabel, Format(CRange, [FormatDateTime('d mmm', Date - CPeriodDays[FPeriod] + 1),
      FormatDateTime('d mmm', Date)]));
  SetText(ProductHeadSeries, CPeriodName[FPeriod] + ', ' + CPointName[FPeriod]);
  SetText(ProductHeadValue, CPeriodName[FPeriod]);
  FillCards;
  FillProducts;
  FillFunnel;
  ShowSales;
  // the range text of another period has another width
  FitHeader;
end;

{ the cards: the periods as orders and revenue per day (ShowSales counts them up to now), the average order and the
  return rate }
procedure TForm1.FillCards;
var
  average, returns: array of Double;
  grow: Double;
  I: Integer;
begin
  SetLength(FOrdersPerDay, CHistoryCount);
  SetLength(FRevenuePerDay, CHistoryCount);
  SetLength(average, CHistoryCount);
  SetLength(returns, CHistoryCount);
  for I := 0 to CHistoryCount - 1 do
  begin
    // the shop grows a little over the periods
    grow := 0.85 + 0.15 * I / (CHistoryCount - 1);
    FOrdersPerDay[I] := CDayOrders * grow * Noise(0.08);
    FRevenuePerDay[I] := FOrdersPerDay[I] * COrderAverage * Noise(0.04);
    average[I] := FRevenuePerDay[I] / FOrdersPerDay[I];
    returns[I] := CReturnRate * Noise(0.4);
  end;
  // the current period: the days before today are made up, ShowSales adds the orders of today
  FEarlierOrders := Round(CDayOrders * (CPeriodDays[FPeriod] - 1) * Noise(0.08));
  FEarlierRevenue := FEarlierOrders * COrderAverage * Noise(0.04);
  FillCard(RevenueCard, FRevenuePerDay);
  FillCard(OrdersCard, FOrdersPerDay);
  FillCard(AverageCard, average);
  FillCard(ReturnsCard, returns);
  RevenueCard.DeltaCaption := CPreviousName[FPeriod];
  OrdersCard.DeltaCaption := CPreviousName[FPeriod];
  AverageCard.DeltaCaption := CPreviousName[FPeriod];
  ReturnsCard.DeltaCaption := CPreviousName[FPeriod];
end;

{ the products: a point per day or week of the period, the last one with today in it; for the day a point per hour
  so far (ShowSales adds them) }
procedure TForm1.FillProducts;
var
  I, J: Integer;
  pointDays, dayRevenue: Double;
begin
  pointDays := CPeriodDays[FPeriod] / CPeriodPoints[FPeriod];
  for I := 0 to High(FProducts) do
  begin
    dayRevenue := CProductShare[I] * CDayRevenue;
    FProducts[I].Spark.Values.Clear;
    if FPeriod <> dpDay then
      for J := 1 to CPeriodPoints[FPeriod] do
        FProducts[I].Spark.Values.Add(dayRevenue * pointDays * Noise(0.4));
    FProducts[I].Earlier := dayRevenue * Max(0.0, pointDays - 1) * Noise(0.4);
    FProducts[I].Previous := dayRevenue * Noise(0.12);
  end;
end;

procedure TForm1.ShowProduct(AIndex: Integer);
var
  total, previous, change: Double;
begin
  total := SparkTotal(FProducts[AIndex].Spark);
  // the period before up to the same moment; nothing to compare with at the very start of the day
  previous := FProducts[AIndex].Previous * PeriodSoFar;
  change := 0;
  if previous > 0 then
    change := (total / previous - 1) * 100;
  SetText(FProducts[AIndex].ValueLabel, RevenueCard.Formatting.FormatValue(total, ''));
  if change >= 0 then
  begin
    SetText(FProducts[AIndex].ChangeLabel, Format('+%.1f %%', [change]));
    PaintTexts([FProducts[AIndex].ChangeLabel], FGoodColor);
  end
  else
  begin
    SetText(FProducts[AIndex].ChangeLabel, Format(#8722'%.1f %%', [-change]));
    PaintTexts([FProducts[AIndex].ChangeLabel], FBadColor);
  end;
end;

{ the funnel of the period: the visits and the steps to a checkout; ShowSales adds the orders, those of the cards }
procedure TForm1.FillFunnel;
var
  I: Integer;
begin
  for I := 0 to Funnel.Values.Count - 2 do
    Funnel.Values[I].Value := Round(CFunnelDay[I] * PeriodSoFar * Noise(0.06));
  FPreviousConversion := CFunnelDay[High(CFunnelDay)] / CFunnelDay[0] * 100 * Noise(0.1);
end;

{ the sales of the current period, the days before today and today: the cards, the funnel, the orders of today and
  the products all show them }
procedure TForm1.ShowSales;
var
  today: THourSales;
  orders, revenue: Double;
  I: Integer;
begin
  today := TodaySales;
  orders := FEarlierOrders + today.Orders;
  revenue := FEarlierRevenue + today.Revenue;
  SetTotals(RevenueCard, FRevenuePerDay, PeriodSoFar, revenue);
  SetTotals(OrdersCard, FOrdersPerDay, PeriodSoFar, orders);
  if orders > 0 then
    SetCurrent(AverageCard, revenue / orders);
  Funnel.Values[Funnel.Values.Count - 1].Value := orders;
  ShowConversion;
  ShowOrdersToday(today);
  for I := 0 to High(FProducts) do
    ShowProductSales(I, today);
end;

{ the orders of today, a bar per hour up to the current one }
procedure TForm1.ShowOrdersToday(const AToday: THourSales);
var
  h: Integer;
begin
  // a new day starts a new row of bars
  if OrdersTrend.Values.Count > Length(FHours) then
    OrdersTrend.Values.Clear;
  while OrdersTrend.Values.Count < Length(FHours) do
    OrdersTrend.Values.Add;
  for h := 0 to High(FHours) do
    TTMSFNCWidgetTrendValue(OrdersTrend.Values.Items[h]).Value := FHours[h].Orders;
  OrdersTrend.Value := AToday.Orders;
end;

{ the sales of a product: for the day a point per hour so far, else today in the last point }
procedure TForm1.ShowProductSales(AIndex: Integer; const AToday: THourSales);
var
  spark: TTMSFNCWidgetSparkline;
  h: Integer;
begin
  spark := FProducts[AIndex].Spark;
  if FPeriod = dpDay then
  begin
    while spark.Values.Count < Length(FHours) do
      spark.Values.Add(0);
    for h := 0 to High(FHours) do
      spark.Values[h].Value := FHours[h].Products[AIndex];
  end
  else
    spark.Values[spark.Values.Count - 1].Value := FProducts[AIndex].Earlier + AToday.Products[AIndex];
  ShowProduct(AIndex);
end;

{ the percentage of the visits that ends in an order }
function TForm1.Conversion: Double;
begin
  if Funnel.Values[0].Value > 0 then
    Result := Funnel.Values[Funnel.Values.Count - 1].Value / Funnel.Values[0].Value * 100
  else
    Result := 0;
end;

procedure TForm1.ShowConversion;
begin
  // up when more visits order than in the period before, down when fewer
  ConversionArrow.Value := EnsureRange(Round((Conversion / FPreviousConversion - 1) * 300), -90, 90);
  ConversionArrow.Invalidate;
end;

procedure TForm1.ConversionArrowGetValueText(Sender: TObject; var AText: string);
begin
  AText := Format(CConversion, [Conversion]);
end;

{ live }

{ the visits and orders of the tick, as many as an average day brings in that time, go into the current hour;
  after midnight a new day starts }
procedure TForm1.LiveTimerTimer(Sender: TObject);
var
  I: Integer;
begin
  if FDay <> Date then
  begin
    StartDay;
    ShowPeriod;
  end;
  AddHours;
  AddVisits(LiveTimer.Interval);
  for I := 1 to Arrivals(CDayOrders, LiveTimer.Interval) do
    AddOrder(High(FHours));
  ShowSales;
end;

{ theme }

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  if Sender = DarkButton then
    ThemeManager.Theme := CDarkTheme
  else
    ThemeManager.Theme := CLightTheme;
end;

{ the panels and labels take the colors of the theme in effect }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
  I: Integer;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintBars([Body, KpiRow, SidePanel, SideRow], t[ttWindowBackground]);
  {$IFNDEF FMX}
  BodyScroll.Color := t[ttWindowBackground];
  PaintBars([PeriodTools], t[ttSurface]);
  {$ENDIF}
  PaintBars([Header, ProductPanel, ProductHead, Product1, Product1Info, Product2, Product2Info, Product3, Product3Info,
    Product4, Product4Info, OrdersTile, OrdersHead, ConversionTile, ConversionHead, FunnelTile, FunnelHead],
    t[ttSurface]);
  PaintBars([HeaderLine, ProductHeadLine, Product1Line, Product2Line, Product3Line], t[ttDivider]);
  PaintTexts([TitleLabel, Product1Name, Product2Name, Product3Name, Product4Name, Product1Value, Product2Value,
    Product3Value, Product4Value, OrdersTitle, ConversionTitle, FunnelTitle], t[ttText]);
  PaintTexts([RangeLabel, ProductHeadName, ProductHeadSeries, ProductHeadValue, ProductHeadChange, Product1Category,
    Product2Category, Product3Category, Product4Category, OrdersNote, ConversionNote, FunnelNote],
    t[ttTextSecondary]);
  FGoodColor := t[ttSuccess];
  FBadColor := t[ttError];
  for I := 0 to High(FProducts) do
    ShowProduct(I);
  ShowSwitches;
end;

{ the switches show the period and the theme in effect }
procedure TForm1.ShowSwitches;
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintSwitch(DayButton, FPeriod = dpDay, t);
  PaintSwitch(WeekButton, FPeriod = dpWeek, t);
  PaintSwitch(MonthButton, FPeriod = dpMonth, t);
  PaintSwitch(QuarterButton, FPeriod = dpQuarter, t);
  PaintSwitch(LightButton, t.Mode = tmLight, t);
  PaintSwitch(DarkButton, t.Mode = tmDark, t);
end;

{ the window }

procedure TForm1.FormResize(Sender: TObject);
begin
  FitHeader;
  ArrangeBody;
end;

function TForm1.ScaledSize(ASize: Single): Single;
begin
  {$IFDEF VCL}{$IF CompilerVersion >= 34}
  Result := ASize * ScaleFactor;
  {$ELSE}
  Result := ASize;
  {$IFEND}{$ELSE}
  Result := ASize;
  {$ENDIF}
end;

{ the period buttons follow the title while they fit between it and the theme switch, else they take a row of their
  own under the title, in line with it; the date range shows while the header has room for it }
procedure TForm1.FitHeader;
var
  title, periods, switch, row: Single;
  stacked: Boolean;
begin
  title := TitleLabel.Margins.Left + TitleLabel.Width;
  periods := ScaledSize(FPeriodsLeft) + DayButton.Width + WeekButton.Width + MonthButton.Width + QuarterButton.Width;
  switch := LightButton.Width + DarkButton.Width + DarkButton.Margins.Right;
  stacked := title + periods + switch > Header.Width;
  RangeLabel.Visible := title + Ord(not stacked) * periods + RangeLabel.Margins.Left + RangeLabel.Width + switch <=
    Header.Width;
  row := ScaledSize(FHeaderRow);
  Header.Height := Round(row * (1 + Ord(stacked)));
  if stacked then
  begin
    DayButton.Margins.Left := Round(TitleLabel.Margins.Left);
    {$IFDEF FMX}
    PeriodTools.Align := TAlignLayout.Bottom;
    {$ELSE}
    PeriodTools.Align := alBottom;
    {$ENDIF}
    PeriodTools.Height := Round(row);
  end
  else
  begin
    DayButton.Margins.Left := Round(ScaledSize(FPeriodsLeft));
    // the buttons go back between the title and the date range
    {$IFDEF FMX}
    PeriodTools.Position.X := title;
    PeriodTools.Align := TAlignLayout.Left;
    {$ELSE}
    PeriodTools.Left := Round(title);
    PeriodTools.Align := alLeft;
    {$ENDIF}
    PeriodTools.Width := Round(periods);
  end;
end;

{ the KPI cards in a row and the side tiles beside the product table, or in a narrow body the cards in two rows and
  the side tiles under the table; the body fills the window, but keeps the height its parts need: on a small screen
  the scroll box scrolls it }
procedure TForm1.ArrangeBody;
var
  gap, panel, cardRow: Single;
  narrow: Boolean;
  least, columns: Integer;
begin
  {$IFDEF WEBLIB}
  // a browser window can be narrower than the least width: the body keeps it and the scroll box scrolls sideways
  if BodyScroll.Width < CMinWidth then
  begin
    Body.Align := alNone;
    Body.Width := CMinWidth;
  end
  else
    Body.Align := alTop;
  {$ENDIF}
  gap := KpiRow.Margins.Bottom;
  panel := ScaledSize(FPanelHeight);
  narrow := Body.Width - Body.Padding.Left - Body.Padding.Right < ScaledSize(FProductWidth + 2 * CTileMinWidth) +
    2 * gap;
  columns := 4;
  if narrow then
    columns := 2;
  cardRow := KpiRow.Width;
  ArrangeCards(KpiRow, [RevenueCard, OrdersCard, AverageCard, ReturnsCard], columns, gap);
  {$IFDEF FMX}
  if narrow then
  begin
    ProductPanel.Align := TAlignLayout.Top;
    ProductPanel.Height := panel;
    SidePanel.Position.Y := ProductPanel.Position.Y + panel;
    SidePanel.Align := TAlignLayout.Top;
    SidePanel.Height := panel;
    SidePanel.Margins.Rect := RectF(0, gap, 0, 0);
  end
  else
  begin
    ProductPanel.Align := TAlignLayout.Left;
    ProductPanel.Width := ScaledSize(FProductWidth);
    SidePanel.Align := TAlignLayout.Client;
    SidePanel.Margins.Rect := RectF(gap, 0, 0, 0);
  end;
  {$ELSE}
  if narrow then
  begin
    ProductPanel.Align := alTop;
    ProductPanel.Height := Round(panel);
    SidePanel.Top := ProductPanel.Top + ProductPanel.Height;
    SidePanel.Align := alTop;
    SidePanel.Height := Round(panel);
    SidePanel.Margins.Left := 0;
    SidePanel.Margins.Top := Round(gap);
  end
  else
  begin
    ProductPanel.Align := alLeft;
    ProductPanel.Width := Round(ScaledSize(FProductWidth));
    SidePanel.Align := alClient;
    SidePanel.Margins.Left := Round(gap);
    SidePanel.Margins.Top := 0;
  end;
  {$ENDIF}
  least := Round(Body.Padding.Top + KpiRow.Height + gap + panel + Body.Padding.Bottom);
  if narrow then
    least := least + Round(gap + panel);
  Body.Height := Max(least, Round(BodyScroll.Height));
  // the new height can show or hide the scroll bar, which changes the width of the card row
  if KpiRow.Width <> cardRow then
    ArrangeCards(KpiRow, [RevenueCard, OrdersCard, AverageCard, ReturnsCard], columns, gap);
  FitNote(OrdersHead, OrdersTitle, OrdersNote, gap);
  FitNote(ConversionHead, ConversionTitle, ConversionNote, gap);
  FitNote(FunnelHead, FunnelTitle, FunnelNote, gap);
end;

{$IFNDEF WEBLIB}
{ on a small screen the window fits the work area }
procedure TForm1.FitToScreen;
begin
  if (Width > Screen.WorkAreaWidth) or (Height > Screen.WorkAreaHeight) then
    SetBounds(Round(Screen.WorkAreaLeft), Round(Screen.WorkAreaTop), Min(Width, Round(Screen.WorkAreaWidth)),
      Min(Height, Round(Screen.WorkAreaHeight)));
end;
{$ENDIF}

{$IFDEF VCL}
{ a VCL scroll box does not scroll with the mouse wheel by itself }
procedure TForm1.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  BodyScroll.VertScrollBar.Position := BodyScroll.VertScrollBar.Position - WheelDelta;
  Handled := True;
end;
{$ENDIF}

end.
