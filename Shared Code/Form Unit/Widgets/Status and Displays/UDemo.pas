unit UDemo;

{ TMS FNC Dashboard Pack - Status and Displays

  Status lights, a status strip, a state timeline and an alarm list, and the LED and LCD displays. Set a state, type a
  text or a time, and move the LED bar. A warning or an error comes into the alarm list too.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetLCDLabel, VCL.TMSFNCWidgetLEDBar, VCL.TMSFNCWidgetLEDScope,
  VCL.TMSFNCWidgetMatrixLabel, VCL.TMSFNCWidgetStatusLight, VCL.TMSFNCWidgetStatusStrip,
  VCL.TMSFNCWidgetStateTimeline, VCL.TMSFNCWidgetAlarmList,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes,
  FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetLCDLabel,
  FMX.TMSFNCWidgetLEDBar, FMX.TMSFNCWidgetLEDScope, FMX.TMSFNCWidgetMatrixLabel, FMX.TMSFNCWidgetStatusLight,
  FMX.TMSFNCWidgetStatusStrip,
  FMX.TMSFNCWidgetStateTimeline, FMX.TMSFNCWidgetAlarmList,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetLCDLabel, WEBLib.TMSFNCWidgetLEDBar,
  WEBLib.TMSFNCWidgetLEDScope, WEBLib.TMSFNCWidgetMatrixLabel, WEBLib.TMSFNCWidgetStatusLight,
  WEBLib.TMSFNCWidgetStatusStrip,
  WEBLib.TMSFNCWidgetStateTimeline, WEBLib.TMSFNCWidgetAlarmList,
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
    Light: TTMSFNCWidgetStatusLight;
    LightList: TDemoBar;
    LightA: TTMSFNCWidgetStatusLight;
    LightB: TTMSFNCWidgetStatusLight;
    LightC: TTMSFNCWidgetStatusLight;
    StripPanel: TDemoBar;
    Strip: TTMSFNCWidgetStatusStrip;
    StateRow: TDemoPanel;
    GoodButton: TButton;
    WarningButton: TButton;
    ErrorButton: TButton;
    StateLabel: TLabel;
    DisplaysBoard: TTMSFNCDashboardBoard;
    LCDPanel: TDemoBar;
    LCD: TTMSFNCWidgetLCDLabel;
    LCDTextLabel: TLabel;
    LCDEdit: TEdit;
    LEDBarPanel: TDemoBar;
    Bar: TTMSFNCWidgetLEDBar;
    BarLabel: TLabel;
    BarBar: TTrackBar;
    ScopePanel: TDemoBar;
    Scope: TTMSFNCWidgetLEDScope;
    MatrixPanel: TDemoBar;
    Matrix: TTMSFNCWidgetMatrixLabel;
    MatrixTextLabel: TLabel;
    MatrixEdit: TEdit;
    ScrollCheck: TCheckBox;
    Timeline: TTMSFNCWidgetStateTimeline;
    Alarms: TTMSFNCWidgetAlarmList;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure StripItemClick(Sender: TObject; AItemIndex: Integer);
    procedure StateButtonClick(Sender: TObject);
    procedure LCDEditChange(Sender: TObject);
    procedure BarBarChange(Sender: TObject);
    procedure MatrixEditChange(Sender: TObject);
    procedure ScrollCheckChange(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    FPage: TDemoPage;
    procedure ShowState(AItemIndex: Integer);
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
  CStateTexts: array[TTMSFNCWidgetStatusState] of string = ('unknown', 'good', 'warning', 'error');

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  for I := 1 to 24 do
    case I of
      11: Strip.Push(wssBad, '13 hours ago');
      18: Strip.Push(wssWarning, '6 hours ago');
    else
      Strip.Push(wssGood, Format('%d hours ago', [24 - I]));
    end;
  Strip.Summary := 22;
  Alarms.Push(wasHigh, 'Server down', 'Server 1');
  Alarms.Push(wasMedium, 'Server slow', 'Server 1');
  TimerTimer(Self);
end;

{ the buttons set the newest block and the traffic light }
procedure TForm1.StateButtonClick(Sender: TObject);
var
  state: TTMSFNCWidgetStatusState;
begin
  if Sender = GoodButton then
    state := wssGood
  else if Sender = WarningButton then
    state := wssWarning
  else
    state := wssBad;
  Strip.Items[Strip.Items.Count - 1].State := state;
  Light.State := state;
  if state = wssBad then
    Alarms.Push(wasHigh, 'Server down', 'Server 1')
  else if state = wssWarning then
    Alarms.Push(wasMedium, 'Server slow', 'Server 1');
  ShowState(Strip.Items.Count - 1);
end;

procedure TForm1.StripItemClick(Sender: TObject; AItemIndex: Integer);
begin
  ShowState(AItemIndex);
end;

procedure TForm1.ShowState(AItemIndex: Integer);
var
  I, good: Integer;
begin
  good := 0;
  for I := 0 to Strip.Items.Count - 1 do
    if Strip.Items[I].State = wssGood then
      Inc(good);
  Strip.Summary := good;
  SetText(StateLabel, Format('%s: %s', [Strip.Items[AItemIndex].Text, CStateTexts[Strip.Items[AItemIndex].State]]));
end;

{ a time shows as a time, anything else as a number }
procedure TForm1.LCDEditChange(Sender: TObject);
var
  time: TDateTime;
  number: Double;
begin
  if (Pos(':', LCDEdit.Text) > 0) and TryStrToTime(LCDEdit.Text, time) then
  begin
    LCD.Caption.ValueType := vtDateTime;
    LCD.Caption.TimeValue := time;
  end
  else if TryStrToFloat(LCDEdit.Text, number) then
  begin
    LCD.Caption.ValueType := vtNormal;
    LCD.Caption.Value := number;
  end;
end;

procedure TForm1.BarBarChange(Sender: TObject);
begin
  // the value of a LED bar is a number of LEDs
  Bar.Value := Round(TrackValue(BarBar) * Bar.Leds.Count / 100);
  SetText(BarLabel, Format('Value · %.0f %%', [TrackValue(BarBar)]));
end;

procedure TForm1.MatrixEditChange(Sender: TObject);
begin
  Matrix.Text := MatrixEdit.Text;
end;

procedure TForm1.ScrollCheckChange(Sender: TObject);
begin
  Matrix.Scroll.Enabled := IsChecked(ScrollCheck);
end;

{ the scope moves like a spectrum: high in the middle }
procedure TForm1.TimerTimer(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to Scope.Channels.Count - 1 do
    Scope.Channels[I].Value := Round(3 + 6 * Sin((I + 1) * Pi / (Scope.Channels.Count + 1)) + Random(4));
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
