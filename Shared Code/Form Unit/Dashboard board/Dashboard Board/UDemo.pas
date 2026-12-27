unit UDemo;

{ TMS FNC Dashboard Pack - Dashboard Board

  A board of widgets your users arrange themselves: move, resize, hide and show tiles, then save the layout and load
  it again.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetDistributionIndicator, VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetGraphicsTypes,
  VCL.TMSFNCWidgetKPICard, VCL.TMSFNCWidgetLEDBar, VCL.TMSFNCWidgetProgress, VCL.TMSFNCWidgetSparkline,
  VCL.TMSFNCWidgetStatusStrip, VCL.TMSFNCWidgetTrendIndicator, VCL.TMSFNCWidgetStatusLight, System.IOUtils,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetDistributionIndicator, FMX.TMSFNCWidgetGauge,
  FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetKPICard, FMX.TMSFNCWidgetLEDBar, FMX.TMSFNCWidgetProgress,
  FMX.TMSFNCWidgetSparkline, FMX.TMSFNCWidgetStatusStrip, FMX.TMSFNCWidgetTrendIndicator,
  FMX.TMSFNCWidgetStatusLight, System.IOUtils,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetDistributionIndicator, WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes,
  WEBLib.TMSFNCWidgetKPICard, WEBLib.TMSFNCWidgetLEDBar, WEBLib.TMSFNCWidgetProgress, WEBLib.TMSFNCWidgetSparkline,
  WEBLib.TMSFNCWidgetStatusStrip, WEBLib.TMSFNCWidgetTrendIndicator, WEBLib.TMSFNCWidgetStatusLight, Web,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    TitleLabel: TLabel;
    ModeSwitch: TDemoPanel;
    ModeEditButton: TDemoBar;
    {$IFDEF FMX}
    ModeEditButtonText: TLabel;
    {$ENDIF}
    ModeUseButton: TDemoBar;
    {$IFDEF FMX}
    ModeUseButtonText: TLabel;
    {$ENDIF}
    HeaderTools: TDemoPanel;
    SaveButton: TButton;
    LoadButton: TButton;
    ResetButton: TButton;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    HintBar: TDemoBar;
    HintLabel: TLabel;
    HiddenBar: TDemoBar;
    HiddenLabel: TLabel;
    ShowTrendButton: TButton;
    ShowSparkButton: TButton;
    ShowDialButton: TButton;
    ShowFunnelButton: TButton;
    ShowStripButton: TButton;
    ShowRingButton: TButton;
    ShowLedsButton: TButton;
    ShowCardButton: TButton;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    Trend: TTMSFNCWidgetTrendIndicator;
    Spark: TTMSFNCWidgetSparkline;
    Dial: TTMSFNCWidgetGauge;
    Funnel: TTMSFNCWidgetDistributionIndicator;
    Strip: TTMSFNCWidgetStatusStrip;
    Ring: TTMSFNCWidgetProgress;
    Leds: TTMSFNCWidgetLEDBar;
    Card: TTMSFNCWidgetKPICard;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure ModeButtonClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure LoadButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure ShowButtonClick(Sender: TObject);
    procedure BoardLayoutChanged(Sender: TObject);
    procedure BoardTileVisibleChanged(Sender: TObject; AItem: TTMSFNCDashboardBoardTile);
  private
    FPage: TDemoPage;
    FFirstLayout: string;
    function ShowButton(AIndex: Integer): TButton;
    procedure ShowHiddenTiles;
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
  CAccent = $0F6CBD;
  CEditText = 'Drag a tile to move it, pull its corner to resize it, or hide it.';
  CUseText = 'The board as your users see it. Choose Edit to change the layout.';
  CLayoutName = 'TMSDashboardBoardLayout';

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  FFirstLayout := Board.SaveLayoutToJSON;
  ShowHiddenTiles;
end;

{ Edit and Use }
procedure TForm1.ModeButtonClick(Sender: TObject);
begin
  Board.EditMode := Sender = ModeEditButton;
  FPage.Select([ModeEditButton, ModeUseButton], TDemoBar(Sender));
  if Board.EditMode then
    SetText(HintLabel, CEditText)
  else
    SetText(HintLabel, CUseText);
  FPage.FitBoards;
end;

{ the layout is a JSON text: a file on the desktop, the storage of the browser on the web }
procedure TForm1.SaveButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  window.localStorage.setItem(CLayoutName, Board.SaveLayoutToJSON);
  {$ELSE}
  Board.SaveLayoutToFile(TPath.Combine(TPath.GetTempPath, CLayoutName + '.json'));
  {$ENDIF}
  SetText(HintLabel, 'The layout is saved. Change it, then choose Load layout.');
end;

procedure TForm1.LoadButtonClick(Sender: TObject);
{$IFDEF WEBLIB}
begin
  if window.localStorage.getItem(CLayoutName) <> '' then
    Board.LoadLayoutFromJSON(window.localStorage.getItem(CLayoutName));
{$ELSE}
var
  name: string;
begin
  name := TPath.Combine(TPath.GetTempPath, CLayoutName + '.json');
  if TFile.Exists(name) then
    Board.LoadLayoutFromFile(name);
{$ENDIF}
  ShowHiddenTiles;
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  Board.LoadLayoutFromJSON(FFirstLayout);
  ShowHiddenTiles;
end;

{ the button that shows a hidden tile again is named after its widget }
function TForm1.ShowButton(AIndex: Integer): TButton;
begin
  Result := FindComponent('Show' + Board.Tiles[AIndex].Control.Name + 'Button') as TButton;
end;

procedure TForm1.ShowHiddenTiles;
var
  I: Integer;
  hidden: Boolean;
begin
  hidden := False;
  for I := 0 to Board.Tiles.Count - 1 do
  begin
    ShowButton(I).Visible := not Board.Tiles[I].Visible;
    hidden := hidden or not Board.Tiles[I].Visible;
  end;
  HiddenLabel.Visible := hidden;
  FPage.FitBoards;
end;

procedure TForm1.ShowButtonClick(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to Board.Tiles.Count - 1 do
    if ShowButton(I) = Sender then
      Board.ShowTile(Board.Tiles[I]);
end;

procedure TForm1.BoardTileVisibleChanged(Sender: TObject; AItem: TTMSFNCDashboardBoardTile);
begin
  if Assigned(FPage) then
    ShowHiddenTiles;
end;

procedure TForm1.BoardLayoutChanged(Sender: TObject);
begin
  if Assigned(FPage) then
    FPage.FitBoards;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
