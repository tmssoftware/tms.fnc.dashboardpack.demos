unit UDemo;

{ TMS FNC Dashboard Pack - Number Formatting

  One value written in six ways with the Formatting property, and the same formats in a KPI card, a trend indicator
  and a bullet graph. Type another number.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetKPICard,
  VCL.TMSFNCWidgetTrendIndicator,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes,
  FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetBulletGraph, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetKPICard, FMX.TMSFNCWidgetTrendIndicator,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetKPICard,
  WEBLib.TMSFNCWidgetTrendIndicator,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    ValueStrip: TDemoBar;
    ValuePanel: TDemoPanel;
    ValueLabel: TLabel;
    ValueEdit: TEdit;
    HintLabel: TLabel;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    Card1: TTMSFNCWidgetKPICard;
    Card2: TTMSFNCWidgetKPICard;
    Card3: TTMSFNCWidgetKPICard;
    Card4: TTMSFNCWidgetKPICard;
    Card5: TTMSFNCWidgetKPICard;
    Card6: TTMSFNCWidgetKPICard;
    Card: TTMSFNCWidgetKPICard;
    Trend: TTMSFNCWidgetTrendIndicator;
    Bullet: TTMSFNCWidgetBulletGraph;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure ValueEditChange(Sender: TObject);
  private
    FPage: TDemoPage;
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
  CAccent = $8A5A00;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  // the number in the edit is written as the system writes it
  ValueEdit.Text := FormatFloat('0.00', Bullet.Value);
end;

{ one number for every widget: how it is written is set in the Formatting property of each }
procedure TForm1.ValueEditChange(Sender: TObject);
var
  number: Double;
begin
  if not TryStrToFloat(ValueEdit.Text, number) then
    Exit;
  Card1.Value := number;
  Card2.Value := number;
  Card3.Value := number;
  Card4.Value := number;
  Card5.Value := number;
  Card6.Value := number;
  Card.Value := number;
  Trend.Value := number;
  Bullet.Value := number;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
