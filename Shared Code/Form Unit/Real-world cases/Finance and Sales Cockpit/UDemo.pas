unit UDemo;

{ TMS FNC Dashboard Pack - Finance and Sales Cockpit

  The results of a company on four pages: the figures, the budget, the regions and the orders behind them. One
  filter goes over all of them.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetDistributionIndicator, VCL.TMSFNCWidgetGauge,
  VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetKPICard, VCL.TMSFNCWidgetSetPoint, VCL.TMSFNCWidgetSparkline,
  VCL.TMSFNCWidgetProgress, System.IOUtils,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.ListBox, FMX.TMSFNCTypes,
  FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetBulletGraph, FMX.TMSFNCWidgetDistributionIndicator,
  FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetKPICard, FMX.TMSFNCWidgetSetPoint,
  FMX.TMSFNCWidgetSparkline, FMX.TMSFNCWidgetProgress, System.IOUtils,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetDistributionIndicator, WEBLib.TMSFNCWidgetGauge,
  WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetKPICard, WEBLib.TMSFNCWidgetSetPoint,
  WEBLib.TMSFNCWidgetSparkline, WEBLib.TMSFNCWidgetProgress,
  {$ENDIF}
  UDemoPage, USalesData;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    TitleLabel: TLabel;
    PageSwitch: TDemoPanel;
    PageCompanyButton: TDemoBar;
    {$IFDEF FMX}
    PageCompanyButtonText: TLabel;
    {$ENDIF}
    PageBudgetButton: TDemoBar;
    {$IFDEF FMX}
    PageBudgetButtonText: TLabel;
    {$ENDIF}
    PageRegionButton: TDemoBar;
    {$IFDEF FMX}
    PageRegionButtonText: TLabel;
    {$ENDIF}
    PageOrdersButton: TDemoBar;
    {$IFDEF FMX}
    PageOrdersButtonText: TLabel;
    {$ENDIF}
    HeaderTools: TDemoPanel;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    FilterBar: TDemoBar;
    PeriodFilter: TDemoPanel;
    PeriodLabel: TLabel;
    PeriodCombo: TComboBox;
    RegionFilter: TDemoPanel;
    RegionLabel: TLabel;
    RegionCombo: TComboBox;
    ProductFilter: TDemoPanel;
    ProductLabel: TLabel;
    ProductCombo: TComboBox;
    CompareFilter: TDemoPanel;
    CompareLabel: TLabel;
    CompareCombo: TComboBox;
    ClearButton: TButton;
    CountLabel: TLabel;
    CompanyScroll: TDemoScroll;
    CompanyBoard: TTMSFNCDashboardBoard;
    Revenue: TTMSFNCWidgetKPICard;
    Margin: TTMSFNCWidgetKPICard;
    Costs: TTMSFNCWidgetKPICard;
    Customers: TTMSFNCWidgetKPICard;
    Invoices: TTMSFNCWidgetKPICard;
    Months: TTMSFNCWidgetSparkline;
    Channels: TTMSFNCWidgetDistributionIndicator;
    RevenueTarget: TTMSFNCWidgetBulletGraph;
    MarginTarget: TTMSFNCWidgetBulletGraph;
    BudgetScroll: TDemoScroll;
    BudgetBoard: TTMSFNCDashboardBoard;
    DepartmentsPanel: TDemoBar;
    DepartmentsRowsPanel: TDemoPanel;
    DepartmentsBox: TPaintBox;
    DepartmentsBoard: TTMSFNCDashboardBoard;
    Department1Bullet: TTMSFNCWidgetBulletGraph;
    Department2Bullet: TTMSFNCWidgetBulletGraph;
    Department3Bullet: TTMSFNCWidgetBulletGraph;
    Department4Bullet: TTMSFNCWidgetBulletGraph;
    Department5Bullet: TTMSFNCWidgetBulletGraph;
    Department6Bullet: TTMSFNCWidgetBulletGraph;
    Spent: TTMSFNCWidgetSparkline;
    YearBudget: TTMSFNCWidgetGauge;
    RegionScroll: TDemoScroll;
    RegionBoard: TTMSFNCDashboardBoard;
    RegionsPanel: TDemoBar;
    RegionsRowsPanel: TDemoPanel;
    RegionsBox: TPaintBox;
    RegionsBoard: TTMSFNCDashboardBoard;
    Region1Trend: TTMSFNCWidgetSparkline;
    Region2Trend: TTMSFNCWidgetSparkline;
    Region3Trend: TTMSFNCWidgetSparkline;
    Region4Trend: TTMSFNCWidgetSparkline;
    Region5Trend: TTMSFNCWidgetSparkline;
    Region6Trend: TTMSFNCWidgetSparkline;
    RegionsRow: TDemoPanel;
    OrdersButton: TButton;
    AllButton: TButton;
    RegionRevenue: TTMSFNCWidgetKPICard;
    RegionOrders: TTMSFNCWidgetKPICard;
    RegionAverage: TTMSFNCWidgetKPICard;
    Funnel: TTMSFNCWidgetDistributionIndicator;
    Score: TTMSFNCWidgetSetPoint;
    OrdersScroll: TDemoScroll;
    OrdersBoard: TTMSFNCDashboardBoard;
    OrdersPanel: TDemoBar;
    OrdersBox: TPaintBox;
    OrdersRow: TDemoPanel;
    ExportButton: TButton;
    ExportLabel: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure PageButtonClick(Sender: TObject);
    procedure FilterComboChange(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
    procedure OrdersButtonClick(Sender: TObject);
    procedure AllButtonClick(Sender: TObject);
    procedure ExportButtonClick(Sender: TObject);
    procedure DepartmentsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure RegionsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure OrdersBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure DepartmentsBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
    procedure RegionsBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
  private
    FPage: TDemoPage;
    FDepartment: Integer;
    function Filter: TOrderFilter;
    { last year has this share of growth in it when the figures are compared with the plan }
    function Growth: Double;
    { the share of January to September the chosen period is }
    function PeriodShare: Double;
    function Spending(ADepartment, AFirstMonth, ALastMonth: Integer): Double;
    function Bullet(ADepartment: Integer): TTMSFNCWidgetBulletGraph;
    function Trend(ARegion: Integer): TTMSFNCWidgetSparkline;
    procedure ShowPage(AButton: TDemoBar);
    procedure ShowFigures;
    procedure ShowCompany(const ANow, ABefore: TTotals);
    procedure ShowBudget;
    procedure ShowRegions(const ANow, ABefore: TTotals);
    procedure ShowCard(ACard: TTMSFNCWidgetKPICard; AValue, ABefore: Double);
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
  CAccent = $4A3BAA;
  CDepartmentRows = 7;
  CRegionRows = 7;
  COrderRows = 12;
  CPlannedGrowth = 1.05;
  CMillion = 1000000;
  CScores: array[0..5] of Double = (8.7, 8.2, 7.4, 9.0, 7.9, 7.1);
  // the steps in front of an order, for every order
  CSteps: array[0..3] of Double = (2.54, 1.73, 1.21, 1);

procedure TForm1.FormCreate(Sender: TObject);
begin
  CreateOrders;
  FDepartment := 1;
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  ShowFigures;
end;

{ the pages }

procedure TForm1.ShowPage(AButton: TDemoBar);
begin
  FPage.Select([PageCompanyButton, PageBudgetButton, PageRegionButton, PageOrdersButton], AButton);
  CompanyScroll.Visible := AButton = PageCompanyButton;
  BudgetScroll.Visible := AButton = PageBudgetButton;
  RegionScroll.Visible := AButton = PageRegionButton;
  OrdersScroll.Visible := AButton = PageOrdersButton;
  FPage.FitBoards;
end;

procedure TForm1.PageButtonClick(Sender: TObject);
begin
  ShowPage(TDemoBar(Sender));
end;

procedure TForm1.OrdersButtonClick(Sender: TObject);
begin
  ShowPage(PageOrdersButton);
end;

{ the filter: the four boxes at the top, for every page }

function TForm1.Filter: TOrderFilter;
begin
  Result.FirstMonth := 0;
  Result.LastMonth := CLastMonth;
  if PeriodCombo.ItemIndex > 0 then
  begin
    Result.FirstMonth := (PeriodCombo.ItemIndex - 1) * 3;
    Result.LastMonth := Result.FirstMonth + 2;
  end;
  // the first choice of a box is all, which the filter knows as -1
  Result.Region := RegionCombo.ItemIndex - 1;
  Result.Product := ProductCombo.ItemIndex - 1;
end;

function TForm1.Growth: Double;
begin
  Result := 1;
  if CompareCombo.ItemIndex = 1 then
    Result := CPlannedGrowth;
end;

function TForm1.PeriodShare: Double;
begin
  Result := (Filter.LastMonth - Filter.FirstMonth + 1) / (CLastMonth + 1);
end;

procedure TForm1.FilterComboChange(Sender: TObject);
begin
  if Assigned(FPage) then
    ShowFigures;
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  PeriodCombo.ItemIndex := 0;
  RegionCombo.ItemIndex := 0;
  ProductCombo.ItemIndex := 0;
  CompareCombo.ItemIndex := 0;
  ShowFigures;
end;

procedure TForm1.AllButtonClick(Sender: TObject);
begin
  RegionCombo.ItemIndex := 0;
  ShowFigures;
end;

{ counts the orders once and gives every page its figures }
procedure TForm1.ShowFigures;
var
  now, before: TTotals;
begin
  now := CountOrders(Filter, False);
  before := CountOrders(Filter, True);
  SetText(CountLabel, FormatFloat('#,##0', now.Orders) + ' sample orders');
  ShowCompany(now, before);
  ShowBudget;
  ShowRegions(now, before);
  RedrawBox(OrdersBox);
end;

procedure TForm1.ShowCard(ACard: TTMSFNCWidgetKPICard; AValue, ABefore: Double);
begin
  ACard.Value := AValue;
  ACard.PreviousValue := ABefore * Growth;
  ACard.DeltaCaption := 'vs last year';
  if CompareCombo.ItemIndex = 1 then
    ACard.DeltaCaption := 'vs plan';
end;

{ Company }

function Share(APart, AWhole: Double): Double;
begin
  Result := 0;
  if AWhole <> 0 then
    Result := APart / AWhole;
end;

procedure TForm1.ShowCompany(const ANow, ABefore: TTotals);
var
  I: Integer;
  target: Double;
begin
  ShowCard(Revenue, ANow.Revenue / CMillion, ABefore.Revenue / CMillion);
  ShowCard(Costs, ANow.Cost / CMillion, ABefore.Cost / CMillion);
  ShowCard(Customers, ANow.NewCustomers, ABefore.NewCustomers);
  // the older orders are paid: the plan for the open invoices is a tenth of the revenue of last year
  ShowCard(Invoices, ANow.OpenAmount / 1000, ABefore.Revenue / 10000);
  Invoices.DeltaCaption := 'vs plan';
  Margin.Value := 100 * Share(ANow.Revenue - ANow.Cost, ANow.Revenue);
  Margin.PreviousValue := 100 * Share(ABefore.Revenue - ABefore.Cost, ABefore.Revenue);
  Revenue.History.Clear;
  Margin.History.Clear;
  Costs.History.Clear;
  Months.Values.Clear;
  for I := Filter.FirstMonth to Filter.LastMonth do
  begin
    Revenue.History.Add.Value := ANow.PerMonth[I];
    Costs.History.Add.Value := ANow.CostPerMonth[I];
    Margin.History.Add.Value := Share(ANow.PerMonth[I] - ANow.CostPerMonth[I], ANow.PerMonth[I]);
    Months.AddValue(Round(ANow.PerMonth[I] / 1000));
  end;
  for I := 0 to High(CChannels) do
    Channels.Values[I].Value := ANow.PerChannel[I];
  target := ABefore.Revenue * CPlannedGrowth;
  RevenueTarget.Maximum := target * 1.4;
  RevenueTarget.Target := target;
  RevenueTarget.Value := ANow.Revenue;
  RevenueTarget.Bands.Items.Clear;
  RevenueTarget.Bands.Add(0, target * 0.8, wbkBad);
  RevenueTarget.Bands.Add(target * 0.8, target, wbkWarning);
  RevenueTarget.Bands.Add(target, target * 1.4, wbkGood);
  MarginTarget.Value := Margin.Value;
end;

{ Budget }

function TForm1.Bullet(ADepartment: Integer): TTMSFNCWidgetBulletGraph;
begin
  Result := FindComponent(Format('Department%dBullet', [ADepartment + 1])) as TTMSFNCWidgetBulletGraph;
end;

{ what a department spent from one month to another, in thousands: more every month }
function TForm1.Spending(ADepartment, AFirstMonth, ALastMonth: Integer): Double;
var
  I: Integer;
begin
  Result := 0;
  for I := AFirstMonth to ALastMonth do
    Result := Result + Round(CActual[ADepartment] / (CLastMonth + 1) * (0.8 + 0.05 * I + 0.08 * Sin(I * 2 + ADepartment)));
end;

{ the budget belongs to the company, so only the period of the filter counts here }
procedure TForm1.ShowBudget;
var
  I: Integer;
  budget, actual: Double;
begin
  budget := 0;
  actual := 0;
  for I := 0 to High(CDepartments) do
  begin
    budget := budget + CBudget[I];
    actual := actual + Spending(I, 0, CLastMonth);
    Bullet(I).Maximum := 140;
    Bullet(I).Target := 100;
    Bullet(I).Value := 100 * Spending(I, Filter.FirstMonth, Filter.LastMonth) / (CBudget[I] * PeriodShare);
    Bullet(I).Bands.Items.Clear;
    Bullet(I).Bands.Add(0, 100, wbkGood);
    Bullet(I).Bands.Add(100, 105, wbkWarning);
    Bullet(I).Bands.Add(105, 140, wbkBad);
  end;
  // the whole year, whatever the period: nine of the twelve months are over
  YearBudget.Value := 100 * actual / (budget * 12 / (CLastMonth + 1));
  BudgetBoard.Tiles.TileOf(Spent).Title := CDepartments[FDepartment];
  Spent.Values.Clear;
  for I := Filter.FirstMonth to Filter.LastMonth do
    Spent.AddValue(Spending(FDepartment, I, I));
  RedrawBox(DepartmentsBox);
end;

procedure TForm1.DepartmentsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
const
  CColumns = 'L3R2R2P3';
var
  g: TTMSFNCGraphics;
  I: Integer;
  h, difference, paid: Double;
  text: string;
  token: TTMSFNCThemeToken;
begin
  h := DepartmentsBox.Height / CDepartmentRows;
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}DepartmentsBox.{$ENDIF}Canvas);
  try
    DrawTableRow(g, DepartmentsBox.Width, h, 0, ['Department', 'Budget', 'Actual', 'Difference'], CColumns, False,
      gcNull);
    for I := 0 to High(CDepartments) do
    begin
      paid := Spending(I, Filter.FirstMonth, Filter.LastMonth);
      difference := paid - CBudget[I] * PeriodShare;
      text := Format('€ %.0nk under', [-difference]);
      token := ttSuccess;
      if difference > 0 then
      begin
        text := Format('€ %.0nk over', [difference]);
        token := ttError;
      end;
      DrawTableRow(g, DepartmentsBox.Width, h, I + 1, [CDepartments[I], Format('€ %.0nk', [CBudget[I] * PeriodShare]),
        Format('€ %.0nk', [paid]), text], CColumns, I = FDepartment, DemoColor(token));
    end;
  finally
    g.Free;
  end;
end;

procedure TForm1.DepartmentsBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: TDemoPixel);
var
  row: Integer;
begin
  row := Trunc(Y * CDepartmentRows / DepartmentsBox.Height) - 1;
  if (row < 0) or (row > High(CDepartments)) then
    Exit;
  FDepartment := row;
  ShowBudget;
end;

{ Region }

function TForm1.Trend(ARegion: Integer): TTMSFNCWidgetSparkline;
begin
  Result := FindComponent(Format('Region%dTrend', [ARegion + 1])) as TTMSFNCWidgetSparkline;
end;

procedure TForm1.ShowRegions(const ANow, ABefore: TTotals);
var
  I, J: Integer;
  one: TOrderFilter;
  totals: TTotals;
begin
  ShowCard(RegionRevenue, ANow.Revenue / CMillion, ABefore.Revenue / CMillion);
  ShowCard(RegionOrders, ANow.Orders, ABefore.Orders);
  ShowCard(RegionAverage, Share(ANow.Revenue, ANow.Orders), Share(ABefore.Revenue, ABefore.Orders));
  RegionRevenue.History.Clear;
  for I := Filter.FirstMonth to Filter.LastMonth do
    RegionRevenue.History.Add.Value := ANow.PerMonth[I];
  for I := 0 to High(CSteps) do
    Funnel.Values[I].Value := Round(ANow.Orders * CSteps[I]);
  Score.Value := 8.1;
  if Filter.Region >= 0 then
    Score.Value := CScores[Filter.Region];
  // the list shows every region, whatever region is chosen
  one := Filter;
  for I := 0 to High(CRegions) do
  begin
    one.Region := I;
    totals := CountOrders(one, False);
    Trend(I).Values.Clear;
    for J := one.FirstMonth to one.LastMonth do
      Trend(I).AddValue(totals.PerMonth[J]);
  end;
  RedrawBox(RegionsBox);
end;

procedure TForm1.RegionsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
const
  CColumns = 'L3R3P3';
var
  g: TTMSFNCGraphics;
  I: Integer;
  h: Single;
  one: TOrderFilter;
  now, change: Double;
  token: TTMSFNCThemeToken;
begin
  h := RegionsBox.Height / CRegionRows;
  one := Filter;
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}RegionsBox.{$ENDIF}Canvas);
  try
    DrawTableRow(g, RegionsBox.Width, h, 0, ['Region', 'Revenue', 'Change'], CColumns, False, gcNull);
    for I := 0 to High(CRegions) do
    begin
      one.Region := I;
      now := CountOrders(one, False).Revenue;
      change := 100 * (Share(now, CountOrders(one, True).Revenue * Growth) - 1);
      token := ttSuccess;
      if change < 0 then
        token := ttError;
      DrawTableRow(g, RegionsBox.Width, h, I + 1, [CRegions[I], Format('€ %.2f M', [now / CMillion]),
        Format('%.0f %%', [change])], CColumns, I = Filter.Region, DemoColor(token));
    end;
  finally
    g.Free;
  end;
end;

{ a click chooses the region in the filter, so every page follows }
procedure TForm1.RegionsBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
var
  row: Integer;
begin
  row := Trunc(Y * CRegionRows / RegionsBox.Height) - 1;
  if (row < 0) or (row > High(CRegions)) then
    Exit;
  RegionCombo.ItemIndex := row + 1;
  ShowFigures;
end;

{ Orders }

function OrderDate(const AOrder: TOrder): string;
begin
  Result := Format('%.2d-%.2d-2026', [AOrder.Day, AOrder.Month + 1]);
end;

procedure TForm1.OrdersBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
const
  CColumns = 'L1L2L1L1L1R1P1';
  CStatusTokens: array[TOrderStatus] of TTMSFNCThemeToken = (ttSuccess, ttWarning, ttError);
var
  g: TTMSFNCGraphics;
  I, row: Integer;
  h: Single;
  o: TOrder;
begin
  h := OrdersBox.Height / COrderRows;
  row := 0;
  I := 0;
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}OrdersBox.{$ENDIF}Canvas);
  try
    DrawTableRow(g, OrdersBox.Width, h, 0, ['Order', 'Customer', 'Region', 'Group', 'Date', 'Amount', 'Status'],
      CColumns, False, gcNull);
    while (I <= High(Orders)) and (row < COrderRows - 1) do
    begin
      o := Orders[I];
      Inc(I);
      if not MatchesFilter(o, Filter, False) then
        Continue;
      Inc(row);
      DrawTableRow(g, OrdersBox.Width, h, row, [IntToStr(o.Number), CCustomers[o.Customer], CRegions[o.Region],
        CProducts[o.Product], OrderDate(o), Format('€ %.2n', [o.Amount]), CStatusTexts[o.Status]], CColumns, False,
        DemoColor(CStatusTokens[o.Status]));
    end;
  finally
    g.Free;
  end;
end;

{ every order that passes the filter, as a file in the documents folder or as a download in the browser }
procedure TForm1.ExportButtonClick(Sender: TObject);
const
  CFileName = 'TMS FNC cockpit orders.csv';
var
  lines: TStringList;
  I: Integer;
  o: TOrder;
begin
  lines := TStringList.Create;
  try
    lines.Add('Order;Customer;Region;Group;Date;Amount;Status');
    for I := 0 to High(Orders) do
    begin
      o := Orders[I];
      if MatchesFilter(o, Filter, False) then
        lines.Add(Format('%d;%s;%s;%s;%s;%.2f;%s', [o.Number, CCustomers[o.Customer], CRegions[o.Region],
          CProducts[o.Product], OrderDate(o), o.Amount, CStatusTexts[o.Status]]));
    end;
    {$IFDEF WEBLIB}
    Application.DownloadTextFile(lines.Text, CFileName);
    SetText(ExportLabel, Format('%d orders in %s', [lines.Count - 1, CFileName]));
    {$ELSE}
    lines.SaveToFile(TPath.Combine(TPath.GetDocumentsPath, CFileName), TEncoding.UTF8);
    SetText(ExportLabel, Format('%d orders in %s', [lines.Count - 1,
      TPath.Combine(TPath.GetDocumentsPath, CFileName)]));
    {$ENDIF}
  finally
    lines.Free;
  end;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
