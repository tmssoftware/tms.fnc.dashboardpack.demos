unit UDemo;

{ TMS FNC Dashboard Pack - Themes and Look

  The same six widgets in six themes, side by side, in the classic and the modern look. Move the value and see all
  of them follow.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetKPICard,
  VCL.TMSFNCWidgetProgress, VCL.TMSFNCWidgetSparkline, VCL.TMSFNCWidgetStatusStrip, VCL.TMSFNCLooks,
  VCL.TMSFNCWidgetStatusLight, System.TypInfo,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetBulletGraph, FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetKPICard, FMX.TMSFNCWidgetProgress, FMX.TMSFNCWidgetSparkline, FMX.TMSFNCWidgetStatusStrip,
  FMX.TMSFNCLooks, FMX.TMSFNCWidgetStatusLight, System.TypInfo,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes,
  WEBLib.TMSFNCWidgetKPICard, WEBLib.TMSFNCWidgetProgress, WEBLib.TMSFNCWidgetSparkline,
  WEBLib.TMSFNCWidgetStatusStrip, WEBLib.TMSFNCLooks, WEBLib.TMSFNCWidgetStatusLight, TypInfo,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    TitleLabel: TLabel;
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
    ValuePanel: TDemoPanel;
    ValueLabel: TLabel;
    ValueBar: TTrackBar;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    Theme1Board: TTMSFNCDashboardBoard;
    Theme1Gauge: TTMSFNCWidgetGauge;
    Theme1Card: TTMSFNCWidgetKPICard;
    Theme1Ring: TTMSFNCWidgetProgress;
    Theme1Bullet: TTMSFNCWidgetBulletGraph;
    Theme1Spark: TTMSFNCWidgetSparkline;
    Theme1Strip: TTMSFNCWidgetStatusStrip;
    Theme2Board: TTMSFNCDashboardBoard;
    Theme2Gauge: TTMSFNCWidgetGauge;
    Theme2Card: TTMSFNCWidgetKPICard;
    Theme2Ring: TTMSFNCWidgetProgress;
    Theme2Bullet: TTMSFNCWidgetBulletGraph;
    Theme2Spark: TTMSFNCWidgetSparkline;
    Theme2Strip: TTMSFNCWidgetStatusStrip;
    Theme3Board: TTMSFNCDashboardBoard;
    Theme3Gauge: TTMSFNCWidgetGauge;
    Theme3Card: TTMSFNCWidgetKPICard;
    Theme3Ring: TTMSFNCWidgetProgress;
    Theme3Bullet: TTMSFNCWidgetBulletGraph;
    Theme3Spark: TTMSFNCWidgetSparkline;
    Theme3Strip: TTMSFNCWidgetStatusStrip;
    Theme4Board: TTMSFNCDashboardBoard;
    Theme4Gauge: TTMSFNCWidgetGauge;
    Theme4Card: TTMSFNCWidgetKPICard;
    Theme4Ring: TTMSFNCWidgetProgress;
    Theme4Bullet: TTMSFNCWidgetBulletGraph;
    Theme4Spark: TTMSFNCWidgetSparkline;
    Theme4Strip: TTMSFNCWidgetStatusStrip;
    Theme5Board: TTMSFNCDashboardBoard;
    Theme5Gauge: TTMSFNCWidgetGauge;
    Theme5Card: TTMSFNCWidgetKPICard;
    Theme5Ring: TTMSFNCWidgetProgress;
    Theme5Bullet: TTMSFNCWidgetBulletGraph;
    Theme5Spark: TTMSFNCWidgetSparkline;
    Theme5Strip: TTMSFNCWidgetStatusStrip;
    Theme6Board: TTMSFNCDashboardBoard;
    Theme6Gauge: TTMSFNCWidgetGauge;
    Theme6Card: TTMSFNCWidgetKPICard;
    Theme6Ring: TTMSFNCWidgetProgress;
    Theme6Bullet: TTMSFNCWidgetBulletGraph;
    Theme6Spark: TTMSFNCWidgetSparkline;
    Theme6Strip: TTMSFNCWidgetStatusStrip;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure LookButtonClick(Sender: TObject);
    procedure ValueBarChange(Sender: TObject);
  private
    FPage: TDemoPage;
    function ThemeBoard(AIndex: Integer): TTMSFNCDashboardBoard;
    procedure ShowValue(AControl: TControl; AValue: Double);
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
  CThemeCount = 6;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
end;

{ every card is a board whose ThemeName, and that of its widgets, is set in the form: it does not follow the page }
function TForm1.ThemeBoard(AIndex: Integer): TTMSFNCDashboardBoard;
begin
  Result := FindComponent(Format('Theme%dBoard', [AIndex + 1])) as TTMSFNCDashboardBoard;
end;

procedure TForm1.ShowValue(AControl: TControl; AValue: Double);
begin
  if AControl is TTMSFNCWidgetGauge then
    TTMSFNCWidgetGauge(AControl).Value := AValue
  else if AControl is TTMSFNCWidgetProgress then
    TTMSFNCWidgetProgress(AControl).Value := AValue
  else if AControl is TTMSFNCWidgetBulletGraph then
    TTMSFNCWidgetBulletGraph(AControl).Value := AValue;
end;

procedure TForm1.ValueBarChange(Sender: TObject);
var
  I, J: Integer;
begin
  SetText(ValueLabel, Format('Value · %.0f %%', [TrackValue(ValueBar)]));
  for I := 0 to CThemeCount - 1 do
    for J := 0 to ThemeBoard(I).Tiles.Count - 1 do
      ShowValue(ThemeBoard(I).Tiles[J].Control, TrackValue(ValueBar));
end;

{ the look is the shape of a widget, the theme its colors: every widget has a Look property }
procedure TForm1.LookButtonClick(Sender: TObject);
var
  I, J: Integer;
  look: TTMSFNCControlLook;
begin
  FPage.Select([LookClassicLookButton, LookModernLookButton], TDemoBar(Sender));
  look := lkModern;
  if Sender = LookClassicLookButton then
    look := lkClassic;
  for I := 0 to CThemeCount - 1 do
    for J := 0 to ThemeBoard(I).Tiles.Count - 1 do
      SetOrdProp(ThemeBoard(I).Tiles[J].Control, 'Look', Ord(look));
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
