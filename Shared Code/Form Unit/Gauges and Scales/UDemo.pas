unit UDemo;

{ TMS FNC Dashboard Pack - Gauges and Scales

  An engine test bench: the gauges, set points, linear gauges and bullet graphs of the pack show a simulated run.
  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB):
  * a TTMSFNCDashboardBoard lays the nine instruments out as tiles; the header of a tile names its widget (the
    Hint of the widget);
  * every instrument has its good / warning / bad Bands and its Formatting (decimals and unit), set in the Object
    Inspector; the gauges, linear gauges and bullet graphs animate a new value, a set point shows it at once (it
    has no value animation);
  * the TTMSFNCThemeManager themes the FNC controls in Fluent Light or Fluent Dark; the header and the test
    program are the framework's own controls, colored from the theme whenever it changes;
  * in a narrower window the board shows two or one instrument to a row and the header buttons go under the title;
    on WEB, where the window has no least width, the test program goes above the board.

  This unit runs the simulation: at every tick of the timer the readings move toward what the throttle, the brake
  load and the coolant set point ask for. The display options switch the bands, the value animation and the
  units: the instruments keep their metric design, imperial units convert it. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.CommCtrl, System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls,
  Vcl.Forms, Vcl.Graphics, Winapi.UxTheme, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard, VCL.TMSFNCWidgetGraphicsTypes,
  VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetProgress, VCL.TMSFNCWidgetSetPoint, VCL.TMSFNCWidgetBulletGraph,
  VCL.TMSFNCWidgetLinearGauge;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetProgress, FMX.TMSFNCWidgetSetPoint, FMX.TMSFNCWidgetBulletGraph,
  FMX.TMSFNCWidgetLinearGauge;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls,
  WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetProgress,
  WEBLib.TMSFNCWidgetSetPoint, WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetLinearGauge;
  {$ENDIF}

type
  { the bars of the page: a rectangle on FMX, a panel on VCL and WEB; a group of controls: a layout on FMX }
  {$IFDEF FMX}
  TDemoBar = TRectangle;
  TDemoPanel = TLayout;
  TDemoText = TPresentedTextControl;
  {$ELSE}
  TDemoBar = TPanel;
  TDemoPanel = TPanel;
  TDemoText = TLabel;
  {$ENDIF}

  {$IFDEF VCL}
  { a slider with its channel in the colors of the theme: Windows draws the channel light, also in a dark window }
  TTrackBar = class(Vcl.ComCtrls.TTrackBar)
  private
    FTrackColor: TColor;
    FFillColor: TColor;
    procedure CNNotify(var AMessage: TWMNotifyTRB); message CN_NOTIFY;
  public
    constructor Create(AOwner: TComponent); override;
    procedure PaintChannel(ATrackColor, AFillColor: TColor);
  end;
  {$ENDIF}

  { what the bench measures; each reading has an instrument on the board }
  TReading = (rdRoadSpeed, rdEngineSpeed, rdCoolant, rdCruise, rdTyre, rdIntake, rdPower, rdTorque, rdBrake);

  { the scale of an instrument in one unit system; Target is the set point or the target of the bullet graph }
  TScale = record
    UnitText: string;
    Low: Double;
    High: Double;
    Target: Double;
  end;

  { an instrument in imperial units: a metric value times Factor plus Offset, on its own scale }
  TImperialScale = record
    UnitText: string;
    Factor: Double;
    Offset: Double;
    Low: Double;
    High: Double;
  end;

  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    BenchTimer: TTimer;
    Header: TDemoBar;
    HeaderLine: TDemoBar;
    TitleLabel: TLabel;
    RunLabel: TLabel;
    HeaderTools: TDemoPanel;
    LightButton: TDemoBar;
    DarkButton: TDemoBar;
    StopButton: TButton;
    SidePanel: TDemoBar;
    SideLine: TDemoBar;
    ProgramLabel: TLabel;
    ThrottleLabel: TLabel;
    ThrottleBar: TTrackBar;
    BrakeLabel: TLabel;
    BrakeBar: TTrackBar;
    CoolantLabel: TLabel;
    CoolantBar: TTrackBar;
    ProgramLine: TDemoBar;
    DisplayLabel: TLabel;
    BandsCheck: TCheckBox;
    AnimateCheck: TCheckBox;
    MetricRadio: TRadioButton;
    ImperialRadio: TRadioButton;
    {$IFNDEF FMX}
    BandsRow: TPanel;
    BandsLabel: TLabel;
    AnimateRow: TPanel;
    AnimateLabel: TLabel;
    UnitsPanel: TPanel;
    MetricLabel: TLabel;
    ImperialLabel: TLabel;
    {$ENDIF}
    DisplayLine: TDemoBar;
    InfoLabel: TLabel;
    NewRunButton: TButton;
    {$IFDEF FMX}
    LightText: TLabel;
    DarkText: TLabel;
    BoardScroll: TVertScrollBox;
    {$ELSE}
    BoardScroll: TScrollBox;
    {$ENDIF}
    Board: TTMSFNCDashboardBoard;
    RoadSpeedGauge: TTMSFNCWidgetGauge;
    EngineSpeedGauge: TTMSFNCWidgetGauge;
    CoolantGauge: TTMSFNCWidgetGauge;
    CruiseSetPoint: TTMSFNCWidgetSetPoint;
    TyreSetPoint: TTMSFNCWidgetSetPoint;
    IntakeGauge: TTMSFNCWidgetLinearGauge;
    PowerBullet: TTMSFNCWidgetBulletGraph;
    TorqueBullet: TTMSFNCWidgetBulletGraph;
    BrakeGauge: TTMSFNCWidgetLinearGauge;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BenchTimerTimer(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure StopButtonClick(Sender: TObject);
    procedure NewRunButtonClick(Sender: TObject);
    procedure ProgramChanged(Sender: TObject);
    procedure DisplayChanged(Sender: TObject);
    procedure BoardAfterDrawTile(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
      AItem: TTMSFNCDashboardBoardTile);
    {$IFNDEF FMX}
    procedure OptionLabelClick(Sender: TObject);
    {$ENDIF}
  private
    FInstruments: array[TReading] of TControl;
    FMetric: array[TReading] of TScale;
    FMetricBands: array[TReading] of TTMSFNCWidgetBands;
    FValues: array[TReading] of Double;
    FRun: Integer;
    FSeconds: Double;
    FRunning: Boolean;
    FImperial: Boolean;
    FNoteColor: TTMSFNCGraphicsColor;
    FHeaderRow: Single;
    {$IFDEF WEBLIB}
    FProgramWidth: Integer;
    FProgramHeight: Integer;
    {$ENDIF}
    procedure KeepMetricDesign;
    procedure StartRun;
    procedure Simulate;
    procedure ShowReadings;
    procedure ShowScales;
    procedure ShowProgram;
    procedure ShowRun;
    function Shown(AReading: TReading; AValue: Double): Double;
    procedure ThemeChanged(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BoardResize(Sender: TObject);
    procedure FitBoard;
    function ScaledSize(ASize: Single): Single;
    {$IFDEF WEBLIB}
    procedure ArrangeProgram;
    {$ENDIF}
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
  CRunText = 'Run %d '#183' %s elapsed';
  CStoppedText = 'Run %d '#183' stopped at %s';
  CThrottleText = 'Throttle '#183' %.0f %%';
  CBrakeText = 'Brake load '#183' %.0f %%';
  CCoolantText = 'Coolant set point '#183' %.0f %s';
  CTargetText = 'target %s';
  {$IFNDEF WEBLIB}
  { the least width of the window, in pixels at 100 %: the board beside the test program shows an instrument to a
    row }
  CMinWidth = 640;
  {$ENDIF}

  { the bench model: engine speed (x1000 rpm) and torque (Nm) follow the throttle, the brake load slows the engine
    down and asks more torque; the rest follows from them }
  CIdleSpeed = 0.9;
  CSpeedRange = 5.6;
  CBrakeSlowDown = 0.35;
  CIdleTorque = 80;
  CTorqueRange = 320;
  CKmhPer1000Rpm = 32;
  CNmRpmPerKW = 9.549;
  CCoolantRise = 8;
  CAmbient = 18;
  CIntakeRise = 22;
  CBrakeBar = 110;
  CTyreCold = 2.3;
  CTyreRisePerKmh = 0.001;
  { how far a reading moves toward its target in one tick, and its jitter as a part of the scale }
  CResponse = 0.35;
  CJitter = 0.004;

  CImperial: array[TReading] of TImperialScale = (
    (UnitText: 'mph'; Factor: 0.621371; Offset: 0; Low: 0; High: 160),
    (UnitText: 'x1000 rpm'; Factor: 1; Offset: 0; Low: 0; High: 8),
    (UnitText: #176'F'; Factor: 1.8; Offset: 32; Low: 30; High: 130),
    (UnitText: ' mph'; Factor: 0.621371; Offset: 0; Low: 0; High: 125),
    (UnitText: ' psi'; Factor: 14.5038; Offset: 0; Low: 20; High: 50),
    (UnitText: ' '#176'F'; Factor: 1.8; Offset: 32; Low: 30; High: 140),
    (UnitText: ' hp'; Factor: 1.34102; Offset: 0; Low: 0; High: 280),
    (UnitText: ' lb'#183'ft'; Factor: 0.737562; Offset: 0; Low: 0; High: 300),
    (UnitText: ' psi'; Factor: 14.5038; Offset: 0; Low: 0; High: 2400));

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

procedure PaintTexts(const ATexts: array of TDemoText; AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to High(ATexts) do
    {$IFDEF FMX}
    ATexts[I].TextSettings.FontColor := AColor;
    {$ELSE}
    ATexts[I].Font.Color := AColor;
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
{ TTrackBar }

constructor TTrackBar.Create(AOwner: TComponent);
begin
  inherited;
  FTrackColor := clBtnShadow;
  FFillColor := clHighlight;
end;

{ the trackbar keeps the channel it drew: a new window draws it in the new colors }
procedure TTrackBar.PaintChannel(ATrackColor, AFillColor: TColor);
begin
  if (FTrackColor = ATrackColor) and (FFillColor = AFillColor) then
    Exit;
  FTrackColor := ATrackColor;
  FFillColor := AFillColor;
  RecreateWnd;
end;

procedure FillColor(ADC: HDC; const ARect: TRect; AColor: TColor);
var
  brush: HBRUSH;
begin
  brush := CreateSolidBrush(ColorToRGB(AColor));
  FillRect(ADC, ARect, brush);
  DeleteObject(brush);
end;

{ the channel: the track, filled up to the thumb; the thumb and the background stay as Windows draws them }
procedure TTrackBar.CNNotify(var AMessage: TWMNotifyTRB);
var
  info: PNMCustomDraw;
  thumb, fill: TRect;
begin
  info := AMessage.NMCustomDraw;
  if (AMessage.NMHdr.code <> NM_CUSTOMDRAW) or (info.dwDrawStage <> CDDS_ITEMPREPAINT) or
    (info.dwItemSpec <> TBCD_CHANNEL) then
  begin
    inherited;
    Exit;
  end;
  SendMessage(Handle, TBM_GETTHUMBRECT, 0, LPARAM(@thumb));
  fill := info.rc;
  fill.Right := (thumb.Left + thumb.Right) div 2;
  FillColor(info.hdc, info.rc, FTrackColor);
  FillColor(info.hdc, fill, FFillColor);
  AMessage.Result := CDRF_SKIPDEFAULT;
end;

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

procedure PaintSliders(const ASliders: array of TTrackBar; ATheme: TTMSFNCResolvedTheme);
var
  I: Integer;
begin
  for I := 0 to High(ASliders) do
    ASliders[I].PaintChannel(ATheme[ttTrack], ATheme[ttAccent]);
end;
{$ENDIF}

procedure SetText(AText: TDemoText; const AValue: string);
begin
  {$IFDEF FMX}
  AText.Text := AValue;
  {$ELSE}
  AText.Caption := AValue;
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

{ the width the buttons of the header need }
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

{ the header keeps its buttons at the right while they fit next to the title (ATitle: the width of the title and
  what goes with it), else the buttons take a row of their own under the title; the detail shows while it fits.
  ARow is the height of a row of the header }
procedure FitHeader(AHeader: TDemoBar; ATools: TDemoPanel; ATitle: Single; ADetail: TLabel; ARow: Single);
var
  tools, beside: Single;
  stacked: Boolean;
begin
  tools := ToolsWidth(ATools);
  stacked := ATitle + tools > AHeader.Width;
  beside := 0;
  if not stacked then
    beside := tools;
  ADetail.Visible := ATitle + ADetail.Margins.Left + ADetail.Width + beside <= AHeader.Width;
  AHeader.Height := Round(ARow * (1 + Ord(stacked)));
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
    ATools.Height := Round(ARow)
  else
    ATools.Width := Round(tools);
end;

function TrackValue(ATrack: TTrackBar): Double;
begin
  {$IFDEF FMX}
  Result := ATrack.Value;
  {$ELSE}
  Result := ATrack.Position;
  {$ENDIF}
end;

function IsChecked(ACheck: TCheckBox): Boolean; overload;
begin
  {$IFDEF FMX}
  Result := ACheck.IsChecked;
  {$ELSE}
  Result := ACheck.Checked;
  {$ENDIF}
end;

function IsChecked(ARadio: TRadioButton): Boolean; overload;
begin
  {$IFDEF FMX}
  Result := ARadio.IsChecked;
  {$ELSE}
  Result := ARadio.Checked;
  {$ENDIF}
end;

function TimeText(ASeconds: Double): string;
begin
  Result := Format('%.2d:%.2d', [Trunc(ASeconds) div 60, Trunc(ASeconds) mod 60]);
end;

{ the instruments are of four kinds: these routines read and set the scale, the bands and the value of each }

function InstrumentScale(AControl: TControl; out ABands: TTMSFNCWidgetBands): TScale;
begin
  Result.Target := 0;
  if AControl is TTMSFNCWidgetGauge then
  begin
    Result.UnitText := TTMSFNCWidgetGauge(AControl).DialText;
    Result.Low := TTMSFNCWidgetGauge(AControl).MinimumValue;
    Result.High := TTMSFNCWidgetGauge(AControl).MaximumValue;
    ABands := TTMSFNCWidgetGauge(AControl).Bands;
  end
  else if AControl is TTMSFNCWidgetSetPoint then
  begin
    Result.UnitText := TTMSFNCWidgetSetPoint(AControl).Formatting.Suffix;
    Result.Low := TTMSFNCWidgetSetPoint(AControl).ValueOptions.Min;
    Result.High := TTMSFNCWidgetSetPoint(AControl).ValueOptions.Max;
    Result.Target := TTMSFNCWidgetSetPoint(AControl).SetPoint;
    ABands := TTMSFNCWidgetSetPoint(AControl).Bands;
  end
  else if AControl is TTMSFNCWidgetLinearGauge then
  begin
    Result.UnitText := TTMSFNCWidgetLinearGauge(AControl).Formatting.Suffix;
    Result.Low := TTMSFNCWidgetLinearGauge(AControl).Minimum;
    Result.High := TTMSFNCWidgetLinearGauge(AControl).Maximum;
    ABands := TTMSFNCWidgetLinearGauge(AControl).Bands;
  end
  else
  begin
    Result.UnitText := (AControl as TTMSFNCWidgetBulletGraph).Formatting.Suffix;
    Result.Low := TTMSFNCWidgetBulletGraph(AControl).Minimum;
    Result.High := TTMSFNCWidgetBulletGraph(AControl).Maximum;
    Result.Target := TTMSFNCWidgetBulletGraph(AControl).Target;
    ABands := TTMSFNCWidgetBulletGraph(AControl).Bands;
  end;
end;

procedure SetInstrumentScale(AControl: TControl; const AScale: TScale; AAnimate: Boolean);
var
  g: TTMSFNCWidgetGauge;
  b: TTMSFNCWidgetBulletGraph;
begin
  if AControl is TTMSFNCWidgetGauge then
  begin
    g := TTMSFNCWidgetGauge(AControl);
    // the gauge keeps its minimum below its maximum: move the bound first that makes room for the other
    if AScale.Low < g.MaximumValue then
    begin
      g.MinimumValue := AScale.Low;
      g.MaximumValue := AScale.High;
    end
    else
    begin
      g.MaximumValue := AScale.High;
      g.MinimumValue := AScale.Low;
    end;
    g.DialText := AScale.UnitText;
    g.Animation := AAnimate;
  end
  else if AControl is TTMSFNCWidgetSetPoint then
  begin
    // a set point has no value animation: it shows a new value at once
    TTMSFNCWidgetSetPoint(AControl).ValueOptions.Min := AScale.Low;
    TTMSFNCWidgetSetPoint(AControl).ValueOptions.Max := AScale.High;
    TTMSFNCWidgetSetPoint(AControl).SetPoint := AScale.Target;
    TTMSFNCWidgetSetPoint(AControl).Formatting.Suffix := AScale.UnitText;
  end
  else if AControl is TTMSFNCWidgetLinearGauge then
  begin
    TTMSFNCWidgetLinearGauge(AControl).Minimum := AScale.Low;
    TTMSFNCWidgetLinearGauge(AControl).Maximum := AScale.High;
    TTMSFNCWidgetLinearGauge(AControl).Formatting.Suffix := AScale.UnitText;
    TTMSFNCWidgetLinearGauge(AControl).ValueAnimation.Active := AAnimate;
  end
  else
  begin
    b := AControl as TTMSFNCWidgetBulletGraph;
    b.Minimum := AScale.Low;
    b.Maximum := AScale.High;
    b.Target := AScale.Target;
    b.Formatting.Suffix := AScale.UnitText;
    b.Subtitle := Format(CTargetText, [b.Formatting.FormatValue(AScale.Target, '')]);
    b.ValueAnimation.Active := AAnimate;
  end;
end;

procedure SetInstrumentValue(AControl: TControl; AValue: Double);
begin
  if AControl is TTMSFNCWidgetGauge then
    TTMSFNCWidgetGauge(AControl).Value := AValue
  else if AControl is TTMSFNCWidgetSetPoint then
    TTMSFNCWidgetSetPoint(AControl).Value := EnsureRange(AValue, TTMSFNCWidgetSetPoint(AControl).ValueOptions.Min,
      TTMSFNCWidgetSetPoint(AControl).ValueOptions.Max)
  else if AControl is TTMSFNCWidgetLinearGauge then
    TTMSFNCWidgetLinearGauge(AControl).Value := AValue
  else
    (AControl as TTMSFNCWidgetBulletGraph).Value := AValue;
end;

{ the form }

procedure TForm1.FormCreate(Sender: TObject);
begin
  FInstruments[rdRoadSpeed] := RoadSpeedGauge;
  FInstruments[rdEngineSpeed] := EngineSpeedGauge;
  FInstruments[rdCoolant] := CoolantGauge;
  FInstruments[rdCruise] := CruiseSetPoint;
  FInstruments[rdTyre] := TyreSetPoint;
  FInstruments[rdIntake] := IntakeGauge;
  FInstruments[rdPower] := PowerBullet;
  FInstruments[rdTorque] := TorqueBullet;
  FInstruments[rdBrake] := BrakeGauge;
  KeepMetricDesign;
  {$IFDEF VCL}
  ThrottleBar.TickStyle := tsNone;
  BrakeBar.TickStyle := tsNone;
  CoolantBar.TickStyle := tsNone;
  ThrottleBar.ShowSelRange := False;
  BrakeBar.ShowSelRange := False;
  CoolantBar.ShowSelRange := False;
  {$ENDIF}
  {$IFDEF WEBLIB}
  MetricRadio.GroupName := 'Units';
  ImperialRadio.GroupName := 'Units';
  {$ENDIF}
  FRun := 17;
  StartRun;
  DisplayChanged(nil);
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
  // a row of the header keeps the height of its design; VCL keeps it at 96 DPI, ScaledSize scales it to the DPI of
  // the monitor the window is on (Delphi 10.4 and later)
  FHeaderRow := Header.Height;
  {$IFDEF VCL}{$IF CompilerVersion >= 34}
  FHeaderRow := FHeaderRow / ScaleFactor;
  Constraints.MinWidth := ScaleValue(CMinWidth);
  {$ELSE}
  Constraints.MinWidth := CMinWidth;
  {$IFEND}{$ENDIF}
  {$IFDEF FMX}{$IF CompilerVersion >= 35}
  Constraints.MinWidth := CMinWidth;
  {$IFEND}{$ENDIF}
  {$IFDEF WEBLIB}
  // the test program above the board is as high as its controls, with its top margin below the last one
  FProgramWidth := SidePanel.Width;
  FProgramHeight := NewRunButton.Top + NewRunButton.Height + ProgramLabel.Margins.Top;
  {$ENDIF}
  Board.OnResize := {$IFDEF WEBLIB}@{$ENDIF}BoardResize;
  OnResize := {$IFDEF WEBLIB}@{$ENDIF}FormResize;
  FormResize(Self);
  FitBoard;
  {$IFNDEF WEBLIB}
  FitToScreen;
  {$ENDIF}
  {$IFDEF VCL}
  OnMouseWheel := FormMouseWheel;
  {$ENDIF}
end;

procedure TForm1.FormDestroy(Sender: TObject);
var
  r: TReading;
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  for r := Low(TReading) to High(TReading) do
    FMetricBands[r].Free;
end;

{ the scales and bands as designed (metric): the units and the bands switch from this copy }
procedure TForm1.KeepMetricDesign;
var
  r: TReading;
  b: TTMSFNCWidgetBands;
begin
  for r := Low(TReading) to High(TReading) do
  begin
    FMetric[r] := InstrumentScale(FInstruments[r], b);
    FMetricBands[r] := TTMSFNCWidgetBands.Create(nil);
    FMetricBands[r].Assign(b);
  end;
end;

{ the run }

procedure TForm1.StartRun;
var
  r: TReading;
begin
  Inc(FRun);
  FSeconds := 0;
  FRunning := True;
  for r := Low(TReading) to High(TReading) do
    FValues[r] := FMetric[r].Low;
  FValues[rdCoolant] := TrackValue(CoolantBar);
  FValues[rdIntake] := CAmbient;
  FValues[rdTyre] := CTyreCold;
  StopButton.Enabled := True;
  ShowRun;
end;

procedure TForm1.Simulate;
var
  throttle, brake, rpm, torque, jitter: Double;
  target: array[TReading] of Double;
  r: TReading;
begin
  throttle := 0;
  brake := 0;
  rpm := 0;
  torque := 0;
  if FRunning then
  begin
    throttle := TrackValue(ThrottleBar) / 100;
    brake := TrackValue(BrakeBar) / 100;
    rpm := CIdleSpeed + CSpeedRange * throttle * (1 - CBrakeSlowDown * brake);
    torque := CIdleTorque + CTorqueRange * throttle * (0.5 + 0.5 * brake);
  end;
  target[rdEngineSpeed] := rpm;
  target[rdRoadSpeed] := rpm * CKmhPer1000Rpm;
  target[rdCruise] := target[rdRoadSpeed];
  target[rdTorque] := torque;
  target[rdPower] := torque * rpm / CNmRpmPerKW;
  target[rdCoolant] := TrackValue(CoolantBar) + CCoolantRise * throttle * (0.5 + brake);
  target[rdIntake] := CAmbient + CIntakeRise * throttle;
  target[rdBrake] := CBrakeBar * brake;
  target[rdTyre] := CTyreCold + CTyreRisePerKmh * target[rdRoadSpeed];

  for r := Low(TReading) to High(TReading) do
  begin
    jitter := 0;
    if FRunning then
      jitter := (2 * Random - 1) * CJitter * (FMetric[r].High - FMetric[r].Low);
    FValues[r] := EnsureRange(FValues[r] + (target[r] - FValues[r]) * CResponse + jitter, FMetric[r].Low,
      FMetric[r].High);
  end;
end;

procedure TForm1.BenchTimerTimer(Sender: TObject);
begin
  if FRunning then
    FSeconds := FSeconds + BenchTimer.Interval / 1000;
  Simulate;
  ShowReadings;
  ShowRun;
end;

procedure TForm1.StopButtonClick(Sender: TObject);
begin
  FRunning := False;
  StopButton.Enabled := False;
  ShowRun;
end;

procedure TForm1.NewRunButtonClick(Sender: TObject);
begin
  StartRun;
  ShowReadings;
end;

procedure TForm1.ProgramChanged(Sender: TObject);
begin
  ShowProgram;
end;

{ the display }

{ a metric value in the units shown }
function TForm1.Shown(AReading: TReading; AValue: Double): Double;
begin
  Result := AValue;
  if FImperial then
    Result := AValue * CImperial[AReading].Factor + CImperial[AReading].Offset;
end;

procedure TForm1.ShowReadings;
var
  r: TReading;
begin
  for r := Low(TReading) to High(TReading) do
    SetInstrumentValue(FInstruments[r], Shown(r, FValues[r]));
end;

procedure TForm1.ShowScales;
var
  r: TReading;
  s: TScale;
  live: TTMSFNCWidgetBands;
  I: Integer;
begin
  for r := Low(TReading) to High(TReading) do
  begin
    s := FMetric[r];
    if FImperial then
    begin
      s.UnitText := CImperial[r].UnitText;
      s.Low := CImperial[r].Low;
      s.High := CImperial[r].High;
      s.Target := Shown(r, s.Target);
    end;
    SetInstrumentScale(FInstruments[r], s, IsChecked(AnimateCheck));

    InstrumentScale(FInstruments[r], live);
    live.Items.Clear;
    if IsChecked(BandsCheck) then
      for I := 0 to FMetricBands[r].Items.Count - 1 do
        live.Add(Shown(r, FMetricBands[r].Items[I].StartValue), Shown(r, FMetricBands[r].Items[I].EndValue),
          FMetricBands[r].Items[I].Kind);
  end;
end;

procedure TForm1.ShowProgram;
begin
  SetText(ThrottleLabel, Format(CThrottleText, [TrackValue(ThrottleBar)]));
  SetText(BrakeLabel, Format(CBrakeText, [TrackValue(BrakeBar)]));
  SetText(CoolantLabel, Format(CCoolantText, [Shown(rdCoolant, TrackValue(CoolantBar)), CoolantGauge.DialText]));
end;

procedure TForm1.ShowRun;
begin
  if FRunning then
    SetText(RunLabel, Format(CRunText, [FRun, TimeText(FSeconds)]))
  else
    SetText(RunLabel, Format(CStoppedText, [FRun, TimeText(FSeconds)]));
end;

procedure TForm1.DisplayChanged(Sender: TObject);
begin
  FImperial := IsChecked(ImperialRadio);
  ShowScales;
  ShowReadings;
  ShowProgram;
end;

{$IFNDEF FMX}
{ the text of a check box or radio button is a label next to it (a themed VCL check box keeps its text black in
  the dark theme): a click on the label works as a click on the button }
procedure TForm1.OptionLabelClick(Sender: TObject);
var
  c: TWinControl;
begin
  c := (Sender as TLabel).FocusControl;
  if c is TCheckBox then
    TCheckBox(c).Checked := not TCheckBox(c).Checked
  else if c is TRadioButton then
    TRadioButton(c).Checked := True;
  // VCL: a change of Checked runs the OnClick of the button, which is DisplayChanged; WEB does not run it
  {$IFDEF WEBLIB}
  DisplayChanged(c);
  {$ENDIF}
end;
{$ENDIF}

{ the header of a tile names the widget in it, at the right, where it fits next to the title }
procedure TForm1.BoardAfterDrawTile(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
  AItem: TTMSFNCDashboardBoardTile);
var
  p: Integer;
  r: TRectF;
  title: Single;
begin
  if not Assigned(AItem.Control) or (AItem.Control.Hint = '') then
    Exit;
  p := Board.ScalePaintValue(Board.Appearance.TilePadding);
  r := RectF(ARect.Left + p, ARect.Top + p, ARect.Right - p,
    ARect.Top + p + Board.ScalePaintValue(Board.Appearance.HeaderHeight));
  AGraphics.Font.Assign(Board.Appearance.HeaderFont);
  title := AGraphics.CalculateTextWidth(AItem.Title);
  AGraphics.Font.Size := AGraphics.Font.Size - 1;
  AGraphics.Font.Style := [];
  // the note keeps the padding of the tile from the title, or it is left out
  if title + p + AGraphics.CalculateTextWidth(AItem.Control.Hint) > r.Right - r.Left then
    Exit;
  AGraphics.Font.Color := FNoteColor;
  AGraphics.DrawText(r, AItem.Control.Hint, False, gtaTrailing, gtaCenter);
end;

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

{ a new width can start or end a breakpoint: the board lays the tiles out for it before it is fitted }
procedure TForm1.BoardResize(Sender: TObject);
begin
  Board.ArrangeTiles;
  FitBoard;
end;

{ theme }

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  if Sender = DarkButton then
    ThemeManager.Theme := CDarkTheme
  else
    ThemeManager.Theme := CLightTheme;
end;

{ the header, the test program and the tile notes take the colors of the theme in effect }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintBars([Header, SidePanel], t[ttSurface]);
  PaintBars([HeaderLine, SideLine, ProgramLine, DisplayLine], t[ttDivider]);
  PaintTexts([TitleLabel, ProgramLabel, DisplayLabel], t[ttText]);
  PaintTexts([RunLabel, ThrottleLabel, BrakeLabel, CoolantLabel, InfoLabel], t[ttTextSecondary]);
  {$IFDEF FMX}
  PaintTexts([BandsCheck, AnimateCheck, MetricRadio, ImperialRadio], t[ttText]);
  {$ELSE}
  PaintBars([HeaderTools, BandsRow, AnimateRow, UnitsPanel], t[ttSurface]);
  PaintTexts([BandsLabel, AnimateLabel, MetricLabel, ImperialLabel], t[ttText]);
  BoardScroll.Color := t[ttWindowBackground];
  {$ENDIF}
  {$IFDEF VCL}
  PaintButtons([StopButton, NewRunButton], t.Mode = tmDark);
  PaintSliders([ThrottleBar, BrakeBar, CoolantBar], t);
  {$ENDIF}
  {$IFDEF FMX}
  {$IFNDEF MSWINDOWS}
  PaintButtons([StopButton, NewRunButton], t);
  {$ENDIF}
  {$ENDIF}
  PaintSwitch(LightButton, t.Mode = tmLight, t);
  PaintSwitch(DarkButton, t.Mode = tmDark, t);
  FNoteColor := t[ttTextSecondary];
  Board.Invalidate;
end;

{ the window }

procedure TForm1.FormResize(Sender: TObject);
begin
  FitHeader(Header, HeaderTools, TitleLabel.Margins.Left + TitleLabel.Width, RunLabel, ScaledSize(FHeaderRow));
  {$IFDEF WEBLIB}
  ArrangeProgram;
  {$ENDIF}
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

{$IFDEF WEBLIB}
{ the board beside the test program keeps at least the width of the program, else the program goes above the board,
  in its scroll box }
procedure TForm1.ArrangeProgram;
var
  above: Boolean;
begin
  above := Width - SideLine.Width < 2 * FProgramWidth;
  if above = (SidePanel.Parent = BoardScroll) then
    Exit;
  SideLine.Visible := not above;
  // the panel leaves its alignment before it moves, else it keeps the size the old one gave it
  SidePanel.Align := alNone;
  if above then
  begin
    SidePanel.Parent := BoardScroll;
    SidePanel.SetBounds(0, 0, BoardScroll.Width, FProgramHeight);
    SidePanel.Align := alTop;
    Board.Top := SidePanel.Height;
  end
  else
  begin
    SidePanel.Parent := Self;
    SidePanel.SetBounds(0, BoardScroll.Top, FProgramWidth, BoardScroll.Height);
    SidePanel.Align := alLeft;
  end;
end;
{$ENDIF}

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
