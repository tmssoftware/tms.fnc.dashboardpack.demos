unit UDemo;

{ TMS FNC Dashboard Pack - Trends and KPIs

  KPI cards that know if higher or lower is better, the four kinds of sparkline, a trend indicator, two distributions
  and a ranking list. The first card has a target. Point at a line, a bar or a funnel step to read its value; New values
  gives every widget new numbers.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetDistributionIndicator, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetKPICard,
  VCL.TMSFNCWidgetSparkline, VCL.TMSFNCWidgetTrendIndicator,
  VCL.TMSFNCWidgetRanking,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetDistributionIndicator, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetKPICard, FMX.TMSFNCWidgetSparkline, FMX.TMSFNCWidgetTrendIndicator,
  FMX.TMSFNCWidgetRanking,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetDistributionIndicator, WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetKPICard,
  WEBLib.TMSFNCWidgetSparkline, WEBLib.TMSFNCWidgetTrendIndicator,
  WEBLib.TMSFNCWidgetRanking,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    NewButton: TButton;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    Side: TDemoBar;
    SideLine: TDemoBar;
    SidePanel: TDemoPanel;
    CardLabel: TLabel;
    HigherCard: TTMSFNCWidgetKPICard;
    LowerCard: TTMSFNCWidgetKPICard;
    NeutralCard: TTMSFNCWidgetKPICard;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    KindsBoard: TTMSFNCDashboardBoard;
    LineSpark: TTMSFNCWidgetSparkline;
    AreaSpark: TTMSFNCWidgetSparkline;
    ColumnSpark: TTMSFNCWidgetSparkline;
    WinSpark: TTMSFNCWidgetSparkline;
    Trend: TTMSFNCWidgetTrendIndicator;
    Funnel: TTMSFNCWidgetDistributionIndicator;
    OneBar: TTMSFNCWidgetDistributionIndicator;
    Teams: TTMSFNCWidgetRanking;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure NewButtonClick(Sender: TObject);
  private
    FPage: TDemoPage;
    procedure ShowCard(ACard: TTMSFNCWidgetKPICard; ALast, AStep: Double);
    procedure ShowValues;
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
  CAccent = $0B6A5B;
  CValueCount = 14;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  // the same values at every start
  {$IFNDEF WEBLIB}
  RandSeed := 7;
  {$ENDIF}
  ShowValues;
end;

procedure TForm1.NewButtonClick(Sender: TObject);
begin
  ShowValues;
end;

{ twelve months up to the last value; the card compares it with the month before }
procedure TForm1.ShowCard(ACard: TTMSFNCWidgetKPICard; ALast, AStep: Double);
var
  I: Integer;
begin
  ACard.BeginUpdate;
  try
    ACard.AddToHistory := False;
    ACard.History.Clear;
    for I := 11 downto 1 do
      ACard.History.Add(ALast - AStep * I + AStep * 1.5 * (Random - 0.5));
    ACard.History.Add(ALast);
    // the month before in the history
    ACard.PreviousValue := ACard.History[ACard.History.Count - 2].Value;
    ACard.Value := ALast;
  finally
    ACard.EndUpdate;
  end;
end;

procedure TForm1.ShowValues;
var
  I: Integer;
  v: Double;
begin
  ShowCard(HigherCard, 1200 + Random(170), 60 + Random(90));
  ShowCard(LowerCard, 2.6 + Random * 0.9, -0.2 - Random * 0.4);
  ShowCard(NeutralCard, 80 + Random(12), -1 - Random(3));

  LineSpark.Values.Clear;
  AreaSpark.Values.Clear;
  ColumnSpark.Values.Clear;
  WinSpark.Values.Clear;
  Trend.Values.Clear;
  for I := 0 to CValueCount - 1 do
  begin
    v := 40 + 30 * Sin(I / 2.2) + Random(18);
    LineSpark.AddValue(v);
    AreaSpark.AddValue(v * 0.7 + Random(25));
    ColumnSpark.AddValue(20 + Random(50));
    // win and loss looks only at the sign
    if Random < 0.7 then
      WinSpark.AddValue(1)
    else
      WinSpark.AddValue(-1);
    Trend.Values.Add.Value := 800 + I * 35 + Random(60);
  end;
  Trend.Value := HigherCard.Value;
  Trend.DescriptionText := FormatFloat('+0.0;-0.0', 100 * (HigherCard.Value / HigherCard.PreviousValue - 1)) +
    ' % vs last month';

  for I := 0 to Funnel.Values.Count - 1 do
    Funnel.Values[I].Value := 100 - I * 24 + Random(12);
  for I := 0 to OneBar.Values.Count - 1 do
    OneBar.Values[I].Value := 40 - I * 9 + Random(8);

  Teams.BeginUpdate;
  // the rank before the new values: the list shows who went up or down
  for I := 0 to Teams.Items.Count - 1 do
    Teams.Items[I].PreviousRank := Teams.RankOf(I);
  for I := 0 to Teams.Items.Count - 1 do
    Teams.Items[I].Value := 1500 + Random(3500);
  Teams.EndUpdate;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
