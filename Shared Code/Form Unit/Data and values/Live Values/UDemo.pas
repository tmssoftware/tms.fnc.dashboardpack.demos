unit UDemo;

{ TMS FNC Dashboard Pack - Live Values

  Values that keep coming: a sparkline of the newest 60, a gauge, an LED scope and a progress ring that move to
  every new value. Set the pace, or stop it and add one value at a time.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetLEDScope, VCL.TMSFNCWidgetProgress,
  VCL.TMSFNCWidgetSparkline,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetLEDScope,
  FMX.TMSFNCWidgetProgress, FMX.TMSFNCWidgetSparkline,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetLEDScope,
  WEBLib.TMSFNCWidgetProgress, WEBLib.TMSFNCWidgetSparkline,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Timer: TTimer;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    RunButton: TButton;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    Spark: TTMSFNCWidgetSparkline;
    Dial: TTMSFNCWidgetGauge;
    Scope: TTMSFNCWidgetLEDScope;
    Ring: TTMSFNCWidgetProgress;
    SettingsPanel: TDemoBar;
    IntervalLabel: TLabel;
    IntervalBar: TTrackBar;
    AnimateCheck: TCheckBox;
    KeepCheck: TCheckBox;
    OneButton: TButton;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure RunButtonClick(Sender: TObject);
    procedure IntervalBarChange(Sender: TObject);
    procedure AnimateCheckChange(Sender: TObject);
    procedure KeepCheckChange(Sender: TObject);
    procedure OneButtonClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    FPage: TDemoPage;
    FCount: Integer;
    procedure AddValue;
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
  CAccent = $0078A8;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  for I := 1 to 60 do
    AddValue;
end;

{ one new value for every widget: a slow wave with some noise }
procedure TForm1.AddValue;
var
  v: Integer;
  I: Integer;
begin
  Inc(FCount);
  v := Round(50 + 30 * Sin(FCount / 7) + 14 * (Random - 0.5));
  // MaxCount drops the oldest value by itself
  Spark.AddValue(v);
  Dial.Value := v;
  Ring.Value := v;
  for I := Scope.Channels.Count - 1 downto 1 do
    Scope.Channels[I].Value := Scope.Channels[I - 1].Value;
  Scope.Channels[0].Value := Round(v * 12 / 100);
end;

procedure TForm1.TimerTimer(Sender: TObject);
begin
  AddValue;
end;

procedure TForm1.OneButtonClick(Sender: TObject);
begin
  AddValue;
end;

procedure TForm1.RunButtonClick(Sender: TObject);
begin
  Timer.Enabled := not Timer.Enabled;
  if Timer.Enabled then
    SetText(RunButton, 'Stop')
  else
    SetText(RunButton, 'Start');
end;

procedure TForm1.IntervalBarChange(Sender: TObject);
begin
  Timer.Interval := Round(TrackValue(IntervalBar)) * 100;
  SetText(IntervalLabel, Format('A new value every %.1f s', [Timer.Interval / 1000]));
end;

procedure TForm1.AnimateCheckChange(Sender: TObject);
begin
  Dial.Animation := IsChecked(AnimateCheck);
  Ring.ValueAnimation.Active := IsChecked(AnimateCheck);
end;

procedure TForm1.KeepCheckChange(Sender: TObject);
begin
  if IsChecked(KeepCheck) then
    Spark.MaxCount := 60
  else
    Spark.MaxCount := 0;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
