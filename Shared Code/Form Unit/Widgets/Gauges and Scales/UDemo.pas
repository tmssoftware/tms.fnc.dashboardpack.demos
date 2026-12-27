unit UDemo;

{ TMS FNC Dashboard Pack - Gauges and Scales

  Every widget with a scale shows one value: four gauges, two linear gauges, a bullet graph, a set point and an
  arrow. Move the slider, or drag the set point.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard, VCL.TMSFNCLooks,
  VCL.TMSFNCWidgetArrow, VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetGraphicsTypes,
  VCL.TMSFNCWidgetLinearGauge, VCL.TMSFNCWidgetSetPoint, VCL.TMSFNCWidgetProgress,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCLooks, FMX.TMSFNCWidgetArrow, FMX.TMSFNCWidgetBulletGraph,
  FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetLinearGauge, FMX.TMSFNCWidgetSetPoint,
  FMX.TMSFNCWidgetProgress,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCWidgetArrow, WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetGauge,
  WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetLinearGauge, WEBLib.TMSFNCWidgetSetPoint,
  WEBLib.TMSFNCWidgetProgress,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    ValuePanel: TDemoPanel;
    ValueLabel: TLabel;
    ValueBar: TTrackBar;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    FullGauge: TTMSFNCWidgetGauge;
    HalfGauge: TTMSFNCWidgetGauge;
    LogGauge: TTMSFNCWidgetGauge;
    TwoGauge: TTMSFNCWidgetGauge;
    Thermometer: TTMSFNCWidgetLinearGauge;
    Tank: TTMSFNCWidgetLinearGauge;
    Bullet: TTMSFNCWidgetBulletGraph;
    SetPointRing: TTMSFNCWidgetSetPoint;
    Arrow: TTMSFNCWidgetArrow;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure ValueBarChange(Sender: TObject);
    procedure SetPointRingMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
    procedure SetPointRingMouseMove(Sender: TObject; Shift: TShiftState; X, Y: TDemoPixel);
  private
    FPage: TDemoPage;
    procedure SetTarget(X, Y: Single);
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
  CAccent = $2B5F78;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
end;

{ every widget shows the same value }
procedure TForm1.ValueBarChange(Sender: TObject);
var
  v: Double;
begin
  v := TrackValue(ValueBar);
  SetText(ValueLabel, Format('Value · %.0f', [v]));
  FullGauge.Value := v;
  HalfGauge.Value := v;
  // a logarithmic scale takes the powers of its base: 0 to 4 stands for 1 to 10,000
  LogGauge.Value := Power(10, v / 25);
  TwoGauge.Value := v;
  // the second needle stays at the highest value so far
  TwoGauge.ExtraNeedles[0].Value := Max(v, TwoGauge.ExtraNeedles[0].Value);
  TwoGauge.DialText := Format('highest %.0f', [TwoGauge.ExtraNeedles[0].Value]);
  Thermometer.Value := v;
  Tank.Value := v;
  Bullet.Value := v;
  SetPointRing.Value := v;
  Arrow.Value := Round(v);
end;

procedure TForm1.SetPointRingMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
begin
  SetTarget(X, Y);
end;

procedure TForm1.SetPointRingMouseMove(Sender: TObject; Shift: TShiftState; X, Y: TDemoPixel);
begin
  if ssLeft in Shift then
    SetTarget(X, Y);
end;

{ the set point the mouse points at: its angle around the ring, from the start of the ring to its end }
procedure TForm1.SetTarget(X, Y: Single);
var
  a, sweep: Double;
begin
  a := RadToDeg(ArcTan2(Y - SetPointRing.Height / 2, X - SetPointRing.Width / 2)) + 90 -
    SetPointRing.CircleOptions.StartAngle;
  while a < 0 do
    a := a + 360;
  sweep := SetPointRing.CircleOptions.EndAngle - SetPointRing.CircleOptions.StartAngle;
  if sweep < 0 then
    sweep := sweep + 360;
  // in the opening at the bottom the nearest end counts
  if a > sweep then
  begin
    if a < (sweep + 360) / 2 then
      a := sweep
    else
      a := 0;
  end;
  SetPointRing.SetPoint := Round(100 * a / sweep);
  Bullet.Target := SetPointRing.SetPoint;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
