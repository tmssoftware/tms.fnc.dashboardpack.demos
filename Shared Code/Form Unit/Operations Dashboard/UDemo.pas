unit UDemo;

{ TMS FNC Dashboard Pack - Operations Dashboard

  A live operations dashboard of a production plant with every widget of the pack as a tile of one
  TTMSFNCDashboardBoard. The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB):
  * the board lays the widgets out on its 12 columns, in a narrower window in order on 6 or 2; Edit layout lets the
    user drag a tile, resize it at its corner and hide it, Add widget shows a hidden tile again and Reset layout
    returns to the designed layout. Done
    saves the layout as JSON (next to the executable, on WEB in the browser's local storage) and the next start
    loads it;
  * the widgets show the sample data through the TTMSFNCDataBinder (Binder): a value widget shows a field of the
    current reading, the status strip, the trend and the sparkline have an item per reading, the rings, the donut
    and the LED scope an item per production line;
  * the TTMSFNCThemeManager themes the FNC controls in Fluent Light or Fluent Dark; the header and the hint bar
    are the framework's own controls, colored from the theme whenever it changes.

  This unit fills the in-memory datasets (TFDMemTable on FMX and VCL, TWebClientDataSet on WEB), adds a reading
  at every tick of the timer and reacts to the buttons. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Data.DB, Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  Winapi.UxTheme, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Menus, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDataBinding, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetKPICard, VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetLEDBar,
  VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetLinearGauge, VCL.TMSFNCWidgetStatusStrip, VCL.TMSFNCWidgetTrendIndicator,
  VCL.TMSFNCWidgetStatusLight, VCL.TMSFNCWidgetProgress, VCL.TMSFNCWidgetMultiProgress,
  VCL.TMSFNCWidgetDistributionIndicator, VCL.TMSFNCWidgetSetPoint, VCL.TMSFNCWidgetSparkline, VCL.TMSFNCWidgetLEDScope,
  VCL.TMSFNCWidgetArrow, VCL.TMSFNCWidgetLCDLabel, VCL.TMSFNCWidgetMatrixLabel, VCL.TMSFNCWidgetMarqueeProgress,
  VCL.TMSFNCWidgetMarqueeContinuousProgress;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, Data.DB, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.Menus,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client, FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics,
  FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCDataBinding,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetKPICard, FMX.TMSFNCWidgetGauge,
  FMX.TMSFNCWidgetLEDBar, FMX.TMSFNCWidgetBulletGraph, FMX.TMSFNCWidgetLinearGauge, FMX.TMSFNCWidgetStatusStrip,
  FMX.TMSFNCWidgetTrendIndicator, FMX.TMSFNCWidgetStatusLight, FMX.TMSFNCWidgetProgress, FMX.TMSFNCWidgetMultiProgress,
  FMX.TMSFNCWidgetDistributionIndicator, FMX.TMSFNCWidgetSetPoint, FMX.TMSFNCWidgetSparkline, FMX.TMSFNCWidgetLEDScope,
  FMX.TMSFNCWidgetArrow, FMX.TMSFNCWidgetLCDLabel, FMX.TMSFNCWidgetMatrixLabel, FMX.TMSFNCWidgetMarqueeProgress,
  FMX.TMSFNCWidgetMarqueeContinuousProgress;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, DB, WEBLib.DB, WEBLib.CDS, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.Menus, WEBLib.Storage, WEBLib.TMSFNCTypes,
  WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDataBinding, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetKPICard, WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetLEDBar,
  WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetLinearGauge, WEBLib.TMSFNCWidgetStatusStrip,
  WEBLib.TMSFNCWidgetTrendIndicator, WEBLib.TMSFNCWidgetStatusLight, WEBLib.TMSFNCWidgetProgress,
  WEBLib.TMSFNCWidgetMultiProgress, WEBLib.TMSFNCWidgetDistributionIndicator, WEBLib.TMSFNCWidgetSetPoint,
  WEBLib.TMSFNCWidgetSparkline, WEBLib.TMSFNCWidgetLEDScope, WEBLib.TMSFNCWidgetArrow, WEBLib.TMSFNCWidgetLCDLabel,
  WEBLib.TMSFNCWidgetMatrixLabel, WEBLib.TMSFNCWidgetMarqueeProgress, WEBLib.TMSFNCWidgetMarqueeContinuousProgress;
  {$ENDIF}

type
  {$IFDEF WEBLIB}
  TDemoDataSet = TWebClientDataSet;
  {$ELSE}
  TDemoDataSet = TFDMemTable;
  {$ENDIF}

  { the header bars and the groups of buttons on them: a rectangle or a layout on FMX, a panel on VCL and WEB }
  {$IFDEF FMX}
  TDemoBar = TRectangle;
  TDemoPanel = TLayout;
  {$ELSE}
  TDemoBar = TPanel;
  TDemoPanel = TPanel;
  {$ENDIF}

  { a value of the sample data that moves at random between Low and High, by at most Step per reading }
  TDemoMetric = record
    Name: string;
    Step: Double;
    Low: Double;
    High: Double;
    Whole: Boolean;
  end;

  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Binder: TTMSFNCDataBinder;
    ReadingsSource: TDataSource;
    LinesSource: TDataSource;
    LiveTimer: TTimer;
    HiddenTilesMenu: TPopupMenu;
    {$IFDEF FMX}
    Header: TRectangle;
    HeaderLine: TRectangle;
    HintBar: TRectangle;
    BoardScroll: TVertScrollBox;
    LightText: TLabel;
    DarkText: TLabel;
    {$ELSE}
    Header: TPanel;
    HeaderLine: TPanel;
    HintBar: TPanel;
    BoardScroll: TScrollBox;
    {$ENDIF}
    TitleLabel: TLabel;
    UpdatedLabel: TLabel;
    HeaderTools: TDemoPanel;
    EditButton: TButton;
    LightButton: TDemoBar;
    DarkButton: TDemoBar;
    HintTitle: TLabel;
    HintText: TLabel;
    HintTools: TDemoPanel;
    ResetButton: TButton;
    AddWidgetButton: TButton;
    Board: TTMSFNCDashboardBoard;
    RevenueCard: TTMSFNCWidgetKPICard;
    OrdersCard: TTMSFNCWidgetKPICard;
    ChurnCard: TTMSFNCWidgetKPICard;
    UptimeCard: TTMSFNCWidgetKPICard;
    LineSpeedGauge: TTMSFNCWidgetGauge;
    PressLoadBar: TTMSFNCWidgetLEDBar;
    RevenueBullet: TTMSFNCWidgetBulletGraph;
    OvenGauge: TTMSFNCWidgetLinearGauge;
    UptimeStrip: TTMSFNCWidgetStatusStrip;
    OrdersTrend: TTMSFNCWidgetTrendIndicator;
    ServicesLight: TTMSFNCWidgetStatusLight;
    ShiftProgress: TTMSFNCWidgetProgress;
    LinesProgress: TTMSFNCWidgetMultiProgress;
    OutputDistribution: TTMSFNCWidgetDistributionIndicator;
    CoolantSetPoint: TTMSFNCWidgetSetPoint;
    EnergySparkline: TTMSFNCWidgetSparkline;
    VibrationScope: TTMSFNCWidgetLEDScope;
    DemandArrow: TTMSFNCWidgetArrow;
    UnitsLCD: TTMSFNCWidgetLCDLabel;
    MessagesMatrix: TTMSFNCWidgetMatrixLabel;
    ErpMarquee: TTMSFNCWidgetMarqueeProgress;
    FeedMarquee: TTMSFNCWidgetMarqueeContinuousProgress;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure LiveTimerTimer(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure AddWidgetButtonClick(Sender: TObject);
    procedure BoardLayoutChanged(Sender: TObject);
  private
    FReadings: TDemoDataSet;
    FLines: TDemoDataSet;
    FDesignedLayout: string;
    FHeaderRow: Single;
    FHintRow: Single;
    function NewDataSet(ASource: TDataSource): TDemoDataSet;
    procedure OpenDataSet(ADataSet: TDemoDataSet);
    procedure CreateData;
    procedure AddReading(ATime: TDateTime);
    procedure MoveLines;
    procedure ShowUpdated;
    procedure FitBoard;
    procedure FitBars;
    procedure ShowEditHint;
    procedure LoadLayout;
    procedure SaveLayout;
    procedure HiddenTileClick(Sender: TObject);
    procedure ThemeChanged(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BoardResize(Sender: TObject);
    function ScaledSize(ASize: Single): Single;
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
  CEditLayout = 'Edit layout';
  CDone = 'Done';
  CUpdated = 'Updated %s '#183' live';
  { the edit hint: at a breakpoint the board lays the tiles out in order and says itself that they cannot be moved
    or resized there }
  CHintEdit = 'Drag a tile to move it, drag its corner to resize, or hide it with its close button.';
  CHintBreakpoint = 'Hide a tile with its close button.';
  {$IFNDEF WEBLIB}
  { the least width of the window, in pixels at 100 %: the header and the hint bar stack their buttons below }
  CMinWidth = 380;
  {$ENDIF}
  CMeasureLimit = 100000;          // width or height that does not limit a text measure
  { the file (WEB: the local storage key) that keeps the layout between runs }
  CLayoutName = 'OperationsLayout.json';
  { the readings the strip, the trend and the sparkline show }
  CReadingCount = 24;
  { the plant works in three shifts a day and makes this many units in a shift }
  CShiftsPerDay = 3;
  CUnitsPerShift = 9600;
  { the message sign changes every so many seconds }
  CMessageSeconds = 20;
  CMessages: array[0..4] of string = ('ALL LINES RUNNING', 'SHIFT B ON SITE', 'NEXT SERVICE AT 16:00',
    'OVEN 2 AT TEMPERATURE', 'LINE C CHANGEOVER');
  CLineNames: array[0..3] of string = ('Line A', 'Line B', 'Line C', 'Line D');

  { a field per metric in the readings (a row per reading, the newest is the current record) }
  CReadingMetrics: array[0..10] of TDemoMetric = (
    (Name: 'Revenue'; Step: 1500; Low: 34000; High: 66000; Whole: False),
    (Name: 'Orders'; Step: 40; Low: 900; High: 1600; Whole: True),
    (Name: 'Churn'; Step: 0.2; Low: 1.2; High: 3.8; Whole: False),
    (Name: 'Uptime'; Step: 0.2; Low: 99; High: 100; Whole: False),
    (Name: 'LineSpeed'; Step: 10; Low: 40; High: 150; Whole: False),
    (Name: 'PressLevel'; Step: 1; Low: 1; High: 10; Whole: True),
    (Name: 'OvenTemp'; Step: 6; Low: 175; High: 245; Whole: False),
    (Name: 'ServiceLoad'; Step: 9; Low: 8; High: 98; Whole: False),
    (Name: 'Energy'; Step: 25; Low: 300; High: 560; Whole: False),
    (Name: 'Coolant'; Step: 0.6; Low: 15; High: 27; Whole: False),
    (Name: 'Demand'; Step: 30; Low: -90; High: 90; Whole: False));

  { a field per metric in the production lines (a row per line) }
  CLineMetrics: array[0..2] of TDemoMetric = (
    (Name: 'Load'; Step: 5; Low: 55; High: 100; Whole: True),
    (Name: 'Output'; Step: 20; Low: 180; High: 420; Whole: True),
    (Name: 'Vibration'; Step: 1.5; Low: 1; High: 10; Whole: True));

{ the next value of a metric: a step away from its value in the current record, or anywhere in its range when the
  record has none yet }
function NextValue(const AMetric: TDemoMetric; ADataSet: TDataSet): Double;
var
  f: TField;
begin
  f := ADataSet.FieldByName(AMetric.Name);
  if f.IsNull then
    Result := AMetric.Low + Random * (AMetric.High - AMetric.Low)
  else
    Result := EnsureRange(f.AsFloat + (2 * Random - 1) * AMetric.Step, AMetric.Low, AMetric.High);
  if AMetric.Whole then
    Result := Round(Result);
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

{ a button of the Light / Dark switch: the accent color when its theme is in effect }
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

{$IFDEF VCL}
{ Windows draws a push button in dark colors with the dark Explorer theme }
procedure PaintButtons(const AButtons: array of TButton; ADark: Boolean);
var
  I: Integer;
begin
  for I := 0 to High(AButtons) do
    if ADark then
      SetWindowTheme(AButtons[I].Handle, 'DarkMode_Explorer', nil)
    else
      SetWindowTheme(AButtons[I].Handle, nil, nil);
end;
{$ENDIF}

procedure SetButtonText(AButton: TButton; const AText: string);
begin
  {$IFDEF FMX}
  AButton.Text := AText;
  {$ELSE}
  AButton.Caption := AText;
  {$ENDIF}
end;

procedure SetText(ALabel: TLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

{$IFDEF FMX}
{$IFNDEF MSWINDOWS}
{ the theme recolors the platform style of Windows only: on other systems a push button gets a face in the colors of
  the theme in place of the background of the platform style }
procedure PaintButtons(const AButtons: array of TButton; ATheme: TTMSFNCResolvedTheme);
var
  I: Integer;
  bg: TFmxObject;
  face: TRectangle;
begin
  for I := 0 to High(AButtons) do
  begin
    AButtons[I].ApplyStyleLookup;
    if not AButtons[I].FindStyleResource<TRectangle>('demoface', face) then
    begin
      bg := AButtons[I].FindStyleResource('background');
      if not (bg is TControl) or not Assigned(bg.Parent) then
        Continue;
      face := TRectangle.Create(nil);
      face.StyleName := 'demoface';
      face.Align := TAlignLayout.Contents;
      face.HitTest := False;
      face.XRadius := 4;
      face.YRadius := 4;
      bg.Parent.InsertObject(bg.Index, face);
      TControl(bg).Visible := False;
    end;
    face.Fill.Color := ATheme[ttSurface];
    face.Stroke.Color := ATheme[ttBorder];
    AButtons[I].StyledSettings := AButtons[I].StyledSettings - [TStyledSetting.FontColor];
    AButtons[I].TextSettings.FontColor := ATheme[ttText];
  end;
end;
{$ENDIF}
{$ENDIF}

{$IFDEF WEBLIB}
{ the browser draws a push button of its own, in a dark theme gray with the black text of the form file: the buttons
  take the colors of the unselected Light / Dark switch; index.html makes them flat and fades a disabled one }
procedure PaintButtons(const AButtons: array of TButton; ATheme: TTMSFNCResolvedTheme);
var
  I: Integer;
begin
  for I := 0 to High(AButtons) do
  begin
    AButtons[I].Color := ATheme[ttHover];
    AButtons[I].Font.Color := ATheme[ttText];
  end;
end;
{$ENDIF}

{ the width the buttons of a bar need: in a row of their own the panel stretches over the whole bar }
function ToolsWidth(ATools: TDemoPanel): Single;
var
  I: Integer;
  c: TControl;
begin
  Result := 0;
  for I := 0 to ATools.{$IFDEF FMX}ControlsCount{$ELSE}ControlCount{$ENDIF} - 1 do
  begin
    c := ATools.Controls[I];
    Result := Result + c.Width;
    {$IFNDEF FMX}
    if c.AlignWithMargins then
    {$ENDIF}
      Result := Result + c.Margins.Left + c.Margins.Right;
  end;
end;

{ the size of the text of a label in its font: on one line, or wrapped at words within AWidth }
function TextSize(ALabel: TLabel; AWidth: Single; AWrap: Boolean): TSizeF;
var
  g: TTMSFNCGraphics;
begin
  g := TTMSFNCGraphics.CreateBitmapCanvas;
  try
    {$IFDEF FMX}
    g.Font.Assign(ALabel.TextSettings.Font);
    Result := g.CalculateTextSize(ALabel.Text, RectF(0, 0, AWidth, CMeasureLimit), AWrap);
    {$ELSE}
    g.Font.Assign(ALabel.Font);
    Result := g.CalculateTextSize(ALabel.Caption, RectF(0, 0, AWidth, CMeasureLimit), AWrap);
    {$ENDIF}
  finally
    g.Free;
  end;
end;

{ a bar keeps its buttons at the right of its texts while they fit next to the title, else the buttons take a row of
  their own under the texts. The second text of the header shows while it fits; the hint of the hint bar (AWrap) is
  never hidden: it needs its whole line beside the buttons, else the buttons go under it and the hint wraps at words,
  the bar growing with its lines. ARow is the height of a row of the bar: the height of its design, not that of its
  buttons, which stretch with the bar }
procedure FitBar(ABar: TDemoBar; ATools: TDemoPanel; ATitle, ADetail: TLabel; AWrap: Boolean; ARow: Single);
var
  row, title, beside, tools, line, text: Single;
  stacked: Boolean;
begin
  row := ARow;
  title := ATitle.Margins.Left + ATitle.Width;
  tools := ToolsWidth(ATools);
  stacked := title + tools > ABar.Width;
  if AWrap then
    stacked := stacked or (title + ADetail.Margins.Left + TextSize(ADetail, CMeasureLimit, False).cx + tools > ABar.Width);
  beside := 0;
  if not stacked then
    beside := tools;
  text := row;
  if AWrap then
  begin
    line := TextSize(ADetail, CMeasureLimit, False).cy;
    text := Max(row, row - line + TextSize(ADetail, Max(1, ABar.Width - title - ADetail.Margins.Left - beside), True).cy);
  end
  else
    ADetail.Visible := title + ADetail.Margins.Left + ADetail.Width + beside <= ABar.Width;
  {$IFDEF FMX}
  if stacked then
    ATools.Align := TAlignLayout.Bottom
  else
    ATools.Align := TAlignLayout.Right;
  {$ELSE}
  if stacked then
    ATools.Align := alBottom
  else
    ATools.Align := alRight;
  {$ENDIF}
  if stacked then
  begin
    ATools.Height := Round(row);
    ABar.Height := Round(text + row);
  end
  else
  begin
    ATools.Width := Round(tools);
    ABar.Height := Round(text);
  end;
end;

{ the name of a tile in the Add widget menu: its title, or the title of a KPI card, which is its own header }
function TileCaption(ATile: TTMSFNCDashboardBoardTile): string;
begin
  Result := ATile.Title;
  if (Result = '') and (ATile.Control is TTMSFNCWidgetKPICard) then
    Result := TTMSFNCWidgetKPICard(ATile.Control).Title;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  CreateData;
  FDesignedLayout := Board.SaveLayoutToJSON;
  LoadLayout;
  BoardLayoutChanged(Board);
  ShowUpdated;
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
  // a row of the bars keeps the height of its design; VCL keeps it at 96 DPI, ScaledSize scales it to the DPI of the
  // monitor the window is on (Delphi 10.4 and later)
  FHeaderRow := Header.Height;
  FHintRow := HintBar.Height;
  {$IFDEF VCL}{$IF CompilerVersion >= 34}
  FHeaderRow := FHeaderRow / ScaleFactor;
  FHintRow := FHintRow / ScaleFactor;
  Constraints.MinWidth := ScaleValue(CMinWidth);
  {$ELSE}
  Constraints.MinWidth := CMinWidth;
  {$IFEND}{$ENDIF}
  {$IFDEF FMX}{$IF CompilerVersion >= 35}
  Constraints.MinWidth := CMinWidth;
  {$IFEND}{$ENDIF}
  Board.OnResize := {$IFDEF WEBLIB}@{$ENDIF}BoardResize;
  BoardResize(Board);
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

{ data }

function TForm1.NewDataSet(ASource: TDataSource): TDemoDataSet;
begin
  Result := TDemoDataSet.Create(Self);
  ASource.DataSet := Result;
end;

procedure TForm1.OpenDataSet(ADataSet: TDemoDataSet);
begin
  { an empty in-memory dataset with the field definitions (WEB: opening it creates it) }
  {$IFDEF WEBLIB}
  ADataSet.Active := True;
  {$ELSE}
  ADataSet.CreateDataSet;
  ADataSet.LogChanges := False;
  {$ENDIF}
end;

procedure TForm1.CreateData;
var
  I: Integer;
begin
  FReadings := NewDataSet(ReadingsSource);
  FReadings.FieldDefs.Add('Time', ftString, 8);
  for I := 0 to High(CReadingMetrics) do
    FReadings.FieldDefs.Add(CReadingMetrics[I].Name, ftFloat);
  FReadings.FieldDefs.Add('ShiftDone', ftFloat);
  FReadings.FieldDefs.Add('Units', ftInteger);
  FReadings.FieldDefs.Add('Message', ftString, 40);
  OpenDataSet(FReadings);

  FLines := NewDataSet(LinesSource);
  FLines.FieldDefs.Add('Name', ftString, 20);
  for I := 0 to High(CLineMetrics) do
    FLines.FieldDefs.Add(CLineMetrics[I].Name, ftFloat);
  OpenDataSet(FLines);
  for I := 0 to High(CLineNames) do
  begin
    FLines.Append;
    FLines.FieldByName('Name').AsString := CLineNames[I];
    FLines.Post;
  end;
  MoveLines;

  { the history: the readings of the last ticks before the start }
  for I := CReadingCount - 1 downto 0 do
    AddReading(Now - I * (LiveTimer.Interval / MSecsPerDay));
end;

{ a new reading becomes the current record; the oldest goes when there are more than the lists show }
procedure TForm1.AddReading(ATime: TDateTime);
var
  values: array of Double;
  shift: Double;
  I: Integer;
begin
  SetLength(values, Length(CReadingMetrics));
  shift := Frac(ATime * CShiftsPerDay);
  FReadings.DisableControls;
  try
    FReadings.Last;
    for I := 0 to High(CReadingMetrics) do
      values[I] := NextValue(CReadingMetrics[I], FReadings);
    FReadings.Append;
    for I := 0 to High(CReadingMetrics) do
      FReadings.FieldByName(CReadingMetrics[I].Name).AsFloat := values[I];
    FReadings.FieldByName('Time').AsString := FormatDateTime('hh:nn:ss', ATime);
    FReadings.FieldByName('ShiftDone').AsFloat := shift * 100;
    FReadings.FieldByName('Units').AsInteger := Round(shift * CUnitsPerShift);
    FReadings.FieldByName('Message').AsString :=
      CMessages[Trunc(Frac(ATime) * SecsPerDay / CMessageSeconds) mod Length(CMessages)];
    FReadings.Post;
    if FReadings.RecordCount > CReadingCount then
    begin
      FReadings.First;
      FReadings.Delete;
    end;
    FReadings.Last;
  finally
    FReadings.EnableControls;
  end;
end;

procedure TForm1.MoveLines;
var
  I: Integer;
begin
  FLines.DisableControls;
  try
    FLines.First;
    while not FLines.Eof do
    begin
      FLines.Edit;
      for I := 0 to High(CLineMetrics) do
        FLines.FieldByName(CLineMetrics[I].Name).AsFloat := NextValue(CLineMetrics[I], FLines);
      FLines.Post;
      FLines.Next;
    end;
  finally
    FLines.EnableControls;
  end;
end;

procedure TForm1.LiveTimerTimer(Sender: TObject);
begin
  AddReading(Now);
  MoveLines;
  ShowUpdated;
end;

procedure TForm1.ShowUpdated;
begin
  SetText(UpdatedLabel, Format(CUpdated, [FormatDateTime('hh:nn', Now)]));
end;

{ the board }

{ the board is as high as its tiles, with the margin above the first row below the last: the scroll box scrolls it }
procedure TForm1.FitBoard;
var
  I: Integer;
  r: TRectF;
  top, bottom: Single;
begin
  top := Board.Height;
  bottom := 0;
  for I := 0 to Board.Tiles.Count - 1 do
    if Board.Tiles[I].Visible then
    begin
      r := Board.TileRect(Board.Tiles[I]);
      top := Min(top, r.Top);
      bottom := Max(bottom, r.Bottom);
    end;
  if bottom > 0 then
    Board.Height := Round(bottom + top);
end;

procedure TForm1.BoardLayoutChanged(Sender: TObject);
begin
  FitBoard;
  AddWidgetButton.Enabled := Board.HiddenTileCount > 0;
end;

{ a new width can start or end a breakpoint: the board lays the tiles out for it before it is fitted }
procedure TForm1.BoardResize(Sender: TObject);
begin
  Board.ArrangeTiles;
  FitBoard;
  ShowEditHint;
end;

procedure TForm1.ShowEditHint;
begin
  if Board.ActiveBreakpoint = nil then
    SetText(HintText, CHintEdit)
  else
    SetText(HintText, CHintBreakpoint);
  // the other hint can take another number of lines
  FitBars;
end;

procedure TForm1.EditButtonClick(Sender: TObject);
begin
  Board.EditMode := not Board.EditMode;
  HintBar.Visible := Board.EditMode;
  FitBars;
  if Board.EditMode then
    SetButtonText(EditButton, CDone)
  else
  begin
    SetButtonText(EditButton, CEditLayout);
    SaveLayout;
  end;
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  Board.LoadLayoutFromJSON(FDesignedLayout);
end;

{ a menu item per hidden tile, under the button }
procedure TForm1.AddWidgetButtonClick(Sender: TObject);
var
  item: TMenuItem;
  I: Integer;
  {$IFDEF FMX}
  p: TPointF;
  {$ELSE}
  p: TPoint;
  {$ENDIF}
begin
  {$IFDEF FMX}
  HiddenTilesMenu.DeleteChildren;
  {$ELSE}
  HiddenTilesMenu.Items.Clear;
  {$ENDIF}
  for I := 0 to Board.HiddenTileCount - 1 do
  begin
    item := TMenuItem.Create(HiddenTilesMenu);
    item.Tag := Board.HiddenTiles[I].Index;
    item.OnClick := {$IFDEF WEBLIB}@{$ENDIF}HiddenTileClick;
    {$IFDEF FMX}
    item.Text := TileCaption(Board.HiddenTiles[I]);
    item.Parent := HiddenTilesMenu;
    {$ELSE}
    item.Caption := TileCaption(Board.HiddenTiles[I]);
    HiddenTilesMenu.Items.Add(item);
    {$ENDIF}
  end;
  {$IFDEF FMX}
  p := AddWidgetButton.LocalToScreen(PointF(0, AddWidgetButton.Height));
  {$ELSE}
  p := AddWidgetButton.ClientToScreen(Point(0, AddWidgetButton.Height));
  {$ENDIF}
  HiddenTilesMenu.Popup(p.X, p.Y);
end;

procedure TForm1.HiddenTileClick(Sender: TObject);
begin
  Board.ShowTile(Board.Tiles[(Sender as TComponent).Tag]);
end;

procedure TForm1.LoadLayout;
{$IFDEF WEBLIB}
var
  s: string;
{$ENDIF}
begin
  {$IFDEF WEBLIB}
  s := TWebLocalStorage.GetValue(CLayoutName);
  if s <> '' then
    Board.LoadLayoutFromJSON(s);
  {$ELSE}
  if FileExists(TTMSFNCUtils.GetAppPath + CLayoutName) then
    Board.LoadLayoutFromFile(TTMSFNCUtils.GetAppPath + CLayoutName);
  {$ENDIF}
end;

procedure TForm1.SaveLayout;
begin
  {$IFDEF WEBLIB}
  TWebLocalStorage.SetValue(CLayoutName, Board.SaveLayoutToJSON);
  {$ELSE}
  Board.SaveLayoutToFile(TTMSFNCUtils.GetAppPath + CLayoutName);
  {$ENDIF}
end;

{ theme }

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  if Sender = DarkButton then
    ThemeManager.Theme := CDarkTheme
  else
    ThemeManager.Theme := CLightTheme;
end;

{ the header and the hint bar take the colors of the application theme, whoever set it }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintBars([Header], t[ttSurface]);
  PaintBars([HeaderLine], t[ttDivider]);
  PaintBars([HintBar], t[ttSelection]);
  PaintTexts([TitleLabel, HintTitle], t[ttText]);
  PaintTexts([UpdatedLabel, HintText], t[ttTextSecondary]);
  PaintSwitch(LightButton, t.Mode = tmLight, t);
  PaintSwitch(DarkButton, t.Mode = tmDark, t);
  {$IFNDEF FMX}
  PaintBars([HeaderTools], t[ttSurface]);
  PaintBars([HintTools], t[ttSelection]);
  BoardScroll.Color := t[ttWindowBackground];
  {$ENDIF}
  {$IFDEF VCL}
  PaintButtons([EditButton, ResetButton, AddWidgetButton], t.Mode = tmDark);
  {$ENDIF}
  {$IFDEF WEBLIB}
  PaintButtons([EditButton, ResetButton, AddWidgetButton], t);
  {$ENDIF}
  {$IFDEF FMX}
  {$IFNDEF MSWINDOWS}
  PaintButtons([EditButton, ResetButton, AddWidgetButton], t);
  {$ENDIF}
  {$ENDIF}
end;

{ the window }

procedure TForm1.FormResize(Sender: TObject);
begin
  FitBars;
end;

procedure TForm1.FitBars;
begin
  FitBar(Header, HeaderTools, TitleLabel, UpdatedLabel, False, ScaledSize(FHeaderRow));
  FitBar(HintBar, HintTools, HintTitle, HintText, True, ScaledSize(FHintRow));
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

{$IFNDEF WEBLIB}
{ the board scrolls: on a small screen the window fits the work area }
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
  BoardScroll.VertScrollBar.Position := BoardScroll.VertScrollBar.Position - WheelDelta;
  Handled := True;
end;
{$ENDIF}

end.
