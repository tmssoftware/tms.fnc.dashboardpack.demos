unit UDemo;

{ TMS FNC Dashboard Pack - Progress

  A release pipeline: checkout, build, tests, package and deploy run one after the other while the progress
  widgets of the pack follow them. The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB):
  * the step bar under the header and the stage list are the framework's own controls; the multi progress shows
    a ring per stage;
  * a TTMSFNCDashboardBoard lays the overview, the stages and four progress widgets out as tiles; the header of a
    tile names its widget (the Hint of the widget): a progress for the artifact upload, a progress whose bands turn
    amber and red as the deploy window closes, a marquee while test jobs wait for an agent and a continuous
    marquee while the symbols are indexed;
  * the TTMSFNCThemeManager themes the FNC controls in Fluent Light or Fluent Dark; the framework's controls are
    colored from the theme whenever it changes;
  * in a narrower window the board shows two or one tile to a row, the step bar leaves out the names of the steps
    and the header buttons go under the title.

  This unit runs the pipeline: every tick of the timer stands for some seconds of work of the current stage. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  Winapi.UxTheme, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard, VCL.TMSFNCWidgetGraphicsTypes,
  VCL.TMSFNCWidgetProgress, VCL.TMSFNCWidgetMultiProgress, VCL.TMSFNCWidgetMarqueeProgress,
  VCL.TMSFNCWidgetMarqueeContinuousProgress;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetProgress, FMX.TMSFNCWidgetMultiProgress, FMX.TMSFNCWidgetMarqueeProgress,
  FMX.TMSFNCWidgetMarqueeContinuousProgress;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls,
  WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetProgress, WEBLib.TMSFNCWidgetMultiProgress,
  WEBLib.TMSFNCWidgetMarqueeProgress, WEBLib.TMSFNCWidgetMarqueeContinuousProgress;
  {$ENDIF}

type
  { the bars and the panels of the page: a rectangle or a layout on FMX, a panel on VCL and WEB }
  {$IFDEF FMX}
  TDemoBar = TRectangle;
  TDemoPanel = TLayout;
  {$ELSE}
  TDemoBar = TPanel;
  TDemoPanel = TPanel;
  {$ENDIF}

  { a stage of the pipeline: its amount of work, the work done in a tick, and whether its progress is shown as a
    count (412 of 640) or as a percentage }
  TStage = record
    Work: Double;
    Step: Double;
    Counted: Boolean;
  end;

  TStageState = (ssWaiting, ssRunning, ssDone);

  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    PipelineTimer: TTimer;
    Header: TDemoBar;
    HeaderLine: TDemoBar;
    TitleLabel: TLabel;
    StartedLabel: TLabel;
    HeaderTools: TDemoPanel;
    LightButton: TDemoBar;
    DarkButton: TDemoBar;
    PauseButton: TButton;
    RunButton: TButton;
    StepBar: TDemoBar;
    Step1Badge: TDemoBar;
    Step1Mark: TLabel;
    Step1Name: TLabel;
    Step1Line: TDemoBar;
    Step2Badge: TDemoBar;
    Step2Mark: TLabel;
    Step2Name: TLabel;
    Step2Line: TDemoBar;
    Step3Badge: TDemoBar;
    Step3Mark: TLabel;
    Step3Name: TLabel;
    Step3Line: TDemoBar;
    Step4Badge: TDemoBar;
    Step4Mark: TLabel;
    Step4Name: TLabel;
    Step4Line: TDemoBar;
    Step5Badge: TDemoBar;
    Step5Mark: TLabel;
    Step5Name: TLabel;
    StepBarLine: TDemoBar;
    {$IFDEF FMX}
    LightText: TLabel;
    DarkText: TLabel;
    BoardScroll: TVertScrollBox;
    {$ELSE}
    BoardScroll: TScrollBox;
    {$ENDIF}
    Board: TTMSFNCDashboardBoard;
    OverallPanel: TDemoPanel;
    StagesProgress: TTMSFNCWidgetMultiProgress;
    OverallValueLabel: TLabel;
    OverallNoteLabel: TLabel;
    StagesPanel: TDemoPanel;
    Stage1Row: TDemoBar;
    Stage1Dot: TDemoBar;
    Stage1Name: TLabel;
    Stage1State: TLabel;
    Stage1Track: TDemoBar;
    Stage1Fill: TDemoBar;
    Stage1Rule: TDemoBar;
    Stage2Row: TDemoBar;
    Stage2Dot: TDemoBar;
    Stage2Name: TLabel;
    Stage2State: TLabel;
    Stage2Track: TDemoBar;
    Stage2Fill: TDemoBar;
    Stage2Rule: TDemoBar;
    Stage3Row: TDemoBar;
    Stage3Dot: TDemoBar;
    Stage3Name: TLabel;
    Stage3State: TLabel;
    Stage3Track: TDemoBar;
    Stage3Fill: TDemoBar;
    Stage3Rule: TDemoBar;
    Stage4Row: TDemoBar;
    Stage4Dot: TDemoBar;
    Stage4Name: TLabel;
    Stage4State: TLabel;
    Stage4Track: TDemoBar;
    Stage4Fill: TDemoBar;
    Stage4Rule: TDemoBar;
    Stage5Row: TDemoBar;
    Stage5Dot: TDemoBar;
    Stage5Name: TLabel;
    Stage5State: TLabel;
    Stage5Track: TDemoBar;
    Stage5Fill: TDemoBar;
    UploadProgress: TTMSFNCWidgetProgress;
    DeployProgress: TTMSFNCWidgetProgress;
    AgentMarquee: TTMSFNCWidgetMarqueeProgress;
    IndexMarquee: TTMSFNCWidgetMarqueeContinuousProgress;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PipelineTimerTimer(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure PauseButtonClick(Sender: TObject);
    procedure RunButtonClick(Sender: TObject);
    procedure BoardAfterDrawTile(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
      AItem: TTMSFNCDashboardBoardTile);
  private
    FDone: array of Double;
    FSeconds: array of Double;
    FUpload: Double;
    FSymbols: Double;
    FPipelineSeconds: Double;
    FPaused: Boolean;
    FNoteColor: TTMSFNCGraphicsColor;
    FHeaderRow: Single;
    FStepGap: Single;
    FLineGap: Single;
    function Part(const AName: string; AStage: Integer): TComponent;
    function StateOf(AStage: Integer): TStageState;
    function CurrentStage: Integer;
    function StageText(AStage: Integer): string;
    procedure StartPipeline(const AStartedText: string);
    procedure Advance;
    procedure ShowPipeline;
    procedure ShowSteps(ATheme: TTMSFNCResolvedTheme);
    procedure ShowStages(ATheme: TTMSFNCResolvedTheme);
    procedure ShowWidgets;
    procedure ThemeChanged(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ArrangeSteps;
    procedure OverallPanelResize(Sender: TObject);
    procedure BoardResize(Sender: TObject);
    procedure FitBoard;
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
  CStartedText = 'Pipeline started %s by the nightly schedule';
  CRestartedText = 'Pipeline started %s by hand';
  CPause = 'Pause';
  CResume = 'Resume';
  CDoneMark = #10003;
  CDoneText = 'Done '#183' %s';
  CWaitingText = 'Waiting';
  CPausedText = 'Paused';
  CCountText = '%.0f of %.0f';
  CPercentText = '%.0f %%';
  CUploadText = '%.2f of %.1f GB';
  CDeployText = '%.0f min left';
  CQueuedText = '%d jobs queued';
  COneQueuedText = '1 job queued';
  CNoQueueText = 'No jobs queued';
  CSymbolsText = '%.1fk';

  { the stages, in the order of the step bar, the stage list and the rings }
  CStages: array[0..4] of TStage = (
    (Work: 100; Step: 25; Counted: False),
    (Work: 100; Step: 4; Counted: False),
    (Work: 640; Step: 9; Counted: True),
    (Work: 100; Step: 6; Counted: False),
    (Work: 100; Step: 4; Counted: False));
  CTests = 2;
  { the seconds of pipeline time a tick stands for }
  CTickSeconds = 10;
  { the artifacts upload while the tests run; the deploy window closes this many minutes after the start }
  CUploadGB = 1.4;
  CUploadStep = 0.03;
  CDeployMinutes = 45;
  { the test jobs that wait for an agent before the tests start, and the symbols indexed in a tick }
  CQueuedJobs = 6;
  CSymbolStep = 380;
  {$IFNDEF WEBLIB}
  { the least width of the window, in pixels at 100 %: the board shows a tile to a row }
  CMinWidth = 380;
  {$ENDIF}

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

procedure SetText(ALabel: TLabel; const AValue: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AValue;
  {$ELSE}
  ALabel.Caption := AValue;
  {$ENDIF}
end;

procedure SetButtonText(AButton: TButton; const AValue: string);
begin
  {$IFDEF FMX}
  AButton.Text := AValue;
  {$ELSE}
  AButton.Caption := AValue;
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

{ the width of the text of a label in its font }
function TextWidth(ALabel: TLabel): Single;
var
  g: TTMSFNCGraphics;
begin
  g := TTMSFNCGraphics.CreateBitmapCanvas;
  try
    {$IFDEF FMX}
    g.Font.Assign(ALabel.TextSettings.Font);
    Result := g.CalculateTextWidth(ALabel.Text);
    {$ELSE}
    g.Font.Assign(ALabel.Font);
    Result := g.CalculateTextWidth(ALabel.Caption);
    {$ENDIF}
  finally
    g.Free;
  end;
end;

{ a color that differs from AOther: AColor, or AFallback where a theme (High Contrast) gives both the same color }
function Distinct(AColor, AOther, AFallback: TTMSFNCGraphicsColor): TTMSFNCGraphicsColor;
begin
  Result := AColor;
  if AColor = AOther then
    Result := AFallback;
end;

{ the place of a control in its parent, from the left }
function ControlX(AControl: TControl): Single;
begin
  {$IFDEF FMX}
  Result := AControl.Position.X;
  {$ELSE}
  Result := AControl.Left;
  {$ENDIF}
end;

procedure SetControlX(AControl: TControl; ALeft: Single);
begin
  {$IFDEF FMX}
  AControl.Position.X := ALeft;
  {$ELSE}
  AControl.Left := Round(ALeft);
  {$ENDIF}
end;

function TimeText(ASeconds: Double): string;
begin
  Result := Format('%d:%.2d', [Trunc(ASeconds) div 60, Trunc(ASeconds) mod 60]);
end;

{ the form }

procedure TForm1.FormCreate(Sender: TObject);
begin
  SetLength(FDone, Length(CStages));
  SetLength(FSeconds, Length(CStages));
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
  StartPipeline(CStartedText);
  // a row of the header and the gaps of the step bar keep the sizes of their design; VCL keeps them at 96 DPI,
  // ScaledSize scales them to the DPI of the monitor the window is on (Delphi 10.4 and later)
  FHeaderRow := Header.Height;
  FStepGap := ControlX(Step1Name) - ControlX(Step1Badge) - Step1Badge.Width;
  FLineGap := ControlX(Step2Badge) - ControlX(Step1Line) - Step1Line.Width;
  {$IFDEF VCL}{$IF CompilerVersion >= 34}
  FHeaderRow := FHeaderRow / ScaleFactor;
  FStepGap := FStepGap / ScaleFactor;
  FLineGap := FLineGap / ScaleFactor;
  Constraints.MinWidth := ScaleValue(CMinWidth);
  {$ELSE}
  Constraints.MinWidth := CMinWidth;
  {$IFEND}{$ENDIF}
  {$IFDEF FMX}{$IF CompilerVersion >= 35}
  Constraints.MinWidth := CMinWidth;
  {$IFEND}{$ENDIF}
  Board.OnResize := {$IFDEF WEBLIB}@{$ENDIF}BoardResize;
  OverallPanel.OnResize := {$IFDEF WEBLIB}@{$ENDIF}OverallPanelResize;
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
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

{ the controls of a step and of a stage row are named after their stage: Step1Badge, Stage3Fill, ... }
function TForm1.Part(const AName: string; AStage: Integer): TComponent;
begin
  Result := FindComponent(Format(AName, [AStage + 1]));
end;

{ the pipeline }

function TForm1.StateOf(AStage: Integer): TStageState;
begin
  if FDone[AStage] >= CStages[AStage].Work then
    Result := ssDone
  else if AStage = CurrentStage then
    Result := ssRunning
  else
    Result := ssWaiting;
end;

{ the first stage that is not done, or -1 when the pipeline is done }
function TForm1.CurrentStage: Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to High(CStages) do
    if FDone[I] < CStages[I].Work then
      Exit(I);
end;

procedure TForm1.StartPipeline(const AStartedText: string);
var
  I: Integer;
begin
  for I := 0 to High(CStages) do
  begin
    FDone[I] := 0;
    FSeconds[I] := 0;
  end;
  FUpload := 0;
  FSymbols := 0;
  FPipelineSeconds := 0;
  FPaused := False;
  SetButtonText(PauseButton, CPause);
  SetText(StartedLabel, Format(AStartedText, [FormatDateTime('hh:nn', Now)]));
  ShowPipeline;
end;

procedure TForm1.Advance;
var
  s: Integer;
begin
  s := CurrentStage;
  if s < 0 then
    Exit;
  FPipelineSeconds := FPipelineSeconds + CTickSeconds;
  FSeconds[s] := FSeconds[s] + CTickSeconds;
  FDone[s] := Min(FDone[s] + CStages[s].Step, CStages[s].Work);
  if s >= CTests then
    FUpload := Min(FUpload + CUploadStep, CUploadGB);
  if s > 0 then
    FSymbols := FSymbols + CSymbolStep;
end;

{ the display follows every tick, also while paused: a stage bar takes the new width of its track after a resize }
procedure TForm1.PipelineTimerTimer(Sender: TObject);
begin
  if not FPaused then
    Advance;
  ShowPipeline;
end;

procedure TForm1.PauseButtonClick(Sender: TObject);
begin
  FPaused := not FPaused;
  if FPaused then
    SetButtonText(PauseButton, CResume)
  else
    SetButtonText(PauseButton, CPause);
  ShowPipeline;
end;

procedure TForm1.RunButtonClick(Sender: TObject);
begin
  StartPipeline(CRestartedText);
end;

{ the display }

function TForm1.StageText(AStage: Integer): string;
begin
  case StateOf(AStage) of
    ssDone:
      Result := Format(CDoneText, [TimeText(FSeconds[AStage])]);
    ssWaiting:
      Result := CWaitingText;
  else
    if FPaused then
      Result := CPausedText
    else if CStages[AStage].Counted then
      Result := Format(CCountText, [FDone[AStage], CStages[AStage].Work])
    else
      Result := Format(CPercentText, [100 * FDone[AStage] / CStages[AStage].Work]);
  end;
end;

procedure TForm1.ShowPipeline;
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if Assigned(t) then
  begin
    ShowSteps(t);
    ShowStages(t);
  end;
  ShowWidgets;
  // a finished pipeline has nothing to pause: Run again starts it anew
  PauseButton.Enabled := CurrentStage >= 0;
end;

{ the step bar: a done step is filled with the accent and checked, the running step is selected and named in the
  accent }
procedure TForm1.ShowSteps(ATheme: TTMSFNCResolvedTheme);
var
  I: Integer;
  badgeColor, markColor, nameColor, lineColor: TTMSFNCGraphicsColor;
  mark: string;
begin
  for I := 0 to High(CStages) do
  begin
    mark := IntToStr(I + 1);
    lineColor := ATheme[ttDivider];
    case StateOf(I) of
      ssDone:
      begin
        badgeColor := ATheme[ttAccent];
        markColor := ATheme[ttTextOnAccent];
        nameColor := ATheme[ttText];
        lineColor := ATheme[ttAccent];
        mark := CDoneMark;
      end;
      ssRunning:
      begin
        badgeColor := ATheme[ttSelection];
        markColor := ATheme[ttSelectionText];
        nameColor := ATheme[ttAccent];
      end;
    else
      // the number stays readable on the badge, also where a theme (High Contrast) gives both the same color
      badgeColor := Distinct(ATheme[ttTrack], ATheme[ttTextSecondary], ATheme[ttTextDisabled]);
      markColor := ATheme[ttTextSecondary];
      nameColor := ATheme[ttTextSecondary];
    end;
    PaintBars([Part('Step%dBadge', I) as TDemoBar], badgeColor);
    PaintTexts([Part('Step%dMark', I) as TLabel], markColor);
    SetText(Part('Step%dMark', I) as TLabel, mark);
    PaintTexts([Part('Step%dName', I) as TLabel], nameColor);
    if I < High(CStages) then
      PaintBars([Part('Step%dLine', I) as TDemoBar], lineColor);
  end;
end;

{ the stage list: a dot and a bar per stage, green when done, in the accent while it runs }
procedure TForm1.ShowStages(ATheme: TTMSFNCResolvedTheme);
var
  I: Integer;
  stateColor, trackColor: TTMSFNCGraphicsColor;
  track, bar: TDemoBar;
begin
  // the track stays apart from a done bar, also where a theme (High Contrast) gives both the same color
  trackColor := Distinct(ATheme[ttTrack], ATheme[ttSuccess], ATheme[ttTextDisabled]);
  for I := 0 to High(CStages) do
  begin
    case StateOf(I) of
      ssDone: stateColor := ATheme[ttSuccess];
      ssRunning: stateColor := ATheme[ttAccent];
    else
      stateColor := trackColor;
    end;
    track := Part('Stage%dTrack', I) as TDemoBar;
    bar := Part('Stage%dFill', I) as TDemoBar;
    PaintBars([Part('Stage%dRow', I) as TDemoBar], ATheme[ttSurface]);
    PaintBars([Part('Stage%dDot', I) as TDemoBar, bar], stateColor);
    PaintBars([track], trackColor);
    bar.Width := Round(track.Width * FDone[I] / CStages[I].Work);
    bar.Visible := FDone[I] > 0;
    PaintTexts([Part('Stage%dName', I) as TLabel], ATheme[ttText]);
    PaintTexts([Part('Stage%dState', I) as TLabel], ATheme[ttTextSecondary]);
    SetText(Part('Stage%dState', I) as TLabel, StageText(I));
    if I < High(CStages) then
      PaintBars([Part('Stage%dRule', I) as TDemoBar], ATheme[ttDivider]);
  end;
end;

procedure TForm1.ShowWidgets;
var
  I, queued: Integer;
  total: Double;
  running: Boolean;
begin
  total := 0;
  for I := 0 to High(CStages) do
  begin
    StagesProgress.CircleItems[I].Value := 100 * FDone[I] / CStages[I].Work;
    total := total + StagesProgress.CircleItems[I].Value;
  end;
  SetText(OverallValueLabel, Format(CPercentText, [total / Length(CStages)]));

  running := not FPaused and (CurrentStage >= 0);
  UploadProgress.Value := 100 * FUpload / CUploadGB;
  UploadProgress.CaptionOptions.Text := Format(CUploadText, [FUpload, CUploadGB]);
  DeployProgress.Value := Min(100, 100 * FPipelineSeconds / (CDeployMinutes * 60));
  DeployProgress.CaptionOptions.Text := Format(CDeployText, [Max(0, CDeployMinutes - FPipelineSeconds / 60)]);

  { the test jobs queue until the tests start, then they get an agent one by one }
  queued := Ceil(CQueuedJobs * (1 - FDone[CTests] / CStages[CTests].Work));
  AgentMarquee.MarqueeAnimation.Active := running and (queued > 0);
  if queued > 1 then
    AgentMarquee.CaptionOptions.Text := Format(CQueuedText, [queued])
  else if queued = 1 then
    AgentMarquee.CaptionOptions.Text := COneQueuedText
  else
    AgentMarquee.CaptionOptions.Text := CNoQueueText;

  IndexMarquee.MarqueeAnimation.Active := running and (CurrentStage > 0);
  IndexMarquee.CenterText := Format(CSymbolsText, [FSymbols / 1000]);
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

{ the framework's controls take the colors of the theme in effect }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintBars([Header], t[ttSurface]);
  PaintBars([HeaderLine, StepBarLine], t[ttDivider]);
  PaintBars([StepBar], t[ttWindowBackground]);
  PaintTexts([TitleLabel, OverallValueLabel], t[ttText]);
  PaintTexts([StartedLabel, OverallNoteLabel], t[ttTextSecondary]);
  PaintSwitch(LightButton, t.Mode = tmLight, t);
  PaintSwitch(DarkButton, t.Mode = tmDark, t);
  {$IFNDEF FMX}
  PaintBars([HeaderTools, OverallPanel, StagesPanel], t[ttSurface]);
  BoardScroll.Color := t[ttWindowBackground];
  {$ENDIF}
  FNoteColor := t[ttTextSecondary];
  {$IFDEF VCL}
  PaintButtons([PauseButton, RunButton], t.Mode = tmDark);
  {$ENDIF}
  {$IFDEF FMX}
  {$IFNDEF MSWINDOWS}
  PaintButtons([PauseButton, RunButton], t);
  {$ENDIF}
  {$ENDIF}
  ShowPipeline;
  Board.Invalidate;
end;

{ the window }

procedure TForm1.FormResize(Sender: TObject);
begin
  FitHeader(Header, HeaderTools, TitleLabel.Margins.Left + TitleLabel.Width, StartedLabel, ScaledSize(FHeaderRow));
  ArrangeSteps;
end;

{ the percentage and the note show beside the rings while the tile has room for them }
procedure TForm1.OverallPanelResize(Sender: TObject);
var
  room: Boolean;
begin
  room := OverallPanel.Width >= ControlX(OverallNoteLabel) + TextWidth(OverallNoteLabel);
  OverallValueLabel.Visible := room;
  OverallNoteLabel.Visible := room;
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

{ the steps keep the margin, the gaps and the sizes of their design; the lines between them take the width that is
  left. Where a line would be shorter than a badge, the names of the steps are left out }
procedure TForm1.ArrangeSteps;
var
  I, count: Integer;
  margin, badge, name, gap, after, line, x: Single;
  named: Boolean;
begin
  count := Length(CStages);
  margin := ControlX(Step1Badge);
  badge := Step1Badge.Width;
  name := Step1Name.Width;
  gap := ScaledSize(FStepGap);
  after := ScaledSize(FLineGap);
  line := (StepBar.Width - 2 * margin - count * (badge + gap + name) - (count - 1) * (gap + after)) / (count - 1);
  named := line >= badge;
  if not named then
    line := (StepBar.Width - 2 * margin - count * badge - (count - 1) * (gap + after)) / (count - 1);
  x := margin;
  for I := 0 to count - 1 do
  begin
    SetControlX(Part('Step%dBadge', I) as TControl, x);
    x := x + badge + gap;
    (Part('Step%dName', I) as TControl).Visible := named;
    if named then
    begin
      SetControlX(Part('Step%dName', I) as TControl, x);
      x := x + name + gap;
    end;
    if I < count - 1 then
    begin
      SetControlX(Part('Step%dLine', I) as TControl, x);
      (Part('Step%dLine', I) as TControl).Width := Max(0, Round(line));
      x := x + line + after;
    end;
  end;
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
