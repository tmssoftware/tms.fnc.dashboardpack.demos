unit UDemo;

{ TMS FNC Dashboard Pack - Progress

  The four progress widgets: one value, several values in one widget, and two marquees for work of unknown length.
  Set the values and the ring thickness, or press Start.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetMarqueeContinuousProgress, VCL.TMSFNCWidgetMarqueeProgress,
  VCL.TMSFNCWidgetMultiProgress, VCL.TMSFNCWidgetProgress,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetMarqueeContinuousProgress,
  FMX.TMSFNCWidgetMarqueeProgress, FMX.TMSFNCWidgetMultiProgress, FMX.TMSFNCWidgetProgress,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetMarqueeContinuousProgress,
  WEBLib.TMSFNCWidgetMarqueeProgress, WEBLib.TMSFNCWidgetMultiProgress, WEBLib.TMSFNCWidgetProgress,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Timer: TTimer;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    Ring: TTMSFNCWidgetProgress;
    Rings: TTMSFNCWidgetMultiProgress;
    Marquee: TTMSFNCWidgetMarqueeProgress;
    Continuous: TTMSFNCWidgetMarqueeContinuousProgress;
    TryIt: TDemoBar;
    ProgressLabel: TLabel;
    ProgressBar: TTrackBar;
    PartsBoard: TTMSFNCDashboardBoard;
    PartAPanel: TDemoPanel;
    PartALabel: TLabel;
    PartABar: TTrackBar;
    PartBPanel: TDemoPanel;
    PartBLabel: TLabel;
    PartBBar: TTrackBar;
    PartCPanel: TDemoPanel;
    PartCLabel: TLabel;
    PartCBar: TTrackBar;
    ThicknessLabel: TLabel;
    ThicknessBar: TTrackBar;
    ButtonRow: TDemoPanel;
    StartButton: TButton;
    PauseButton: TButton;
    ResetButton: TButton;
    AnimateCheck: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure ProgressBarChange(Sender: TObject);
    procedure PartBarChange(Sender: TObject);
    procedure ThicknessBarChange(Sender: TObject);
    procedure AnimateCheckChange(Sender: TObject);
    procedure StartButtonClick(Sender: TObject);
    procedure PauseButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure MarqueeGetCenterPositionText(Sender: TObject; var AText: string);
  private
    FPage: TDemoPage;
    procedure ShowProgress(AValue: Double);
    procedure RunMarquees(ARun: Boolean);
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
  CAccent = $7A3E9D;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  ThicknessBarChange(Self);
end;

procedure TForm1.ProgressBarChange(Sender: TObject);
begin
  Ring.Value := TrackValue(ProgressBar);
  SetText(ProgressLabel, Format('Progress · %.0f %%', [TrackValue(ProgressBar)]));
end;

procedure TForm1.PartBarChange(Sender: TObject);
begin
  Rings.CircleItems[0].Value := TrackValue(PartABar);
  Rings.CircleItems[1].Value := TrackValue(PartBBar);
  Rings.CircleItems[2].Value := TrackValue(PartCBar);
  SetText(PartALabel, Format('Part A · %.0f %%', [TrackValue(PartABar)]));
  SetText(PartBLabel, Format('Part B · %.0f %%', [TrackValue(PartBBar)]));
  SetText(PartCLabel, Format('Part C · %.0f %%', [TrackValue(PartCBar)]));
end;

procedure TForm1.ThicknessBarChange(Sender: TObject);
var
  t: Integer;
begin
  t := Round(TrackValue(ThicknessBar));
  Ring.CircleOptions.Thickness := t;
  Ring.CircleOptions.UnfinishedThickness := t;
  Marquee.CircleOptions.Thickness := t;
  Continuous.CircleOptions.Thickness := t;
  // three rings share the room of one
  Rings.CircleOptions.Thickness := t div 2;
  Rings.CircleOptions.UnfinishedThickness := t div 2;
end;

procedure TForm1.AnimateCheckChange(Sender: TObject);
begin
  Ring.ValueAnimation.Active := IsChecked(AnimateCheck);
end;

procedure TForm1.RunMarquees(ARun: Boolean);
begin
  Marquee.MarqueeAnimation.Active := ARun;
  Continuous.MarqueeAnimation.Active := ARun;
end;

{ Start lets the progress run to the end; the marquees show that work goes on }
{ a slider moved by code does not call its event on WEB }
procedure TForm1.ShowProgress(AValue: Double);
begin
  SetTrackValue(ProgressBar, AValue);
  ProgressBarChange(Self);
end;

procedure TForm1.StartButtonClick(Sender: TObject);
begin
  if TrackValue(ProgressBar) >= 100 then
    ShowProgress(0);
  Timer.Enabled := True;
  RunMarquees(True);
end;

procedure TForm1.PauseButtonClick(Sender: TObject);
begin
  Timer.Enabled := False;
  RunMarquees(False);
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  Timer.Enabled := False;
  ShowProgress(0);
  RunMarquees(True);
end;

procedure TForm1.TimerTimer(Sender: TObject);
begin
  ShowProgress(Min(100, TrackValue(ProgressBar) + 2));
  if TrackValue(ProgressBar) >= 100 then
    PauseButtonClick(Self);
end;

procedure TForm1.MarqueeGetCenterPositionText(Sender: TObject; var AText: string);
begin
  AText := 'Working...';
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
