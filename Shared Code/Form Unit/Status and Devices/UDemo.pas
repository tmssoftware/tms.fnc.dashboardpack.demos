unit UDemo;

{ TMS FNC Dashboard Pack - Status and Devices

  The wall display of the gate operations of an airport terminal. The page is designed in UDemo.fmx (FMX) and
  UDemo.dfm (VCL, WEB):
  * the gate sign is a scrolling matrix label, the local time and the scanned boarding passes are LCD labels;
  * status lights show the boarding (a traffic light), the systems of the terminal (status dots) and belt 4 (a row
    of lamps); the check-in API and the backups are status strips, one block per reading or per night;
  * the passenger flow per security lane is an LED scope with a peak per lane; belt 3, the PA system and the UPS
    battery are LED bars; the bands of each widget color its LEDs good, warning or bad;
  * a TTMSFNCDashboardBoard lays the twelve readings out as tiles, four to a row, two or one in a narrower window;
    the header of a tile names the widget in it (the Hint of the widget);
  * the TTMSFNCThemeManager themes the widgets and the board in Fluent Light or Fluent Dark; the header is the
    framework's own controls, colored from the theme whenever it changes.

  This unit moves the readings at every tick of the timer and switches to full screen; on a small screen the board
  scrolls and the header buttons go under the title. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  Winapi.UxTheme, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard, VCL.TMSFNCWidgetGraphicsTypes,
  VCL.TMSFNCWidgetMatrixLabel,
  VCL.TMSFNCWidgetLCDLabel, VCL.TMSFNCWidgetStatusLight, VCL.TMSFNCWidgetStatusStrip, VCL.TMSFNCWidgetLEDBar,
  VCL.TMSFNCWidgetLEDScope;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetMatrixLabel,
  FMX.TMSFNCWidgetLCDLabel, FMX.TMSFNCWidgetStatusLight, FMX.TMSFNCWidgetStatusStrip, FMX.TMSFNCWidgetLEDBar,
  FMX.TMSFNCWidgetLEDScope;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls,
  WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGraphicsTypes,
  WEBLib.TMSFNCWidgetMatrixLabel, WEBLib.TMSFNCWidgetLCDLabel, WEBLib.TMSFNCWidgetStatusLight,
  WEBLib.TMSFNCWidgetStatusStrip, WEBLib.TMSFNCWidgetLEDBar, WEBLib.TMSFNCWidgetLEDScope;
  {$ENDIF}

type
  { the bars of the page: a rectangle on FMX, a panel on VCL and WEB; a group of controls: a layout on FMX }
  {$IFDEF FMX}
  TDemoBar = TRectangle;
  TDemoPanel = TLayout;
  {$ELSE}
  TDemoBar = TPanel;
  TDemoPanel = TPanel;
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
    HeaderTools: TDemoPanel;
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
    Board: TTMSFNCDashboardBoard;
    GateSign: TTMSFNCWidgetMatrixLabel;
    ClockLCD: TTMSFNCWidgetLCDLabel;
    ScannedLCD: TTMSFNCWidgetLCDLabel;
    BoardingLight: TTMSFNCWidgetStatusLight;
    FlowScope: TTMSFNCWidgetLEDScope;
    Belt3Bar: TTMSFNCWidgetLEDBar;
    SystemsPanel: TDemoPanel;
    BaggageLight: TTMSFNCWidgetStatusLight;
    DisplaysLight: TTMSFNCWidgetStatusLight;
    WifiLight: TTMSFNCWidgetStatusLight;
    CheckinStrip: TTMSFNCWidgetStatusStrip;
    BackupsStrip: TTMSFNCWidgetStatusStrip;
    PaBar: TTMSFNCWidgetLEDBar;
    Belt4Light: TTMSFNCWidgetStatusLight;
    UpsBar: TTMSFNCWidgetLEDBar;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure LiveTimerTimer(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure FullScreenButtonClick(Sender: TObject);
    procedure BoardAfterDrawTile(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
      AItem: TTMSFNCDashboardBoardTile);
  private
    FHeaderRow: Single;
    FNoteColor: TTMSFNCGraphicsColor;
    procedure ShowBackups;
    procedure AddResponse(ATime: TDateTime);
    procedure ShowBoarding;
    procedure MoveFlow;
    procedure ThemeChanged(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BoardResize(Sender: TObject);
    procedure FitBoard;
    procedure FitGateSign;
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
  { the brightness of a dot of the gate sign that is off, in percent of a lit one }
  CUnlitLevel = 20;
  {$IFNDEF WEBLIB}
  { the least width of the window, in pixels at 100 %: the board shows a tile to a row }
  CMinWidth = 380;
  {$ENDIF}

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

{ a color that differs from AOther: AColor, or AFallback where a theme (High Contrast) gives both the same color }
function Distinct(AColor, AOther, AFallback: TTMSFNCGraphicsColor): TTMSFNCGraphicsColor;
begin
  Result := AColor;
  if AColor = AOther then
    Result := AFallback;
end;

{ the LEDs that are off take the given color: the track color of the theme }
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
  // the dots of the gate sign that are off: a dim shade of the lit color on the black of the sign
  GateSign.Appearance.Low := TTMSFNCGraphics.BlendColor(GateSign.Appearance.High, GateSign.Fill.Color, CUnlitLevel);
  ShowBackups;
  { the readings of the check-in API before the start }
  for I := CheckinStrip.MaxCount - 1 downto 1 do
    AddResponse(Now - I * (LiveTimer.Interval / MSecsPerDay));
  LiveTimerTimer(LiveTimer);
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
  Board.OnResize := {$IFDEF WEBLIB}@{$ENDIF}BoardResize;
  OnResize := {$IFDEF WEBLIB}@{$ENDIF}FormResize;
  FormResize(Self);
  FitGateSign;
  FitBoard;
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
  PaBar.Value := Drift(PaBar.Value, 7, 3, PaBar.Leds.Count);
  UpsBar.Value := Drift(UpsBar.Value, 2, 12, UpsBar.Leds.Count);

  DriftState(BaggageLight);
  DriftState(DisplaysLight);
  DriftState(WifiLight);
  DriftState(Belt4Light);
  AddResponse(Now);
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

{ a new width can start or end a breakpoint: the board lays the tiles out for it before it is fitted }
procedure TForm1.BoardResize(Sender: TObject);
begin
  Board.ArrangeTiles;
  FitGateSign;
  FitBoard;
end;

{ the gate sign sizes itself to its cells: it gets as many cells as its tile has room for, so that it stays inside
  the tile at every width }
procedure TForm1.FitGateSign;
var
  r: TRectF;
  room, pitch: Single;
begin
  r := Board.ContentRect(Board.Tiles.TileOf(GateSign));
  room := r.Right - r.Left;
  // the width of a cell and the spacing after it, from the width the sign has for its cells now
  pitch := (GateSign.Width - GateSign.Appearance.Margin + GateSign.Appearance.Spacing) / GateSign.Leds;
  GateSign.Leds := Max(1, Trunc((room - GateSign.Appearance.Margin + GateSign.Appearance.Spacing) / pitch));
end;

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

{ the window }

procedure TForm1.FormResize(Sender: TObject);
begin
  FitHeader(Header, HeaderTools, TitleLabel.Margins.Left + TitleLabel.Width + LiveBadge.Margins.Left + LiveBadge.Width,
    SubtitleLabel, ScaledSize(FHeaderRow));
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

{ the header and the labels take the colors of the theme in effect }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
  I: Integer;
  unlit: TTMSFNCGraphicsColor;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  {$IFNDEF FMX}
  PaintBars([HeaderTools, SystemsPanel], t[ttSurface]);
  BodyScroll.Color := t[ttWindowBackground];
  {$ENDIF}
  PaintBars([Header], t[ttSurface]);
  PaintBars([HeaderLine], t[ttDivider]);
  PaintBars([LiveBadge], t[ttSelection]);
  PaintTexts([TitleLabel], t[ttText]);
  // the text on the badge takes the text color of the selection it sits on: readable in every theme
  PaintTexts([LiveLabel], t[ttSelectionText]);
  PaintTexts([SubtitleLabel], t[ttTextSecondary]);
  // a LED that is off stays apart from a lit one, also where a theme (High Contrast) gives the track and the band
  // colors the same color
  unlit := Distinct(t[ttTrack], t[ttSuccess], t[ttTextDisabled]);
  PaintLeds([Belt3Bar, PaBar, UpsBar], unlit);
  for I := 0 to FlowScope.Channels.Count - 1 do
  begin
    FlowScope.Channels[I].StartColor := unlit;
    FlowScope.Channels[I].StopColor := unlit;
    FlowScope.Channels[I].PeakColor := t[ttAccent];
    FlowScope.Channels[I].Stroke.Color := t[ttSurface];
  end;
  PaintSwitch(LightButton, t.Mode = tmLight, t);
  PaintSwitch(DarkButton, t.Mode = tmDark, t);
  {$IFDEF VCL}
  PaintButtons([FullScreenButton], t.Mode = tmDark);
  {$ENDIF}
  {$IFDEF FMX}
  {$IFNDEF MSWINDOWS}
  PaintButtons([FullScreenButton], t);
  {$ENDIF}
  {$ENDIF}
  FNoteColor := t[ttTextSecondary];
  Board.Invalidate;
end;

end.
