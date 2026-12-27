unit UDemo;

{ TMS FNC Dashboard Pack - Every Screen Size

  The same board at three widths: it goes from four columns to two and to one at the widths you choose. Make the
  window narrower and see the wide board follow. Edit changes the layout of the width you see: every width keeps its
  own.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetProgress, VCL.TMSFNCWidgetStatusStrip,
  VCL.TMSFNCWidgetTrendIndicator, VCL.TMSFNCWidgetStatusLight,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes,
  FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetProgress, FMX.TMSFNCWidgetStatusStrip, FMX.TMSFNCWidgetTrendIndicator,
  FMX.TMSFNCWidgetStatusLight,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes, WEBLib.TMSFNCWidgetProgress,
  WEBLib.TMSFNCWidgetStatusStrip, WEBLib.TMSFNCWidgetTrendIndicator, WEBLib.TMSFNCWidgetStatusLight,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    EditButton: TButton;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    HintBar: TDemoBar;
    HintLabel: TLabel;
    WidthBar: TDemoBar;
    FourPanel: TDemoPanel;
    FourLabel: TLabel;
    FourEdit: TEdit;
    TwoPanel: TDemoPanel;
    TwoLabel: TLabel;
    TwoEdit: TEdit;
    BelowLabel: TLabel;
    SmallPanel: TDemoPanel;
    SmallLabel: TLabel;
    SmallFrame: TDemoBar;
    SmallScroll: TDemoScroll;
    SmallBoard: TTMSFNCDashboardBoard;
    SmallTrend: TTMSFNCWidgetTrendIndicator;
    SmallDial: TTMSFNCWidgetGauge;
    SmallRing: TTMSFNCWidgetProgress;
    SmallStrip: TTMSFNCWidgetStatusStrip;
    MediumPanel: TDemoPanel;
    MediumLabel: TLabel;
    MediumFrame: TDemoBar;
    MediumScroll: TDemoScroll;
    MediumBoard: TTMSFNCDashboardBoard;
    MediumTrend: TTMSFNCWidgetTrendIndicator;
    MediumDial: TTMSFNCWidgetGauge;
    MediumRing: TTMSFNCWidgetProgress;
    MediumStrip: TTMSFNCWidgetStatusStrip;
    WidePanel: TDemoPanel;
    WideLabel: TLabel;
    WideFrame: TDemoBar;
    WideScroll: TDemoScroll;
    WideBoard: TTMSFNCDashboardBoard;
    WideTrend: TTMSFNCWidgetTrendIndicator;
    WideDial: TTMSFNCWidgetGauge;
    WideRing: TTMSFNCWidgetProgress;
    WideStrip: TTMSFNCWidgetStatusStrip;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure BoardResize(Sender: TObject);
    procedure WidthEditChange(Sender: TObject);
  private
    FPage: TDemoPage;
    procedure ShowBoard(ABoard: TTMSFNCDashboardBoard; ALabel: TLabel; const AName: string);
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
  CAccent = $A1387A;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  BoardResize(Self);
end;

{ the caption says how many columns the board shows at its width }
procedure TForm1.ShowBoard(ABoard: TTMSFNCDashboardBoard; ALabel: TLabel; const AName: string);
var
  columns: Integer;
begin
  ABoard.ArrangeTiles;
  FitHeight(ABoard);
  columns := ABoard.ActiveColumns;
  if columns = 1 then
    SetText(ALabel, Format('%s, 1 column', [AName]))
  else
    SetText(ALabel, Format('%s, %d columns', [AName, columns]));
end;

procedure TForm1.BoardResize(Sender: TObject);
begin
  if not Assigned(FPage) then
    Exit;
  ShowBoard(WideBoard, WideLabel, 'Wide');
  ShowBoard(MediumBoard, MediumLabel, 'Medium');
  ShowBoard(SmallBoard, SmallLabel, 'Small');
end;

{ in edit mode a tile that is moved or resized changes the layout of the width its board has now }
procedure TForm1.EditButtonClick(Sender: TObject);
begin
  WideBoard.EditMode := not WideBoard.EditMode;
  MediumBoard.EditMode := WideBoard.EditMode;
  SmallBoard.EditMode := WideBoard.EditMode;
  if WideBoard.EditMode then
    SetText(EditButton, 'Done')
  else
    SetText(EditButton, 'Edit');
  BoardResize(Self);
end;

{ a breakpoint is for every width below its MaxWidth }
procedure TForm1.WidthEditChange(Sender: TObject);
var
  two, four: Integer;
  I: Integer;
  boards: array[0..2] of TTMSFNCDashboardBoard;
begin
  if not Assigned(FPage) or not TryStrToInt(TwoEdit.Text, two) or not TryStrToInt(FourEdit.Text, four) then
    Exit;
  boards[0] := WideBoard;
  boards[1] := MediumBoard;
  boards[2] := SmallBoard;
  for I := 0 to High(boards) do
  begin
    boards[I].Breakpoints[0].MaxWidth := two;
    boards[I].Breakpoints[1].MaxWidth := four;
  end;
  BoardResize(Self);
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
