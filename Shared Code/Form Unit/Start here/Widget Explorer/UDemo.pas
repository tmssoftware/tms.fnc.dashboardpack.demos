unit UDemo;

{ TMS FNC Dashboard Pack - Widget Explorer

  Every widget of the pack on one page. Choose one, move its settings, load a ready-made example and copy the code
  of what you changed; or see all of them, or one in six themes.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetArrow, VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetDistributionIndicator, VCL.TMSFNCWidgetGauge,
  VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetKPICard, VCL.TMSFNCWidgetLCDLabel, VCL.TMSFNCWidgetLEDBar,
  VCL.TMSFNCWidgetLEDScope, VCL.TMSFNCWidgetLinearGauge, VCL.TMSFNCWidgetMarqueeContinuousProgress,
  VCL.TMSFNCWidgetMarqueeProgress, VCL.TMSFNCWidgetMatrixLabel, VCL.TMSFNCWidgetMultiProgress,
  VCL.TMSFNCWidgetProgress, VCL.TMSFNCWidgetSetPoint, VCL.TMSFNCWidgetSparkline, VCL.TMSFNCWidgetStatusLight,
  VCL.TMSFNCWidgetStatusStrip, VCL.TMSFNCWidgetTrendIndicator, VCL.TMSFNCWidgetDualGauge, VCL.TMSFNCWidgetCompass,
  VCL.TMSFNCWidgetRanking, VCL.TMSFNCWidgetStateTimeline, VCL.TMSFNCWidgetAlarmList, VCL.TMSFNCWidgetClock, VCL.TMSFNCLooks, VCL.TMSFNCWidgetBandsEditor,
  System.TypInfo, System.Contnrs,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.Edit, FMX.ListBox,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetArrow,
  FMX.TMSFNCWidgetBulletGraph, FMX.TMSFNCWidgetDistributionIndicator, FMX.TMSFNCWidgetGauge,
  FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetKPICard, FMX.TMSFNCWidgetLCDLabel, FMX.TMSFNCWidgetLEDBar,
  FMX.TMSFNCWidgetLEDScope, FMX.TMSFNCWidgetLinearGauge, FMX.TMSFNCWidgetMarqueeContinuousProgress,
  FMX.TMSFNCWidgetMarqueeProgress, FMX.TMSFNCWidgetMatrixLabel, FMX.TMSFNCWidgetMultiProgress,
  FMX.TMSFNCWidgetProgress, FMX.TMSFNCWidgetSetPoint, FMX.TMSFNCWidgetSparkline, FMX.TMSFNCWidgetStatusLight,
  FMX.TMSFNCWidgetStatusStrip, FMX.TMSFNCWidgetTrendIndicator, FMX.TMSFNCWidgetDualGauge, FMX.TMSFNCWidgetCompass,
  FMX.TMSFNCWidgetRanking, FMX.TMSFNCWidgetStateTimeline, FMX.TMSFNCWidgetAlarmList, FMX.TMSFNCWidgetClock, FMX.TMSFNCLooks, FMX.TMSFNCWidgetBandsEditor,
  System.TypInfo, System.Contnrs,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetArrow, WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetDistributionIndicator,
  WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetKPICard,
  WEBLib.TMSFNCWidgetLCDLabel, WEBLib.TMSFNCWidgetLEDBar, WEBLib.TMSFNCWidgetLEDScope,
  WEBLib.TMSFNCWidgetLinearGauge, WEBLib.TMSFNCWidgetMarqueeContinuousProgress, WEBLib.TMSFNCWidgetMarqueeProgress,
  WEBLib.TMSFNCWidgetMatrixLabel, WEBLib.TMSFNCWidgetMultiProgress, WEBLib.TMSFNCWidgetProgress,
  WEBLib.TMSFNCWidgetSetPoint, WEBLib.TMSFNCWidgetSparkline, WEBLib.TMSFNCWidgetStatusLight,
  WEBLib.TMSFNCWidgetStatusStrip, WEBLib.TMSFNCWidgetTrendIndicator, WEBLib.TMSFNCWidgetDualGauge,
  WEBLib.TMSFNCWidgetCompass, WEBLib.TMSFNCWidgetRanking, WEBLib.TMSFNCWidgetStateTimeline,
  WEBLib.TMSFNCWidgetAlarmList, WEBLib.TMSFNCWidgetClock, WEBLib.TMSFNCLooks,
  WEBLib.TMSFNCWidgetBandsEditor, TypInfo, Contnrs,
  {$ENDIF}
  UDemoPage, UWidgetCatalog;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    BandsEditor: TTMSFNCWidgetBandsEditor;
    Header: TDemoBar;
    TitleLabel: TLabel;
    ViewSwitch: TDemoPanel;
    ViewOneWidgetButton: TDemoBar;
    {$IFDEF FMX}
    ViewOneWidgetButtonText: TLabel;
    {$ENDIF}
    ViewAllWidgetsButton: TDemoBar;
    {$IFDEF FMX}
    ViewAllWidgetsButtonText: TLabel;
    {$ENDIF}
    ViewThemesSideBySideButton: TDemoBar;
    {$IFDEF FMX}
    ViewThemesSideBySideButtonText: TLabel;
    {$ENDIF}
    LookSwitch: TDemoPanel;
    LookClassicLookButton: TDemoBar;
    {$IFDEF FMX}
    LookClassicLookButtonText: TLabel;
    {$ENDIF}
    LookModernLookButton: TDemoBar;
    {$IFDEF FMX}
    LookModernLookButtonText: TLabel;
    {$ENDIF}
    HeaderTools: TDemoPanel;
    ThemeCombo: TComboBox;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    WidgetSide: TDemoBar;
    WidgetSideLine: TDemoBar;
    WidgetSidePanel: TDemoPanel;
    FindEdit: TEdit;
    WidgetBox: TPaintBox;
    Side: TDemoBar;
    SideLine: TDemoBar;
    SidePanel: TDemoPanel;
    SettingsLabel: TLabel;
    ValueLabel: TLabel;
    ValueBar: TTrackBar;
    MinimumLabel: TLabel;
    MinimumBar: TTrackBar;
    MaximumLabel: TLabel;
    MaximumBar: TTrackBar;
    StartLabel: TLabel;
    StartBar: TTrackBar;
    SweepLabel: TLabel;
    SweepBar: TTrackBar;
    ShowLine: TDemoBar;
    BandsCheck: TCheckBox;
    NumbersCheck: TCheckBox;
    NeedleCheck: TCheckBox;
    MarkCheck: TCheckBox;
    LogarithmicCheck: TCheckBox;
    AnimateCheck: TCheckBox;
    FormatLine: TDemoBar;
    FormatLabel: TLabel;
    FormatEdit: TEdit;
    BandsButton: TButton;
    CodeLine: TDemoBar;
    CodeTitleLabel: TLabel;
    CodeBar: TDemoBar;
    CodeLabel: TLabel;
    CodeRow: TDemoPanel;
    CopyButton: TButton;
    ResetButton: TButton;
    CenterBar: TDemoBar;
    AboutBar: TDemoBar;
    NameLabel: TLabel;
    AboutLabel: TLabel;
    ExamplePanel: TDemoBar;
    ExampleLabel: TLabel;
    ExampleBoard: TTMSFNCDashboardBoard;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    Gauge: TTMSFNCWidgetGauge;
    LinearGauge: TTMSFNCWidgetLinearGauge;
    BulletGraph: TTMSFNCWidgetBulletGraph;
    SetPointRing: TTMSFNCWidgetSetPoint;
    Arrow: TTMSFNCWidgetArrow;
    Progress: TTMSFNCWidgetProgress;
    MultiProgress: TTMSFNCWidgetMultiProgress;
    MarqueeProgress: TTMSFNCWidgetMarqueeProgress;
    MarqueeContinuous: TTMSFNCWidgetMarqueeContinuousProgress;
    KPICard: TTMSFNCWidgetKPICard;
    Sparkline: TTMSFNCWidgetSparkline;
    Trend: TTMSFNCWidgetTrendIndicator;
    Distribution: TTMSFNCWidgetDistributionIndicator;
    StatusLight: TTMSFNCWidgetStatusLight;
    StatusStrip: TTMSFNCWidgetStatusStrip;
    LCDLabel: TTMSFNCWidgetLCDLabel;
    LEDBar: TTMSFNCWidgetLEDBar;
    LEDScope: TTMSFNCWidgetLEDScope;
    MatrixLabel: TTMSFNCWidgetMatrixLabel;
    DualGauge: TTMSFNCWidgetDualGauge;
    Compass: TTMSFNCWidgetCompass;
    Ranking: TTMSFNCWidgetRanking;
    StateTimeline: TTMSFNCWidgetStateTimeline;
    AlarmList: TTMSFNCWidgetAlarmList;
    Clock: TTMSFNCWidgetClock;
    ThemesScroll: TDemoScroll;
    ThemesBoard: TTMSFNCDashboardBoard;
    Theme1Board: TTMSFNCDashboardBoard;
    Theme2Board: TTMSFNCDashboardBoard;
    Theme3Board: TTMSFNCDashboardBoard;
    Theme4Board: TTMSFNCDashboardBoard;
    Theme5Board: TTMSFNCDashboardBoard;
    Theme6Board: TTMSFNCDashboardBoard;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure ViewButtonClick(Sender: TObject);
    procedure LookButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure FindEditChange(Sender: TObject);
    procedure WidgetBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure WidgetBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
    procedure BoardResize(Sender: TObject);
    procedure SettingBarChange(Sender: TObject);
    procedure ShowCheckChange(Sender: TObject);
    procedure FormatEditChange(Sender: TObject);
    procedure BandsButtonClick(Sender: TObject);
    procedure CopyButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
  private
    FPage: TDemoPage;
    FWidget: Integer;
    // the rows of the list: the number of a widget, or -1 for the name of its group
    FRows: array of Integer;
    // a copy of the widget per example and per theme
    FExamples: TStringList;
    FCopies: TComponentList;
    // what was changed, and what it was before, as path=value
    FChanges: TStringList;
    FBefore: TStringList;
    FAllLayout: string;
    // the settings are filled from the widget, not moved by the user
    FShowing: Boolean;
    function Widget: TTMSFNCCustomControl;
    function RowHeight: Single;
    procedure FillRows;
    procedure ShowWidget(AIndex: Integer);
    procedure ShowView(AButton: TDemoBar);
    procedure ShowSettings;
    procedure ShowBar(ALabel: TLabel; ABar: TTrackBar; const AText, APath: string; AValue: Double);
    procedure ShowCheck(ACheck: TCheckBox; const ASwitches: string);
    procedure ShowCode;
    function MakeCopy(ATile: TTMSFNCDashboardBoardTile): TTMSFNCCustomControl;
    function ThemeBoard(AIndex: Integer): TTMSFNCDashboardBoard;
    procedure FreeCopies;
    { the value to show and to change: not the needle on its way to it }
    function Current(const APath: string): string;
    function ValuePath: string;
    procedure Remember(const APath: string);
    procedure Animate(const AState: string);
    procedure MakeCopies;
    procedure Load(AWidget: TObject; const AExample: string; AKeep: Boolean);
    procedure ExampleClick(Sender: TObject);
    procedure Change(const APath, AText: string);
    procedure ShareBands(ABands: TTMSFNCWidgetBands);
    procedure SetNeedle(AWidget: TObject; AShow: Boolean);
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
  CAccent = $38577A;
  CRowCount = 29;
  CThemes: array[0..5] of string = ('Fluent Light', 'Fluent Dark', 'Microsoft 365 Light', 'Material 3 Light',
    'Office 2019 White', 'High Contrast');
  // the property behind each setting: every widget has its own, the first one that exists is used
  CValue = 'Value|Caption.Value|OuterScale.Value';
  CMinimum = 'MinimumValue|Minimum|ValueOptions.Min|OuterScale.Minimum';
  CMaximum = 'MaximumValue|Maximum|ValueOptions.Max|OuterScale.Maximum';
  CStart = 'Arc.StartAngle|CircleOptions.StartAngle';
  CStop = 'Arc.StopAngle|CircleOptions.EndAngle';
  CFormat = 'ValueFormat|SummaryFormat|Caption.Format|Formatting.Suffix';
  CLogarithmic = 'Logarithmic';
  // the switches: path=on/off
  CNumbers = 'ShowValues=True/False|ShowValue=True/False';
  CMark = 'TargetMarker.Kind=gskSolid/gskNone|Appearance.ShowReference=True/False';
  CAnimate = 'Animation=True/False|ValueAnimation.Active=True/False|MarqueeAnimation.Active=True/False|' +
    'Scroll.Enabled=True/False';

{ the part of AText in front of or after the first ASeparator }
function Before(const AText, ASeparator: string): string;
begin
  Result := Copy(AText, 1, Pos(ASeparator, AText + ASeparator) - 1);
end;

function After(const AText, ASeparator: string): string;
begin
  Result := Copy(AText, Pos(ASeparator, AText + ASeparator) + Length(ASeparator), Length(AText));
end;

{ the switch of ASwitches that AWidget has, as path=on/off }
function FindSwitch(AWidget: TObject; ASwitches: string): string;
begin
  while ASwitches <> '' do
  begin
    Result := Before(ASwitches, '|');
    if SettingPath(AWidget, Before(Result, '=')) <> '' then
      Exit;
    ASwitches := After(ASwitches, '|');
  end;
  Result := '';
end;

function BandsOf(AWidget: TObject): TTMSFNCWidgetBands;
begin
  Result := nil;
  if IsPublishedProp(AWidget, 'Bands') then
    Result := TTMSFNCWidgetBands(GetObjectProp(AWidget, 'Bands'));
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  // an alarm shows the time it came: half an hour between them
  for I := 0 to AlarmList.Items.Count - 1 do
    AlarmList.Items[I].Time := Now - (I + 1) / 48;
  FExamples := TStringList.Create;
  FCopies := TComponentList.Create(True);
  FChanges := TStringList.Create;
  FBefore := TStringList.Create;
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  FAllLayout := Board.SaveLayoutToJSON;
  FillRows;
  ShowWidget(0);
end;

destructor TForm1.Destroy;
begin
  FCopies.Free;
  FExamples.Free;
  FChanges.Free;
  FBefore.Free;
  inherited;
end;

{ the list of widgets }

function TForm1.Widget: TTMSFNCCustomControl;
begin
  Result := FindComponent(CWidgets[FWidget].Control) as TTMSFNCCustomControl;
end;

{ the widgets whose name holds the text of the search box; with an empty box also the names of the groups }
procedure TForm1.FillRows;
var
  I, n: Integer;
begin
  n := 0;
  SetLength(FRows, CRowCount);
  for I := 0 to High(CWidgets) do
  begin
    if (FindEdit.Text = '') and (CWidgets[I].Group <> '') then
    begin
      FRows[n] := -1;
      Inc(n);
    end;
    if (FindEdit.Text = '') or (Pos(LowerCase(FindEdit.Text), LowerCase(CWidgets[I].Title)) > 0) then
    begin
      FRows[n] := I;
      Inc(n);
    end;
  end;
  SetLength(FRows, n);
  RedrawBox(WidgetBox);
end;

procedure TForm1.FindEditChange(Sender: TObject);
begin
  if Assigned(FPage) then
    FillRows;
end;

function TForm1.RowHeight: Single;
begin
  Result := WidgetBox.Height / CRowCount;
end;

procedure TForm1.WidgetBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
var
  g: TTMSFNCGraphics;
  I: Integer;
  r: TRectF;
begin
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}WidgetBox.{$ENDIF}Canvas);
  try
    g.Font.Name := 'Segoe UI';
    g.Font.Size := {$IFDEF FMX}13{$ELSE}10{$ENDIF};
    g.Stroke.Kind := gskNone;
    g.Fill.Kind := gfkSolid;
    for I := 0 to High(FRows) do
    begin
      r := RectF(0, I * RowHeight, WidgetBox.Width, (I + 1) * RowHeight);
      g.Fill.Color := DemoColor(ttSurface);
      if FRows[I] = FWidget then
        g.Fill.Color := DemoColor(ttSelectionInactive);
      g.DrawRectangle(r);
      r.Left := r.Left + RowHeight / 3;
      g.Font.Color := DemoColor(ttTextSecondary);
      if FRows[I] >= 0 then
      begin
        g.Font.Color := DemoColor(ttText);
        g.DrawText(r, CWidgets[FRows[I]].Title);
      end
      else
        g.DrawText(r, UpperCase(CWidgets[FRows[I + 1]].Group));
    end;
  finally
    g.Free;
  end;
end;

procedure TForm1.WidgetBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
var
  row: Integer;
begin
  row := Trunc(Y / RowHeight);
  if (row >= 0) and (row <= High(FRows)) and (FRows[row] >= 0) then
    ShowWidget(FRows[row]);
end;

{ the widget and the three views }

procedure TForm1.ShowWidget(AIndex: Integer);
begin
  ResetButtonClick(Self);
  FWidget := AIndex;
  SetText(NameLabel, CWidgets[AIndex].Title);
  SetText(AboutLabel, CWidgets[AIndex].About);
  MakeCopies;
  if ViewAllWidgetsButton.Tag = 4 then
    ShowView(ViewOneWidgetButton)
  else
    BoardResize(Self);
  ShowSettings;
  RedrawBox(WidgetBox);
end;

procedure TForm1.ShowView(AButton: TDemoBar);
begin
  FPage.Select([ViewOneWidgetButton, ViewAllWidgetsButton, ViewThemesSideBySideButton], AButton);
  BoardScroll.Visible := AButton <> ViewThemesSideBySideButton;
  ThemesScroll.Visible := AButton = ViewThemesSideBySideButton;
  ExamplePanel.Visible := AButton = ViewOneWidgetButton;
  BoardResize(Self);
  FPage.FitBoards;
end;

procedure TForm1.ViewButtonClick(Sender: TObject);
begin
  ShowView(TDemoBar(Sender));
end;

{ one widget is the same board with one visible tile, over the whole width and height }
procedure TForm1.BoardResize(Sender: TObject);
var
  I: Integer;
  tile: TTMSFNCDashboardBoardTile;
begin
  if not Assigned(FPage) or (FAllLayout = '') or not BoardScroll.Visible then
    Exit;
  Board.BeginUpdate;
  Board.LoadLayoutFromJSON(FAllLayout);
  if ViewAllWidgetsButton.Tag <> 4 then
    for I := 0 to Board.Tiles.Count - 1 do
    begin
      tile := Board.Tiles[I];
      tile.Visible := tile.Control = Widget;
      if tile.Visible then
      begin
        tile.Column := 0;
        tile.Row := 0;
        tile.ColSpan := Board.Columns;
        tile.RowSpan := 2;
      end;
    end;
  Board.EndUpdate;
  Board.ArrangeTiles;
  FPage.FitBoards;
end;

procedure TForm1.LookButtonClick(Sender: TObject);
var
  I: Integer;
  look: TTMSFNCControlLook;
begin
  FPage.Select([LookClassicLookButton, LookModernLookButton], TDemoBar(Sender));
  look := lkModern;
  if Sender = LookClassicLookButton then
    look := lkClassic;
  for I := 0 to Board.Tiles.Count - 1 do
    SetOrdProp(Board.Tiles[I].Control, 'Look', Ord(look));
  for I := 0 to FCopies.Count - 1 do
    SetOrdProp(FCopies[I], 'Look', Ord(look));
  // an example can have a look of its own
  for I := 0 to FExamples.Count - 1 do
    Load(FCopies[Length(CThemes) + I], FExamples[I], False);
  // the switch decides from here on, not what an example changed
  if FBefore.IndexOfName('Look') >= 0 then
    FBefore.Delete(FBefore.IndexOfName('Look'));
  if FChanges.IndexOfName('Look') >= 0 then
    FChanges.Delete(FChanges.IndexOfName('Look'));
  ShowCode;
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  if Assigned(FPage) and (ThemeCombo.ItemIndex >= 0) then
    FPage.ShowTheme(CThemes[ThemeCombo.ItemIndex]);
end;

{ the copies: one per example, one per theme }

function TForm1.ThemeBoard(AIndex: Integer): TTMSFNCDashboardBoard;
begin
  Result := FindComponent(Format('Theme%dBoard', [AIndex + 1])) as TTMSFNCDashboardBoard;
end;

function TForm1.MakeCopy(ATile: TTMSFNCDashboardBoardTile): TTMSFNCCustomControl;
var
  settings: TMemoryStream;
begin
  Result := TTMSFNCCustomControlClass(Widget.ClassType).Create(Self);
  ATile.Control := Result;
  // the settings go without the colors of the theme: those come from the theme of the copy
  settings := TMemoryStream.Create;
  try
    Widget.SaveSettingsToStream(settings);
    settings.Position := 0;
    Result.LoadSettingsFromStream(settings);
  finally
    settings.Free;
  end;
  SetOrdProp(Result, 'Look', GetOrdProp(Widget, 'Look'));
  if ValuePath <> '' then
    ChangeSetting(Result, ValuePath, SettingText(Widget, ValuePath));
  FCopies.Add(Result);
end;

{ a copy that is freed on its tile takes the tile with it: it is taken off first }
procedure TForm1.FreeCopies;
var
  I: Integer;
begin
  for I := 0 to High(CThemes) do
    ThemeBoard(I).Tiles[0].Control := nil;
  for I := 0 to ExampleBoard.Tiles.Count - 1 do
    ExampleBoard.Tiles[I].Control := nil;
  FCopies.Clear;
end;

procedure TForm1.MakeCopies;
var
  I: Integer;
  c: TTMSFNCCustomControl;
begin
  FreeCopies;
  for I := 0 to High(CThemes) do
    MakeCopy(ThemeBoard(I).Tiles[0]).ThemeName := CThemes[I];
  FExamples.Text := StringReplace(CWidgets[FWidget].Examples, '|', sLineBreak, [rfReplaceAll]);
  for I := 0 to ExampleBoard.Tiles.Count - 1 do
  begin
    ExampleBoard.Tiles[I].Visible := I < FExamples.Count;
    if I >= FExamples.Count then
      Continue;
    ExampleBoard.Tiles[I].Title := Before(FExamples[I], ':');
    c := MakeCopy(ExampleBoard.Tiles[I]);
    c.Tag := I;
    c.OnClick := {$IFDEF WEBLIB}@{$ENDIF}ExampleClick;
    Load(c, FExamples[I], False);
  end;
end;

{ gives AWidget the settings of an example; AKeep remembers them as changes }
procedure TForm1.Load(AWidget: TObject; const AExample: string; AKeep: Boolean);
var
  settings, setting: string;
begin
  settings := After(AExample, ':');
  while settings <> '' do
  begin
    setting := Before(settings, ';');
    if AKeep then
      Change(Before(setting, '='), After(setting, '='))
    else
      ChangeSetting(AWidget, Before(setting, '='), After(setting, '='));
    settings := After(settings, ';');
  end;
end;

procedure TForm1.ExampleClick(Sender: TObject);
begin
  ResetButtonClick(Self);
  Load(Widget, FExamples[TComponent(Sender).Tag], True);
  ShowSettings;
end;

{ the settings at the right }

procedure TForm1.ShowBar(ALabel: TLabel; ABar: TTrackBar; const AText, APath: string; AValue: Double);
begin
  ABar.Enabled := APath <> '';
  SetText(ALabel, AText);
  if not ABar.Enabled then
    Exit;
  SetText(ALabel, Format('%s: %s', [AText, NumberText(AValue)]));
  SetTrackValue(ABar, AValue);
end;

procedure TForm1.ShowCheck(ACheck: TCheckBox; const ASwitches: string);
var
  switch: string;
begin
  switch := FindSwitch(Widget, ASwitches);
  ACheck.Enabled := switch <> '';
  SetChecked(ACheck, ACheck.Enabled and
    (SettingText(Widget, Before(switch, '=')) = Before(After(switch, '='), '/')));
end;

{ fills the settings from the widget; what a widget does not have is disabled }
procedure TForm1.ShowSettings;
var
  w: TTMSFNCCustomControl;
  start, stop: string;
begin
  w := Widget;
  FShowing := True;
  try
    start := SettingPath(w, CStart);
    stop := SettingPath(w, CStop);
    ShowBar(ValueLabel, ValueBar, 'Value', ValuePath, TextNumber(Current(ValuePath)));
    ShowBar(MinimumLabel, MinimumBar, 'Minimum', SettingPath(w, CMinimum), SettingNumber(w, SettingPath(w, CMinimum)));
    ShowBar(MaximumLabel, MaximumBar, 'Maximum', SettingPath(w, CMaximum), SettingNumber(w, SettingPath(w, CMaximum)));
    ShowBar(StartLabel, StartBar, 'Start angle', start, SettingNumber(w, start));
    ShowBar(SweepLabel, SweepBar, 'Sweep', stop, SettingNumber(w, stop) - SettingNumber(w, start));
    BandsCheck.Enabled := Assigned(BandsOf(w));
    BandsButton.Enabled := BandsCheck.Enabled;
    SetChecked(BandsCheck, BandsCheck.Enabled and (BandsOf(w).Items.Count > 0));
    ShowCheck(NumbersCheck, CNumbers);
    ShowCheck(MarkCheck, CMark);
    ShowCheck(LogarithmicCheck, CLogarithmic + '=True/False');
    ShowCheck(AnimateCheck, CAnimate);
    NeedleCheck.Enabled := w is TTMSFNCWidgetGauge;
    SetChecked(NeedleCheck, NeedleCheck.Enabled and (TTMSFNCWidgetGauge(w).ExtraNeedles.Count > 0));
    FormatEdit.Enabled := SettingPath(w, CFormat) <> '';
    FormatEdit.Text := SettingText(w, SettingPath(w, CFormat));
  finally
    FShowing := False;
  end;
  ShowCode;
end;

function TForm1.Current(const APath: string): string;
var
  g: TTMSFNCWidgetGauge;
begin
  Result := SettingText(Widget, APath);
  if not (Widget is TTMSFNCWidgetGauge) then
    Exit;
  g := TTMSFNCWidgetGauge(Widget);
  if FChanges.IndexOfName(APath) >= 0 then
    Result := FChanges.Values[APath];
  // the range of a logarithmic scale is in powers of ten
  if not g.Logarithmic then
    Result := NumberText(Max(g.MinimumValue, Min(g.MaximumValue, TextNumber(Result))));
end;

{ the Value of a sparkline adds a point to it: not something to try values with }
function TForm1.ValuePath: string;
begin
  Result := '';
  if not (Widget is TTMSFNCWidgetSparkline) then
    Result := SettingPath(Widget, CValue);
end;

procedure TForm1.Remember(const APath: string);
begin
  if FBefore.IndexOfName(APath) < 0 then
    FBefore.Add(APath + '=' + SettingText(Widget, APath));
end;

{ the animation of the widget and its copies in the themes; AState is a side of its switch, empty to leave it }
procedure TForm1.Animate(const AState: string);
var
  I: Integer;
  path: string;
begin
  path := Before(FindSwitch(Widget, CAnimate), '=');
  if (path = '') or (AState = '') then
    Exit;
  ChangeSetting(Widget, path, AState);
  for I := 0 to Min(High(CThemes), FCopies.Count - 1) do
    ChangeSetting(FCopies[I], path, AState);
end;

{ one change: the widget, its copies in the themes and the code follow }
procedure TForm1.Change(const APath, AText: string);
var
  I: Integer;
begin
  Remember(APath);
  if FChanges.IndexOfName(APath) >= 0 then
    FChanges.Delete(FChanges.IndexOfName(APath));
  FChanges.Add(APath + '=' + AText);
  ChangeSetting(Widget, APath, AText);
  for I := 0 to High(CThemes) do
    ChangeSetting(FCopies[I], APath, AText);
  ShowCode;
end;

procedure TForm1.SettingBarChange(Sender: TObject);
var
  w: TObject;
  start: Double;
begin
  if FShowing or not Assigned(FPage) then
    Exit;
  w := Widget;
  // a smaller range can move the value too: Reset brings it back
  if ((Sender = MinimumBar) or (Sender = MaximumBar)) and (ValuePath <> '') then
    Remember(ValuePath);
  if Sender = ValueBar then
    Change(ValuePath, NumberText(Round(TrackValue(ValueBar))))
  else if Sender = MinimumBar then
    Change(SettingPath(w, CMinimum), NumberText(Round(TrackValue(MinimumBar))))
  else if Sender = MaximumBar then
    Change(SettingPath(w, CMaximum), NumberText(Round(TrackValue(MaximumBar))))
  else
  begin
    // the sweep is the angle between the start and the end
    start := Round(TrackValue(StartBar));
    Change(SettingPath(w, CStart), NumberText(start));
    Change(SettingPath(w, CStop), NumberText(start + Round(TrackValue(SweepBar))));
  end;
  // the needle of a gauge does not follow a smaller range by itself
  if (w is TTMSFNCWidgetGauge) and (SettingNumber(w, ValuePath) <> TextNumber(Current(ValuePath))) then
    Change(ValuePath, Current(ValuePath));
  ShowSettings;
end;

procedure TForm1.ShowCheckChange(Sender: TObject);
var
  switch: string;

  procedure ChangeSwitch(ACheck: TCheckBox; const ASwitches: string);
  begin
    switch := FindSwitch(Widget, ASwitches);
    if IsChecked(ACheck) then
      Change(Before(switch, '='), Before(After(switch, '='), '/'))
    else
      Change(Before(switch, '='), After(switch, '/'));
  end;

var
  I: Integer;
begin
  if FShowing or not Assigned(FPage) then
    Exit;
  if Sender = NumbersCheck then
    ChangeSwitch(NumbersCheck, CNumbers)
  else if Sender = MarkCheck then
    ChangeSwitch(MarkCheck, CMark)
  else if Sender = AnimateCheck then
    ChangeSwitch(AnimateCheck, CAnimate)
  else if Sender = LogarithmicCheck then
  begin
    // a logarithmic scale takes the powers of its base: 0 to 4 stands for 1 to 10,000
    Animate('False');
    if IsChecked(LogarithmicCheck) then
    begin
      Remember('Value');
      Change('MaximumValue', '4');
      ChangeSwitch(LogarithmicCheck, CLogarithmic + '=True/False');
      Change('Value', '100');
    end
    else
    begin
      ChangeSwitch(LogarithmicCheck, CLogarithmic + '=True/False');
      Change('MaximumValue', '100');
      Change('Value', '62');
    end;
    Animate(BoolToStr(IsChecked(AnimateCheck), True));
  end
  else if Sender = NeedleCheck then
  begin
    SetNeedle(Widget, IsChecked(NeedleCheck));
    for I := 0 to High(CThemes) do
      SetNeedle(FCopies[I], IsChecked(NeedleCheck));
  end
  else if Sender = BandsCheck then
  begin
    // an example still has the bands the widget started with
    if IsChecked(BandsCheck) then
      ShareBands(BandsOf(FCopies[FCopies.Count - 1]))
    else
      ShareBands(nil);
  end;
  ShowSettings;
end;

procedure TForm1.SetNeedle(AWidget: TObject; AShow: Boolean);
begin
  TTMSFNCWidgetGauge(AWidget).ExtraNeedles.Clear;
  if AShow then
    TTMSFNCWidgetGauge(AWidget).ExtraNeedles.Add.Value := 85;
end;

procedure TForm1.FormatEditChange(Sender: TObject);
begin
  if FShowing or not Assigned(FPage) then
    Exit;
  try
    // a format that is typed halfway, such as '%.', cannot show a value yet
    if SettingPath(Widget, CFormat) <> 'Formatting.Suffix' then
      FormatWidgetValue(FormatEdit.Text, 0);
  except
    Exit;
  end;
  Change(SettingPath(Widget, CFormat), FormatEdit.Text);
end;

{ the bands are a list: they go from one widget to another with Assign }
procedure TForm1.ShareBands(ABands: TTMSFNCWidgetBands);
var
  I: Integer;

  procedure Share(AWidget: TObject);
  begin
    if ABands = nil then
      BandsOf(AWidget).Items.Clear
    else if ABands <> BandsOf(AWidget) then
      BandsOf(AWidget).Assign(ABands);
  end;

begin
  Share(Widget);
  for I := 0 to High(CThemes) do
    Share(FCopies[I]);
end;

procedure TForm1.BandsButtonClick(Sender: TObject);
var
  minimum, maximum: Double;
begin
  minimum := 0;
  maximum := 100;
  if MaximumBar.Enabled then
  begin
    minimum := SettingNumber(Widget, SettingPath(Widget, CMinimum));
    maximum := SettingNumber(Widget, SettingPath(Widget, CMaximum));
  end;
  {$IFDEF WEBLIB}
  // a dialog in the browser does not wait: the bands are shared when it closes
  BandsEditor.Execute(BandsOf(Widget), minimum, maximum,
    procedure(AResult: TModalResult)
    begin
      ShareBands(BandsOf(Widget));
      ShowSettings;
    end);
  {$ELSE}
  BandsEditor.Execute(BandsOf(Widget), minimum, maximum);
  ShareBands(BandsOf(Widget));
  ShowSettings;
  {$ENDIF}
end;

{ the changes as code }

procedure TForm1.ShowCode;
const
  CLines = 4;
var
  I: Integer;
  text: string;
begin
  text := '';
  for I := Max(0, FChanges.Count - CLines) to FChanges.Count - 1 do
    text := text + SettingCode(Widget, FChanges.Names[I], FChanges.ValueFromIndex[I]) + sLineBreak;
  if text = '' then
    text := 'Nothing yet. Move a setting.';
  SetText(CodeLabel, Trim(text));
end;

procedure TForm1.CopyButtonClick(Sender: TObject);
var
  I: Integer;
  text: string;
begin
  text := '';
  for I := 0 to FChanges.Count - 1 do
    text := text + SettingCode(Widget, FChanges.Names[I], FChanges.ValueFromIndex[I]) + sLineBreak;
  TTMSFNCClipBoard.SetText(text);
end;

{ puts back what the widget had }
procedure TForm1.ResetButtonClick(Sender: TObject);
var
  I, J: Integer;
  animation, animated: string;
begin
  // at once: a needle on its way would be taken for the value
  animation := Before(FindSwitch(Widget, CAnimate), '=');
  animated := '';
  if animation <> '' then
  begin
    Remember(animation);
    animated := FBefore.Values[animation];
    FBefore.Delete(FBefore.IndexOfName(animation));
    Animate('False');
  end;
  // the value last, when its range is back
  if FBefore.IndexOfName(ValuePath) > 0 then
    FBefore.Move(FBefore.IndexOfName(ValuePath), 0);
  for I := FBefore.Count - 1 downto 0 do
  begin
    ChangeSetting(Widget, FBefore.Names[I], FBefore.ValueFromIndex[I]);
    for J := 0 to Min(High(CThemes), FCopies.Count - 1) do
      ChangeSetting(FCopies[J], FBefore.Names[I], FBefore.ValueFromIndex[I]);
  end;
  Animate(animated);
  FBefore.Clear;
  FChanges.Clear;
  if FCopies.Count = 0 then
    Exit;
  if Assigned(BandsOf(Widget)) then
    ShareBands(BandsOf(FCopies[FCopies.Count - 1]));
  if Widget is TTMSFNCWidgetGauge then
  begin
    SetNeedle(Widget, False);
    for J := 0 to High(CThemes) do
      SetNeedle(FCopies[J], False);
  end;
  ShowSettings;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
  // the list follows the button
  if ThemeManager.Theme = CDarkTheme then
    ThemeCombo.ItemIndex := 1
  else
    ThemeCombo.ItemIndex := 0;
end;

end.
