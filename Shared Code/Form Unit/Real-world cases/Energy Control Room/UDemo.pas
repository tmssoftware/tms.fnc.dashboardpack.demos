unit UDemo;

{ TMS FNC Dashboard Pack - Energy Control Room

  The control room of a power company: the flow of power now, the sites and their units, the alarms to acknowledge
  and the limits that raise them.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard, VCL.TMSFNCLooks,
  VCL.TMSFNCWidgetArrow, VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetDistributionIndicator, VCL.TMSFNCWidgetGauge,
  VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetKPICard, VCL.TMSFNCWidgetLinearGauge, VCL.TMSFNCWidgetMatrixLabel,
  VCL.TMSFNCWidgetProgress, VCL.TMSFNCWidgetSparkline, VCL.TMSFNCWidgetStatusLight, VCL.TMSFNCWidgetStatusStrip,
  VCL.TMSFNCWidgetBandsEditor,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes,
  FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCLooks, FMX.TMSFNCWidgetArrow, FMX.TMSFNCWidgetBulletGraph,
  FMX.TMSFNCWidgetDistributionIndicator, FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetKPICard, FMX.TMSFNCWidgetLinearGauge, FMX.TMSFNCWidgetMatrixLabel, FMX.TMSFNCWidgetProgress,
  FMX.TMSFNCWidgetSparkline, FMX.TMSFNCWidgetStatusLight, FMX.TMSFNCWidgetStatusStrip, FMX.TMSFNCWidgetBandsEditor,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCWidgetArrow, WEBLib.TMSFNCWidgetBulletGraph,
  WEBLib.TMSFNCWidgetDistributionIndicator, WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes,
  WEBLib.TMSFNCWidgetKPICard, WEBLib.TMSFNCWidgetLinearGauge, WEBLib.TMSFNCWidgetMatrixLabel,
  WEBLib.TMSFNCWidgetProgress, WEBLib.TMSFNCWidgetSparkline, WEBLib.TMSFNCWidgetStatusLight,
  WEBLib.TMSFNCWidgetStatusStrip, WEBLib.TMSFNCWidgetBandsEditor,
  {$ENDIF}
  UDemoPage, UEnergyData;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Timer: TTimer;
    BandsEditor: TTMSFNCWidgetBandsEditor;
    Header: TDemoBar;
    TitleLabel: TLabel;
    PageSwitch: TDemoPanel;
    PageOverviewButton: TDemoBar;
    {$IFDEF FMX}
    PageOverviewButtonText: TLabel;
    {$ENDIF}
    PageSitesButton: TDemoBar;
    {$IFDEF FMX}
    PageSitesButtonText: TLabel;
    {$ENDIF}
    PageAlarmsButton: TDemoBar;
    {$IFDEF FMX}
    PageAlarmsButtonText: TLabel;
    {$ENDIF}
    PageLimitsButton: TDemoBar;
    {$IFDEF FMX}
    PageLimitsButtonText: TLabel;
    {$ENDIF}
    HeaderTools: TDemoPanel;
    GridText: TTMSFNCWidgetMatrixLabel;
    ClockLabel: TLabel;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    OverviewScroll: TDemoScroll;
    OverviewBoard: TTMSFNCDashboardBoard;
    FlowPanel: TDemoBar;
    FlowBox: TPaintBox;
    Frequency: TTMSFNCWidgetGauge;
    Battery: TTMSFNCWidgetLinearGauge;
    Renewable: TTMSFNCWidgetKPICard;
    Energy: TTMSFNCWidgetKPICard;
    Carbon: TTMSFNCWidgetKPICard;
    Price: TTMSFNCWidgetKPICard;
    SitesPage: TDemoPanel;
    SitesSide: TDemoBar;
    SitesSideLine: TDemoBar;
    SitesSidePanel: TDemoPanel;
    SitesLabel: TLabel;
    SitesRowsPanel: TDemoPanel;
    SitesBox: TPaintBox;
    SitesBoard: TTMSFNCDashboardBoard;
    Site1Trend: TTMSFNCWidgetSparkline;
    Site2Trend: TTMSFNCWidgetSparkline;
    Site3Trend: TTMSFNCWidgetSparkline;
    Site4Trend: TTMSFNCWidgetSparkline;
    Site5Trend: TTMSFNCWidgetSparkline;
    SiteBar: TDemoBar;
    SiteLabel: TLabel;
    SiteNoteLabel: TLabel;
    SiteButtons: TDemoPanel;
    AlarmsButton: TButton;
    LimitsButton: TButton;
    SiteScroll: TDemoScroll;
    SiteBoard: TTMSFNCDashboardBoard;
    Wind: TTMSFNCWidgetGauge;
    WindAngle: TTMSFNCWidgetArrow;
    Output: TTMSFNCWidgetBulletGraph;
    Oil: TTMSFNCWidgetLinearGauge;
    UnitBoard: TTMSFNCDashboardBoard;
    Unit1Light: TTMSFNCWidgetStatusLight;
    Unit2Light: TTMSFNCWidgetStatusLight;
    Unit3Light: TTMSFNCWidgetStatusLight;
    Unit4Light: TTMSFNCWidgetStatusLight;
    Unit5Light: TTMSFNCWidgetStatusLight;
    Unit6Light: TTMSFNCWidgetStatusLight;
    Unit7Light: TTMSFNCWidgetStatusLight;
    Unit8Light: TTMSFNCWidgetStatusLight;
    Available: TTMSFNCWidgetStatusStrip;
    Power: TTMSFNCWidgetSparkline;
    AlarmsScroll: TDemoScroll;
    AlarmsBoard: TTMSFNCDashboardBoard;
    Open: TTMSFNCWidgetStatusLight;
    PerHour: TTMSFNCWidgetSparkline;
    Answered: TTMSFNCWidgetProgress;
    Origin: TTMSFNCWidgetDistributionIndicator;
    AlarmsPanel: TDemoBar;
    AlarmsRow: TDemoPanel;
    FilterSwitch: TDemoPanel;
    FilterOpenButton: TDemoBar;
    {$IFDEF FMX}
    FilterOpenButtonText: TLabel;
    {$ENDIF}
    FilterAllTodayButton: TDemoBar;
    {$IFDEF FMX}
    FilterAllTodayButtonText: TLabel;
    {$ENDIF}
    FilterLast7DaysButton: TDemoBar;
    {$IFDEF FMX}
    FilterLast7DaysButtonText: TLabel;
    {$ENDIF}
    FindEdit: TEdit;
    AlarmsBox: TPaintBox;
    LimitsScroll: TDemoScroll;
    LimitsBoard: TTMSFNCDashboardBoard;
    SignalsPanel: TDemoBar;
    SignalsRowsPanel: TDemoPanel;
    SignalsBox: TPaintBox;
    SignalsBoard: TTMSFNCDashboardBoard;
    Signal1Bullet: TTMSFNCWidgetBulletGraph;
    Signal2Bullet: TTMSFNCWidgetBulletGraph;
    Signal3Bullet: TTMSFNCWidgetBulletGraph;
    Signal4Bullet: TTMSFNCWidgetBulletGraph;
    Signal5Bullet: TTMSFNCWidgetBulletGraph;
    Signal6Bullet: TTMSFNCWidgetBulletGraph;
    Signal7Bullet: TTMSFNCWidgetBulletGraph;
    Limit: TTMSFNCWidgetGauge;
    BandsPanel: TDemoBar;
    BandsBox: TPaintBox;
    AlarmCheck: TCheckBox;
    SavedLabel: TLabel;
    BandsRow: TDemoPanel;
    EditButton: TButton;
    UndoButton: TButton;
    SaveButton: TButton;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure PageButtonClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure AlarmsButtonClick(Sender: TObject);
    procedure LimitsButtonClick(Sender: TObject);
    procedure UnitLightClick(Sender: TObject);
    procedure FilterButtonClick(Sender: TObject);
    procedure FindEditChange(Sender: TObject);
    procedure AlarmCheckChange(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure UndoButtonClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure FlowBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure SitesBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure AlarmsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure SignalsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure BandsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure SitesBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
    procedure AlarmsBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
    procedure SignalsBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
  private
    FPage: TDemoPage;
    FSite: Integer;
    FSignal: Integer;
    FSeconds: Integer;
    FAlarms: array of TAlarm;
    // the rows of the alarm list: the numbers of the alarms that pass the filter
    FRows: array of Integer;
    // the limits as they were saved
    FSaved: array[0..6] of TTMSFNCWidgetBands;
    FEdited: array[0..High(CSignals)] of Boolean;
    function Trend(ASite: Integer): TTMSFNCWidgetSparkline;
    function Signal(AIndex: Integer): TTMSFNCWidgetBulletGraph;
    procedure ShowPage(AButton: TDemoBar);
    procedure ShowSite(ASite: Integer);
    procedure ShowSignal(ASignal: Integer);
    procedure ShowAlarms;
    procedure ShowLimits(const AText: string);
    procedure LimitsEdited;
    procedure ShowAvailable(AShare: Double);
    procedure RaiseAlarms;
    procedure DrawNode(AGraphics: TTMSFNCGraphics; const ARect: TRectF; const AText: string; AValue: Double;
      AColor: TTMSFNCGraphicsColor);
  public
    destructor Destroy; override;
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
  CAccent = $0B7371;
  CSiteRows = 6;
  CAlarmRows = 10;
  CSignalRows = 8;
  CBandRows = 5;
  CEdited = 'Changed, not saved yet';
  // the flow in MW: three sources at the left, three uses at the right
  CSources: array[0..2] of string = ('Solar parks', 'Wind farms', 'Battery');
  CSourcePower: array[0..2] of Double = (38.4, 71.2, 8.6);
  CUses: array[0..2] of string = ('Cities', 'Industry', 'Export');
  CUsePower: array[0..2] of Double = (62, 41.7, 14.5);

procedure TForm1.FormCreate(Sender: TObject);
var
  I, J: Integer;
  s: TSignal;
begin
  SetLength(FAlarms, Length(CAlarms));
  for I := 0 to High(CAlarms) do
    FAlarms[I] := CAlarms[I];
  for I := 0 to High(CSites) do
    for J := 0 to 23 do
      Trend(I).AddValue(SitePower(I, J));
  for I := 0 to High(CSignals) do
  begin
    s := CSignals[I];
    Signal(I).Minimum := s.Minimum;
    Signal(I).Maximum := s.Maximum;
    Signal(I).Value := s.Value;
    Signal(I).Target := s.Value;
    Signal(I).Bands.Add(s.Minimum, s.Warning, wbkGood).Text := 'Normal';
    Signal(I).Bands.Add(s.Warning, s.Bad, wbkWarning).Text := 'Close to the limit';
    Signal(I).Bands.Add(s.Bad, s.Maximum, wbkBad).Text := 'Raises an alarm';
    FSaved[I] := TTMSFNCWidgetBands.Create(Self);
    FSaved[I].Assign(Signal(I).Bands);
  end;
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  // the theme gives the third value almost the accent of this page
  Origin.Values[2].Fill.Color := MakeGraphicsColor(200, 150, 30);
  ShowSite(1);
  ShowSignal(2);
  ShowAlarms;
  TimerTimer(Self);
end;

destructor TForm1.Destroy;
var
  I: Integer;
begin
  for I := 0 to High(FSaved) do
    FSaved[I].Free;
  inherited;
end;

{ the four pages }

procedure TForm1.ShowPage(AButton: TDemoBar);
begin
  FPage.Select([PageOverviewButton, PageSitesButton, PageAlarmsButton, PageLimitsButton], AButton);
  OverviewScroll.Visible := AButton = PageOverviewButton;
  SitesPage.Visible := AButton = PageSitesButton;
  AlarmsScroll.Visible := AButton = PageAlarmsButton;
  LimitsScroll.Visible := AButton = PageLimitsButton;
  FPage.FitBoards;
end;

procedure TForm1.PageButtonClick(Sender: TObject);
begin
  ShowPage(TDemoBar(Sender));
end;

procedure TForm1.AlarmsButtonClick(Sender: TObject);
begin
  ShowPage(PageAlarmsButton);
end;

procedure TForm1.LimitsButtonClick(Sender: TObject);
begin
  ShowPage(PageLimitsButton);
end;

{ Overview: a slow wave stands for the grid }
procedure TForm1.TimerTimer(Sender: TObject);
begin
  Inc(FSeconds);
  Frequency.Value := 50 + 0.03 * Sin(FSeconds / 9) + 0.01 * Sin(FSeconds * 1.7);
  GridText.Text := Format('GRID %.2f HZ', [Frequency.Value]);
  SetText(ClockLabel, FormatDateTime('hh:nn:ss', Now));
  RedrawBox(FlowBox);
end;

procedure TForm1.DrawNode(AGraphics: TTMSFNCGraphics; const ARect: TRectF; const AText: string; AValue: Double;
  AColor: TTMSFNCGraphicsColor);
const
  CTextSize = {$IFDEF FMX}12{$ELSE}9{$ENDIF};
  CLargeSize = {$IFDEF FMX}17{$ELSE}13{$ENDIF};
var
  r: TRectF;
begin
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := DemoColor(ttSurface);
  AGraphics.Stroke.Color := AColor;
  AGraphics.Stroke.Width := 2;
  AGraphics.DrawRoundRectangle(ARect, 8);
  r := RectF(ARect.Left + 12, ARect.Top + 6, ARect.Right - 8, ARect.Top + (ARect.Bottom - ARect.Top) * 0.45);
  AGraphics.Font.Size := CTextSize;
  AGraphics.Font.Color := DemoColor(ttTextSecondary);
  AGraphics.DrawText(r, AText);
  r.Top := r.Bottom;
  r.Bottom := ARect.Bottom - 6;
  AGraphics.Font.Size := CLargeSize;
  AGraphics.Font.Color := DemoColor(ttText);
  AGraphics.DrawText(r, Format('%.1f MW', [AValue]));
end;

{ the flow: a line per source and use, as thick as its power }
procedure TForm1.FlowBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
const
  CNodeWidth = 0.22;
var
  g: TTMSFNCGraphics;
  w, h, x, y, wave, total: Single;
  I: Integer;
  center: TRectF;

  procedure Flow(AFrom, ATo, AMiddle, APower: Single);
  begin
    g.Stroke.Width := Max(2, APower * wave / 5);
    g.DrawLine(PointF(AFrom, y), PointF(AMiddle, y));
    g.DrawLine(PointF(AMiddle, y), PointF(AMiddle, h / 2));
    g.DrawLine(PointF(AMiddle, h / 2), PointF(ATo, h / 2));
  end;

begin
  w := FlowBox.Width;
  h := FlowBox.Height;
  wave := 1 + 0.02 * Sin(FSeconds / 5);
  total := 0;
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}FlowBox.{$ENDIF}Canvas);
  try
    g.Font.Name := 'Segoe UI';
    g.Fill.Kind := gfkSolid;
    g.Stroke.Kind := gskNone;
    g.Fill.Color := DemoColor(ttSurface);
    g.DrawRectangle(RectF(0, 0, w, h));
    g.Stroke.Kind := gskSolid;
    x := Min(w * 0.11, h * 0.21);
    center := RectF(w / 2 - x, h / 2 - x, w / 2 + x, h / 2 + x);
    g.Stroke.Color := TTMSFNCGraphics.MixColor(DemoColor(ttSurface), DemoColor(ttAccent), 50);
    for I := 0 to High(CSources) do
    begin
      y := h * (2 * I + 1) / 6;
      total := total + CSourcePower[I] * wave;
      Flow(w * (0.04 + CNodeWidth), center.Left, w * 0.33, CSourcePower[I]);
      Flow(w * (0.96 - CNodeWidth), center.Right, w * 0.67, CUsePower[I]);
    end;
    for I := 0 to High(CSources) do
    begin
      y := h * (2 * I + 1) / 6;
      DrawNode(g, RectF(w * 0.04, y - h * 0.1, w * (0.04 + CNodeWidth), y + h * 0.1), CSources[I],
        CSourcePower[I] * wave, DemoColor(ttAccent));
      DrawNode(g, RectF(w * (0.96 - CNodeWidth), y - h * 0.1, w * 0.96, y + h * 0.1), CUses[I],
        CUsePower[I] * wave, DemoColor(ttSuccess));
    end;
    g.Fill.Color := DemoColor(ttSurface);
    g.Stroke.Color := DemoColor(ttAccent);
    g.DrawEllipse(center);
    g.DrawText(center, Format('%.1f MW', [total]), False, gtaCenter, gtaCenter);
  finally
    g.Free;
  end;
end;

{ Sites }

function TForm1.Trend(ASite: Integer): TTMSFNCWidgetSparkline;
begin
  Result := FindComponent(Format('Site%dTrend', [ASite + 1])) as TTMSFNCWidgetSparkline;
end;

procedure TForm1.SitesBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
var
  g: TTMSFNCGraphics;
  I: Integer;
  h: Single;
begin
  h := SitesBox.Height / CSiteRows;
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}SitesBox.{$ENDIF}Canvas);
  try
    DrawTableRow(g, SitesBox.Width, h, 0, ['Site', 'MW'], 'L3R1', False, gcNull);
    for I := 0 to High(CSites) do
      DrawTableRow(g, SitesBox.Width, h, I + 1, [CSites[I].Name, Format('%.1f', [CSites[I].Power])], 'L3R1',
        I = FSite, gcNull);
  finally
    g.Free;
  end;
end;

procedure TForm1.SitesBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
var
  row: Integer;
begin
  row := Trunc(Y * CSiteRows / SitesBox.Height) - 1;
  if (row >= 0) and (row <= High(CSites)) then
    ShowSite(row);
end;

{ every widget of the page gets the numbers of one site }
procedure TForm1.ShowSite(ASite: Integer);
var
  I, attention: Integer;
  site: TSite;
  light: TTMSFNCWidgetStatusLight;
begin
  FSite := ASite;
  site := CSites[ASite];
  SetText(SiteLabel, site.Name);
  Wind.Value := site.Wind;
  WindAngle.Value := Round(site.Angle);
  Output.Value := site.Power;
  Output.Target := site.Plan;
  Oil.Value := site.Oil;
  ShowAvailable(site.Available);
  Power.Values.Assign(Trend(ASite).Values);
  attention := 0;
  for I := 0 to High(site.Units) do
  begin
    light := FindComponent(Format('Unit%dLight', [I + 1])) as TTMSFNCWidgetStatusLight;
    light.Text := Format('%.1f', [site.Units[I]]);
    light.State := wssGood;
    if site.Units[I] = 0 then
      light.State := wssBad
    else if site.Units[I] < CReduced * site.Units[0] then
      light.State := wssWarning;
    if light.State <> wssGood then
      Inc(attention);
  end;
  if attention = 0 then
    SetText(SiteNoteLabel, 'All units run')
  else
    SetText(SiteNoteLabel, Format('%d units need attention', [attention]));
  RedrawBox(SitesBox);
end;

{ one block per day: the lower the share, the more days with trouble }
procedure TForm1.ShowAvailable(AShare: Double);
var
  I, days: Integer;
begin
  Available.Summary := AShare;
  days := Round((100 - AShare) * 2);
  for I := 0 to Available.Items.Count - 1 do
    Available.Items[I].State := wssGood;
  for I := 1 to days do
    Available.Items[I * Available.Items.Count div (days + 1)].State := wssWarning;
  // the worst sites also stood still
  if days > 3 then
    Available.Items[Available.Items.Count div 2 + 1].State := wssBad;
end;

{ a unit that needs attention leads to its alarms }
procedure TForm1.UnitLightClick(Sender: TObject);
begin
  if TTMSFNCWidgetStatusLight(Sender).State <> wssGood then
    ShowPage(PageAlarmsButton);
end;

{ Alarms }

{ the alarms that pass the filter and the search text, and the count of the open ones }
procedure TForm1.ShowAlarms;
var
  I, open, n: Integer;
  show: Boolean;
begin
  open := 0;
  n := 0;
  SetLength(FRows, Length(FAlarms));
  for I := 0 to High(FAlarms) do
  begin
    if FAlarms[I].Seen = '' then
      Inc(open);
    show := FilterLast7DaysButton.Tag = 4;
    if FilterOpenButton.Tag = 4 then
      show := FAlarms[I].Seen = ''
    else if FilterAllTodayButton.Tag = 4 then
      show := FAlarms[I].Today;
    if show and ((FindEdit.Text = '') or
      (Pos(LowerCase(FindEdit.Text), LowerCase(FAlarms[I].Site + ' ' + FAlarms[I].Text)) > 0)) then
    begin
      FRows[n] := I;
      Inc(n);
    end;
  end;
  SetLength(FRows, n);
  // the widget Open, not the count
  Self.Open.Text := Format('%d open', [open]);
  Self.Open.State := wssGood;
  if open > 0 then
    Self.Open.State := wssBad;
  RedrawBox(AlarmsBox);
end;

procedure TForm1.FilterButtonClick(Sender: TObject);
begin
  FPage.Select([FilterOpenButton, FilterAllTodayButton, FilterLast7DaysButton], TDemoBar(Sender));
  ShowAlarms;
end;

procedure TForm1.FindEditChange(Sender: TObject);
begin
  if Assigned(FPage) then
    ShowAlarms;
end;

procedure TForm1.AlarmsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
const
  CColumns = 'P2L2L3L4L2P2';
  CLevelTokens: array[TAlarmLevel] of TTMSFNCThemeToken = (ttError, ttWarning, ttSuccess);
var
  g: TTMSFNCGraphics;
  I: Integer;
  h: Single;
  a: TAlarm;
  seen: string;
begin
  h := AlarmsBox.Height / CAlarmRows;
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}AlarmsBox.{$ENDIF}Canvas);
  try
    DrawTableRow(g, AlarmsBox.Width, h, 0, ['Level', 'Time', 'Site', 'What happened', 'Lasted', 'Seen by'], CColumns,
      False, gcNull);
    for I := 0 to Min(High(FRows), CAlarmRows - 2) do
    begin
      a := FAlarms[FRows[I]];
      seen := a.Seen;
      if seen = '' then
        seen := 'Acknowledge';
      DrawTableRow(g, AlarmsBox.Width, h, I + 1, [CLevelTexts[a.Level], a.Time, a.Site, a.Text, a.Lasted, seen],
        CColumns, False, DemoColor(CLevelTokens[a.Level]));
    end;
  finally
    g.Free;
  end;
end;

{ a click on Acknowledge, in the last column }
procedure TForm1.AlarmsBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
var
  row: Integer;
begin
  row := Trunc(Y * CAlarmRows / AlarmsBox.Height) - 1;
  if (row < 0) or (row > High(FRows)) or (X < AlarmsBox.Width * 13 / 15) then
    Exit;
  if FAlarms[FRows[row]].Seen = '' then
    FAlarms[FRows[row]].Seen := 'You';
  ShowAlarms;
end;

{ Limits }

function TForm1.Signal(AIndex: Integer): TTMSFNCWidgetBulletGraph;
begin
  Result := FindComponent(Format('Signal%dBullet', [AIndex + 1])) as TTMSFNCWidgetBulletGraph;
end;

procedure TForm1.SignalsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
var
  g: TTMSFNCGraphics;
  I: Integer;
  h: Single;
  s: TSignal;
begin
  h := SignalsBox.Height / CSignalRows;
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}SignalsBox.{$ENDIF}Canvas);
  try
    DrawTableRow(g, SignalsBox.Width, h, 0, ['Signal', 'Range'], 'L1R1', False, gcNull);
    for I := 0 to High(CSignals) do
    begin
      s := CSignals[I];
      DrawTableRow(g, SignalsBox.Width, h, I + 1, [s.Name, Format('%g to %g %s', [s.Minimum, s.Maximum, s.UnitText])],
        'L1R1', I = FSignal, gcNull);
    end;
  finally
    g.Free;
  end;
end;

procedure TForm1.SignalsBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
var
  row: Integer;
begin
  row := Trunc(Y * CSignalRows / SignalsBox.Height) - 1;
  if (row >= 0) and (row <= High(CSignals)) then
    ShowSignal(row);
end;

procedure TForm1.ShowSignal(ASignal: Integer);
var
  s: TSignal;
begin
  FSignal := ASignal;
  s := CSignals[ASignal];
  // a gauge keeps its minimum below its maximum: room first, then the range
  Limit.MaximumValue := Max(Limit.MaximumValue, s.Maximum);
  Limit.MinimumValue := s.Minimum;
  Limit.MaximumValue := s.Maximum;
  Limit.Value := s.Value;
  Limit.DialText := s.UnitText;
  LimitsBoard.Tiles.TileOf(Limit).Title := s.Name;
  RedrawBox(SignalsBox);
  if FEdited[ASignal] then
    ShowLimits(CEdited)
  else
    ShowLimits('Nothing changed');
end;

procedure TForm1.ShowLimits(const AText: string);
begin
  Limit.Bands.Assign(Signal(FSignal).Bands);
  SetText(SavedLabel, AText);
  RedrawBox(BandsBox);
end;

procedure TForm1.BandsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
var
  g: TTMSFNCGraphics;
begin
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}BandsBox.{$ENDIF}Canvas);
  try
    DrawBandTable(g, BandsBox.Width, BandsBox.Height, CBandRows, Limit.Bands);
  finally
    g.Free;
  end;
end;

{ the editor changes the bands of the signal; the gauge gets a copy }
procedure TForm1.EditButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  // a dialog in the browser does not wait: the limits are shown when it closes
  BandsEditor.Execute(Signal(FSignal).Bands, CSignals[FSignal].Minimum, CSignals[FSignal].Maximum,
    procedure(AResult: TModalResult)
    begin
      if AResult = mrOk then
        LimitsEdited;
    end);
  {$ELSE}
  if BandsEditor.Execute(Signal(FSignal).Bands, CSignals[FSignal].Minimum, CSignals[FSignal].Maximum) = mrOk then
    LimitsEdited;
  {$ENDIF}
end;

procedure TForm1.LimitsEdited;
begin
  FEdited[FSignal] := True;
  ShowLimits(CEdited);
end;

procedure TForm1.UndoButtonClick(Sender: TObject);
begin
  FEdited[FSignal] := False;
  Signal(FSignal).Bands.Assign(FSaved[FSignal]);
  ShowLimits('Back to the saved limits');
end;

procedure TForm1.SaveButtonClick(Sender: TObject);
begin
  FEdited[FSignal] := False;
  FSaved[FSignal].Assign(Signal(FSignal).Bands);
  ShowLimits('Saved');
  RaiseAlarms;
end;

procedure TForm1.AlarmCheckChange(Sender: TObject);
begin
  if Assigned(FPage) then
    RaiseAlarms;
end;

{ an alarm for every signal that stands in a red band, once }
procedure TForm1.RaiseAlarms;
var
  I, J: Integer;
  band: TTMSFNCWidgetBand;
  alarm: TAlarm;
  known: Boolean;
begin
  if not IsChecked(AlarmCheck) then
    Exit;
  for I := 0 to High(CSignals) do
  begin
    band := FSaved[I].BandAt(CSignals[I].Value);
    if not Assigned(band) or (band.Kind <> wbkBad) then
      Continue;
    alarm.Level := alHigh;
    alarm.Today := True;
    alarm.Time := FormatDateTime('hh:nn', Now);
    alarm.Site := 'Limits';
    alarm.Text := CSignals[I].Name + ' in a red band';
    alarm.Lasted := 'Now';
    alarm.Seen := '';
    known := False;
    for J := 0 to High(FAlarms) do
      known := known or (FAlarms[J].Text = alarm.Text);
    if known then
      Continue;
    SetLength(FAlarms, Length(FAlarms) + 1);
    for J := High(FAlarms) downto 1 do
      FAlarms[J] := FAlarms[J - 1];
    FAlarms[0] := alarm;
  end;
  ShowAlarms;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
