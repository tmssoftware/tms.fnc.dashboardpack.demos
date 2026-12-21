unit UDemo;

{ TMS FNC Dashboard Pack - Status and Devices

  The wall display of the gate operations of an airport terminal. The page is designed in UDemo.fmx (FMX) and
  UDemo.dfm (VCL, WEB):
  * the gate sign is a scrolling matrix label, the local time and the scanned boarding passes are LCD labels;
  * status lights show the boarding (a traffic light), the systems of the terminal (status dots) and belt 4 (a row
    of lamps); the check-in API and the backups are status strips, one block per reading or per night;
  * the passenger flow per security lane is an LED scope with a peak per lane; belt 3, the PA system and the UPS
    battery are LED bars; the bands of each widget color its LEDs good, warning or bad;
  * the TTMSFNCThemeManager themes the widgets in Fluent Light or Fluent Dark; the panels and labels are the
    framework's own controls, colored from the theme whenever it changes.

  This unit moves the readings at every tick of the timer and switches to full screen; on a small screen the body
  scrolls. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  Winapi.UxTheme, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetMatrixLabel,
  VCL.TMSFNCWidgetLCDLabel, VCL.TMSFNCWidgetStatusLight, VCL.TMSFNCWidgetStatusStrip, VCL.TMSFNCWidgetLEDBar,
  VCL.TMSFNCWidgetLEDScope;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetMatrixLabel,
  FMX.TMSFNCWidgetLCDLabel, FMX.TMSFNCWidgetStatusLight, FMX.TMSFNCWidgetStatusStrip, FMX.TMSFNCWidgetLEDBar,
  FMX.TMSFNCWidgetLEDScope;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls,
  WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCWidgetGraphicsTypes,
  WEBLib.TMSFNCWidgetMatrixLabel, WEBLib.TMSFNCWidgetLCDLabel, WEBLib.TMSFNCWidgetStatusLight,
  WEBLib.TMSFNCWidgetStatusStrip, WEBLib.TMSFNCWidgetLEDBar, WEBLib.TMSFNCWidgetLEDScope;
  {$ENDIF}

type
  { the bars and tiles of the page: a rectangle on FMX, a panel on VCL and WEB }
  {$IFDEF FMX}
  TDemoBar = TRectangle;
  {$ELSE}
  TDemoBar = TPanel;
  {$ENDIF}

  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    LiveTimer: TTimer;
    Header: TDemoBar;
    HeaderLine: TDemoBar;
    TitleLabel: TLabel;
    LiveBadge: TDemoBar;
    LiveLabel: TLabel;
    SubtitleLabel: TLabel;
    FullScreenButton: TButton;
    DarkButton: TDemoBar;
    LightButton: TDemoBar;
    {$IFDEF FMX}
    DarkText: TLabel;
    LightText: TLabel;
    {$ENDIF}
    {$IFDEF FMX}
    BodyScroll: TVertScrollBox;
    {$ELSE}
    BodyScroll: TScrollBox;
    {$ENDIF}
    Body: TDemoBar;
    Row1: TDemoBar;
    SignTile: TDemoBar;
    SignTitle: TLabel;
    GateSign: TTMSFNCWidgetMatrixLabel;
    ClockTile: TDemoBar;
    ClockTitle: TLabel;
    ClockLCD: TTMSFNCWidgetLCDLabel;
    ScannedTile: TDemoBar;
    ScannedTitle: TLabel;
    ScannedLCD: TTMSFNCWidgetLCDLabel;
    BoardingTile: TDemoBar;
    BoardingTitle: TLabel;
    BoardingLight: TTMSFNCWidgetStatusLight;
    Row2: TDemoBar;
    FlowTile: TDemoBar;
    FlowTitle: TLabel;
    FlowScope: TTMSFNCWidgetLEDScope;
    Belt3Tile: TDemoBar;
    Belt3Title: TLabel;
    Belt3Bar: TTMSFNCWidgetLEDBar;
    SystemsTile: TDemoBar;
    SystemsTitle: TLabel;
    BaggageLight: TTMSFNCWidgetStatusLight;
    DisplaysLight: TTMSFNCWidgetStatusLight;
    WifiLight: TTMSFNCWidgetStatusLight;
    CheckinTile: TDemoBar;
    CheckinTitle: TLabel;
    CheckinStrip: TTMSFNCWidgetStatusStrip;
    Row3: TDemoBar;
    BackupsTile: TDemoBar;
    BackupsTitle: TLabel;
    BackupsStrip: TTMSFNCWidgetStatusStrip;
    PaTile: TDemoBar;
    PaTitle: TLabel;
    PaBar: TTMSFNCWidgetLEDBar;
    Belt4Tile: TDemoBar;
    Belt4Title: TLabel;
    Belt4Light: TTMSFNCWidgetStatusLight;
    UpsTile: TDemoBar;
    UpsTitle: TLabel;
    UpsBar: TTMSFNCWidgetLEDBar;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure LiveTimerTimer(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure FullScreenButtonClick(Sender: TObject);
  private
    FBodyHeight: Integer;
    procedure ShowBackups;
    procedure AddResponse(ATime: TDateTime);
    procedure ShowBoarding;
    procedure MoveFlow;
    procedure ThemeChanged(Sender: TObject);
    procedure FormResize(Sender: TObject);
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
  { the flight at the gate goes through its boarding stages, each for so many seconds }
  CFlight = 'B12 FN1234 AMSTERDAM ';
  CStageSeconds = 30;
  CStageSign: array[TTMSFNCWidgetStatusState] of string = ('', 'BOARDING', 'FINAL CALL', 'GATE CLOSED');
  CStageText: array[TTMSFNCWidgetStatusState] of string = ('', 'Boarding', 'Final call', 'Gate closed');
  { a reading of the check-in API takes this many milliseconds, now and then up to the slow time }
  CResponseLow = 120;
  CResponseHigh = 380;
  CResponseSlow = 900;
  { a system that is not good gets back to good with this chance per tick; a good one fails with the small chance }
  CRecoverChance = 0.3;
  CFailChance = 0.02;

{ a value that moves at random by at most AStep, between ALow and AHigh }
function Drift(AValue, AStep, ALow, AHigh: Integer): Integer;
begin
  Result := EnsureRange(AValue + Random(2 * AStep + 1) - AStep, ALow, AHigh);
end;

{ a system light: mostly good, now and then a warning that clears again }
procedure DriftState(ALight: TTMSFNCWidgetStatusLight);
begin
  if ALight.State <> wssGood then
  begin
    if Random < CRecoverChance then
      ALight.State := wssGood;
  end
  else if Random < CFailChance then
    ALight.State := wssWarning;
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

{$IFDEF FMX}
{ the form file keeps no tab order for a rectangle (FMX does not publish it): the rows and tiles join the tab order of
  their parent here, so that Tab reaches the widgets in the tiles }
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

{ the LEDs that are off take the track color of the theme }
procedure PaintLeds(const ABars: array of TTMSFNCWidgetLEDBar; AColor: TTMSFNCGraphicsColor);
var
  I, J: Integer;
begin
  for I := 0 to High(ABars) do
    for J := 0 to ABars[I].Leds.Count - 1 do
      ABars[I].Leds[J].OffColor := AColor;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  {$IFDEF FMX}
  AddToTabOrder([Body, Row1, SignTile, ClockTile, ScannedTile, BoardingTile, Row2, FlowTile, Belt3Tile, SystemsTile,
    CheckinTile, Row3, BackupsTile, PaTile, Belt4Tile, UpsTile]);
  {$ENDIF}
  ShowBackups;
  { the readings of the check-in API before the start }
  for I := CheckinStrip.MaxCount - 1 downto 1 do
    AddResponse(Now - I * (LiveTimer.Interval / MSecsPerDay));
  LiveTimerTimer(LiveTimer);
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
  // the body keeps the height of its design as its least height; VCL keeps it at 96 DPI, FormResize scales it to
  // the DPI of the monitor the window is on (Delphi 10.4 and later)
  {$IFDEF VCL}{$IF CompilerVersion >= 34}
  FBodyHeight := Round(Body.Height / ScaleFactor);
  {$ELSE}
  FBodyHeight := Round(Body.Height);
  {$IFEND}
  {$ELSE}
  FBodyHeight := Round(Body.Height);
  {$ENDIF}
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

{ the backups of the last nights: a block per night with its date as hover text, the summary counts the good ones }
procedure TForm1.ShowBackups;
var
  I, good: Integer;
begin
  good := 0;
  for I := 0 to BackupsStrip.Items.Count - 1 do
  begin
    BackupsStrip.Items[I].Text := FormatDateTime('ddd d mmm', Date - BackupsStrip.Items.Count + I);
    if BackupsStrip.Items[I].State = wssGood then
      Inc(good);
  end;
  BackupsStrip.Summary := good;
end;

{ the boarding stage of the flight follows the clock: the sign and the traffic light show it }
procedure TForm1.ShowBoarding;
var
  stage: TTMSFNCWidgetStatusState;
begin
  stage := TTMSFNCWidgetStatusState(Ord(wssGood) + Trunc(Frac(Now) * SecsPerDay / CStageSeconds) mod 3);
  if stage <> BoardingLight.State then
  begin
    BoardingLight.State := stage;
    BoardingLight.Text := CStageText[stage];
    GateSign.Text := CFlight + CStageSign[stage];
  end;
end;

{ the passengers per security lane; the peak of a lane holds and falls back slowly }
procedure TForm1.MoveFlow;
var
  I: Integer;
begin
  for I := 0 to FlowScope.Channels.Count - 1 do
  begin
    FlowScope.Channels[I].Value := Drift(FlowScope.Channels[I].Value, 4, 2, FlowScope.Channels[I].Steps);
    FlowScope.Channels[I].PeakValue := Max(FlowScope.Channels[I].Value, FlowScope.Channels[I].PeakValue - 1);
  end;
end;

{ a reading of the check-in API: a block of the strip and the summary }
procedure TForm1.AddResponse(ATime: TDateTime);
var
  response: Double;
begin
  if Random < 0.1 then
    response := CResponseHigh + Random * (CResponseSlow - CResponseHigh)
  else
    response := CResponseLow + Random * (CResponseHigh - CResponseLow);
  CheckinStrip.PushValue(response, FormatDateTime('hh:nn:ss', ATime));
  CheckinStrip.Summary := response;
end;

procedure TForm1.LiveTimerTimer(Sender: TObject);
begin
  ClockLCD.Caption.TimeValue := Now;
  ScannedLCD.Caption.Value := ScannedLCD.Caption.Value + Random(6);
  ShowBoarding;
  MoveFlow;

  Belt3Bar.Value := Drift(Belt3Bar.Value, 3, 4, Belt3Bar.Leds.Count);
  PaBar.Value := Drift(PaBar.Value, 4, 2, PaBar.Leds.Count);
  UpsBar.Value := Drift(UpsBar.Value, 1, 6, UpsBar.Leds.Count);

  DriftState(BaggageLight);
  DriftState(DisplaysLight);
  DriftState(WifiLight);
  DriftState(Belt4Light);
  AddResponse(Now);
end;

{ the window }

{ the body fills the window, but keeps the height of its design: on a small screen the scroll box scrolls it }
procedure TForm1.FormResize(Sender: TObject);
var
  least: Integer;
begin
  least := FBodyHeight;
  {$IFDEF VCL}{$IF CompilerVersion >= 34}
  least := ScaleValue(least);
  {$IFEND}{$ENDIF}
  Body.Height := Max(least, Round(BodyScroll.Height));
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

procedure TForm1.FullScreenButtonClick(Sender: TObject);
begin
  {$IFDEF FMX}
  FullScreen := not FullScreen;
  {$ENDIF}
  {$IFDEF VCL}
  if BorderStyle = bsNone then
  begin
    BorderStyle := bsSizeable;
    WindowState := wsNormal;
  end
  else
  begin
    BorderStyle := bsNone;
    WindowState := wsMaximized;
  end;
  // the window is created again: its buttons take the theme again
  ThemeChanged(nil);
  {$ENDIF}
  {$IFDEF WEBLIB}
  asm
    if (document.fullscreenElement) document.exitFullscreen(); else document.documentElement.requestFullscreen();
  end;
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

{ the bars, tiles and labels take the colors of the theme in effect }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
  I: Integer;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintBars([Body, Row1, Row2, Row3], t[ttWindowBackground]);
  {$IFNDEF FMX}
  BodyScroll.Color := t[ttWindowBackground];
  {$ENDIF}
  PaintBars([Header], t[ttSurface]);
  PaintBars([HeaderLine], t[ttDivider]);
  PaintBars([LiveBadge], t[ttSelection]);
  PaintBars([SignTile, ClockTile, ScannedTile, BoardingTile, FlowTile, Belt3Tile, SystemsTile, CheckinTile,
    BackupsTile, PaTile, Belt4Tile, UpsTile], t[ttSurfaceAlt]);
  PaintTexts([TitleLabel], t[ttText]);
  PaintTexts([LiveLabel], t[ttSuccess]);
  PaintTexts([SubtitleLabel, SignTitle, ClockTitle, ScannedTitle, BoardingTitle, FlowTitle, Belt3Title, SystemsTitle,
    CheckinTitle, BackupsTitle, PaTitle, Belt4Title, UpsTitle], t[ttTextSecondary]);
  PaintLeds([Belt3Bar, PaBar, UpsBar], t[ttTrack]);
  for I := 0 to FlowScope.Channels.Count - 1 do
  begin
    FlowScope.Channels[I].StartColor := t[ttTrack];
    FlowScope.Channels[I].StopColor := t[ttTrack];
    FlowScope.Channels[I].PeakColor := t[ttAccent];
    FlowScope.Channels[I].Stroke.Color := t[ttSurfaceAlt];
  end;
  PaintSwitch(LightButton, t.Mode <> tmDark, t);
  PaintSwitch(DarkButton, t.Mode = tmDark, t);
  {$IFDEF VCL}
  PaintButtons([FullScreenButton], t.Mode = tmDark);
  {$ENDIF}
end;

end.
