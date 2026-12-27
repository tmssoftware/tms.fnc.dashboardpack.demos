unit UDemoPage;

{ TMS FNC Dashboard Pack demos - the page every demo stands on

  The forms are designed in the form files; this unit gives their framework controls the colors of the theme in
  effect, so they match the FNC controls in Fluent Light and Dark. The Tag of a control says what it is:
    TLabel    0 text, 1 secondary text, 2 accent text
    TDemoBar  0 surface, 1 line, 2 window background, 3 button of a switch, 4 the selected one, 5 soft background
    TButton   0 normal, 1 primary (accent color)

  A demo creates one TDemoPage in its FormCreate. The page keeps every board that is aligned to the top of its scroll
  box as high as its tiles, and writes the Hint of a widget at the right of its tile header. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, Winapi.CommCtrl, Winapi.UxTheme, System.SysUtils, System.Types, System.Classes,
  System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme,
  VCL.TMSFNCDashboardBoard, VCL.TMSFNCWidgetGraphicsTypes;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Edit, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGraphicsTypes;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, Web, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls,
  WEBLib.ExtCtrls, WEBLib.ComCtrls, WEBLib.Grids,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCDashboardBoard, WEBLib.TMSFNCWidgetGraphicsTypes;
  {$ENDIF}

const
  CLightTheme = 'Fluent Light';
  CDarkTheme = 'Fluent Dark';
  CBandKinds: array[TTMSFNCWidgetBandKind] of string = ('Good', 'Warning', 'Bad', 'Custom');

type
  { the bars and the panels of a page: a rectangle or a layout on FMX, a panel on VCL and WEB }
  {$IFDEF FMX}
  TDemoBar = TRectangle;
  TDemoPanel = TLayout;
  TDemoScroll = TVertScrollBox;
  TDemoPixel = Single;
  {$ELSE}
  TDemoBar = TPanel;
  TDemoPanel = TPanel;
  TDemoScroll = TScrollBox;
  TDemoPixel = Integer;
  {$ENDIF}

  {$IFDEF VCL}
  { Windows draws these light, also in a dark window: here they take the colors of the theme }
  TButton = class(Vcl.StdCtrls.TButton)
  private
    procedure CNNotify(var AMessage: TWMNotify); message CN_NOTIFY;
  end;

  TCheckBox = class(Vcl.StdCtrls.TCheckBox)
  private
    procedure CNNotify(var AMessage: TWMNotify); message CN_NOTIFY;
  end;

  TTrackBar = class(Vcl.ComCtrls.TTrackBar)
  private
    procedure CNNotify(var AMessage: TWMNotifyTRB); message CN_NOTIFY;
  end;
  {$ENDIF}

  TDemoPage = class(TComponent)
  private
    FForm: TForm;
    FManager: TTMSFNCThemeManager;
    FAccent: TTMSFNCGraphicsColor;
    FNoteColor: TTMSFNCGraphicsColor;
    FOnThemeChanged: TNotifyEvent;
    procedure ThemeChanged(Sender: TObject);
    procedure RedrawPage;
    procedure BoardResize(Sender: TObject);
    procedure BoardAfterDrawTile(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
      ATile: TTMSFNCDashboardBoardTile);
    {$IFDEF VCL}
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);
    {$ENDIF}
    { the boards on the form: AFull only the ones that scroll }
    function BoardAt(AIndex: Integer; AFull: Boolean): TTMSFNCDashboardBoard;
    procedure FitToScreen;
  public
    { AAccent is the accent color of the demo as $RRGGBB }
    constructor Create(AForm: TForm; AManager: TTMSFNCThemeManager; AAccent: Cardinal); reintroduce;
    destructor Destroy; override;
    { gives every framework control on the form the colors of the theme again, after a Tag changed }
    procedure Paint;
    procedure ShowTheme(const AName: string);
    { from light to dark and back }
    procedure SwitchTheme;
    { makes the boards as high as their tiles, after tiles were moved, shown or hidden }
    procedure FitBoards;
    { selects one button of a switch }
    procedure Select(const AButtons: array of TDemoBar; ASelected: TDemoBar);
    { called after the colors changed, for what a demo colors itself }
    property OnThemeChanged: TNotifyEvent read FOnThemeChanged write FOnThemeChanged;
  end;

function DemoColor(AToken: TTMSFNCThemeToken): TTMSFNCGraphicsColor;
{ draws one row of a table. AColumns has a letter and a share of the width per column, such as L2R1P1: L left, R right,
  P a pill in APillColor. Row 0 is the header }
procedure DrawTableRow(AGraphics: TTMSFNCGraphics; AWidth, ARowHeight: Single; ARow: Integer;
  const ATexts: array of string; const AColumns: string; ASelected: Boolean; APillColor: TTMSFNCGraphicsColor);
{ makes a board as high as its tiles }
procedure FitHeight(ABoard: TTMSFNCDashboardBoard);
procedure SetText(ALabel: TLabel; const AValue: string); overload;
procedure SetText(AButton: TButton; const AValue: string); overload;
{ a table of bands with room for ARows rows, the header included }
procedure DrawBandTable(AGraphics: TTMSFNCGraphics; AWidth, AHeight: Single; ARows: Integer; ABands: TTMSFNCWidgetBands);
procedure RedrawBox(ABox: TPaintBox);
function IsChecked(ACheck: TCheckBox): Boolean;
procedure SetChecked(ACheck: TCheckBox; AValue: Boolean);
function TrackValue(ATrack: TTrackBar): Double;
procedure SetTrackValue(ATrack: TTrackBar; AValue: Double);

implementation

{ the color of a theme token, such as ttText, in the theme in effect }
function DemoColor(AToken: TTMSFNCThemeToken): TTMSFNCGraphicsColor;
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if Assigned(t) then
    Result := t[AToken]
  else
    Result := gcNull;
end;

procedure DrawTableRow(AGraphics: TTMSFNCGraphics; AWidth, ARowHeight: Single; ARow: Integer;
  const ATexts: array of string; const AColumns: string; ASelected: Boolean; APillColor: TTMSFNCGraphicsColor);
const
  CFontSize = {$IFDEF FMX}12{$ELSE}9{$ENDIF};
var
  I: Integer;
  row, cell: TRectF;
  unit1, x, pad, pill, middle: Single;
  align: TTMSFNCGraphicsTextAlign;
begin
  row := RectF(0, ARow * ARowHeight, AWidth, (ARow + 1) * ARowHeight);
  pad := ARowHeight / 4;
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Stroke.Kind := gskNone;
  AGraphics.Fill.Color := DemoColor(ttSurface);
  if ASelected then
    AGraphics.Fill.Color := DemoColor(ttSelectionInactive);
  AGraphics.DrawRectangle(row);
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Stroke.Width := 1;
  AGraphics.Stroke.Color := DemoColor(ttDivider);
  AGraphics.DrawLine(PointF(row.Left, row.Bottom - 1), PointF(row.Right, row.Bottom - 1));
  AGraphics.Font.Name := 'Segoe UI';
  AGraphics.Font.Size := CFontSize;
  unit1 := 0;
  for I := 0 to High(ATexts) do
    unit1 := unit1 + StrToInt(AColumns[I * 2 + 2]);
  unit1 := AWidth / unit1;
  x := 0;
  for I := 0 to High(ATexts) do
  begin
    cell := RectF(x + pad, row.Top, x + unit1 * StrToInt(AColumns[I * 2 + 2]) - pad, row.Bottom);
    x := cell.Right + pad;
    AGraphics.Font.Color := DemoColor(ttText);
    if ARow = 0 then
      AGraphics.Font.Color := DemoColor(ttTextSecondary);
    align := gtaLeading;
    if AColumns[I * 2 + 1] = 'R' then
      align := gtaTrailing
    else if (AColumns[I * 2 + 1] = 'P') and (ARow > 0) and (ATexts[I] <> '') then
    begin
      AGraphics.Font.Color := APillColor;
      AGraphics.Stroke.Color := APillColor;
      AGraphics.Fill.Kind := gfkNone;
      cell.Right := cell.Left + AGraphics.CalculateTextWidth(ATexts[I]) + pad * 2;
      middle := (cell.Top + cell.Bottom) / 2;
      pill := Min(ARowHeight * 0.6, AGraphics.CalculateTextHeight(ATexts[I]) * 1.4) / 2;
      AGraphics.DrawRoundRectangle(RectF(cell.Left, middle - pill, cell.Right, middle + pill), pill);
      align := gtaCenter;
    end;
    AGraphics.DrawText(cell, ATexts[I], False, align, gtaCenter);
  end;
end;

procedure DrawBandTable(AGraphics: TTMSFNCGraphics; AWidth, AHeight: Single; ARows: Integer; ABands: TTMSFNCWidgetBands);
const
  CColumns = 'R1R1P2L2';
var
  I: Integer;
  band: TTMSFNCWidgetBand;
begin
  DrawTableRow(AGraphics, AWidth, AHeight / ARows, 0, ['From', 'To', 'Kind', 'Text'], CColumns, False, gcNull);
  for I := 0 to Min(ABands.Items.Count, ARows - 1) - 1 do
  begin
    band := ABands.Items[I];
    DrawTableRow(AGraphics, AWidth, AHeight / ARows, I + 1, [Format('%g', [band.StartValue]),
      Format('%g', [band.EndValue]), CBandKinds[band.Kind], band.Text], CColumns, False,
      ABands.ColorAt((band.StartValue + band.EndValue) / 2, DemoColor(ttText)));
  end;
end;

procedure FitHeight(ABoard: TTMSFNCDashboardBoard);
var
  I: Integer;
  r: TRectF;
  top, bottom: Single;
begin
  top := ABoard.Height;
  bottom := 0;
  for I := 0 to ABoard.Tiles.Count - 1 do
    if ABoard.Tiles[I].Visible then
    begin
      r := ABoard.TileRect(ABoard.Tiles[I]);
      top := Min(top, r.Top);
      bottom := Max(bottom, r.Bottom);
    end;
  if bottom > 0 then
    ABoard.Height := Round(bottom + top);
end;

procedure SetText(ALabel: TLabel; const AValue: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AValue;
  {$ELSE}
  ALabel.Caption := AValue;
  {$ENDIF}
end;

procedure SetText(AButton: TButton; const AValue: string);
begin
  {$IFDEF FMX}
  AButton.Text := AValue;
  {$ELSE}
  AButton.Caption := AValue;
  {$ENDIF}
end;

procedure RedrawBox(ABox: TPaintBox);
begin
  ABox.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
end;

function IsChecked(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

procedure SetChecked(ACheck: TCheckBox; AValue: Boolean);
begin
  ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := AValue;
end;

function TrackValue(ATrack: TTrackBar): Double;
begin
  Result := ATrack.{$IFDEF FMX}Value{$ELSE}Position{$ENDIF};
end;

procedure SetTrackValue(ATrack: TTrackBar; AValue: Double);
begin
  {$IFDEF FMX}
  ATrack.Value := AValue;
  {$ELSE}
  ATrack.Position := Round(AValue);
  {$ENDIF}
end;

{ the colors of each kind of control }

procedure PaintLabel(ALabel: TLabel);
const
  CTokens: array[0..2] of TTMSFNCThemeToken = (ttText, ttTextSecondary, ttAccentText);
var
  c: TTMSFNCGraphicsColor;
begin
  c := DemoColor(CTokens[EnsureRange(ALabel.Tag, 0, 2)]);
  {$IFDEF FMX}
  ALabel.TextSettings.FontColor := c;
  {$ELSE}
  ALabel.Font.Color := c;
  {$ENDIF}
end;

procedure PaintBar(ABar: TDemoBar);
const
  CTokens: array[0..5] of TTMSFNCThemeToken = (ttSurface, ttDivider, ttWindowBackground, ttHover, ttAccent, ttHover);
var
  c: TTMSFNCGraphicsColor;
begin
  c := DemoColor(CTokens[EnsureRange(ABar.Tag, 0, 5)]);
  {$IFDEF FMX}
  ABar.Fill.Color := c;
  // the text of a button of a switch
  if (ABar.Tag in [3, 4]) and (ABar.ControlsCount > 0) and (ABar.Controls[0] is TLabel) then
  begin
    if ABar.Tag = 4 then
      TLabel(ABar.Controls[0]).TextSettings.FontColor := DemoColor(ttTextOnAccent)
    else
      TLabel(ABar.Controls[0]).TextSettings.FontColor := DemoColor(ttText);
  end;
  {$ELSE}
  {$IFDEF VCL}
  // a VCL panel shows its color without the bevel and the parent background (the WEB form file has neither)
  ABar.BevelOuter := bvNone;
  ABar.ParentBackground := False;
  {$ENDIF}
  ABar.Color := c;
  if ABar.Tag = 4 then
    ABar.Font.Color := DemoColor(ttTextOnAccent)
  else
    ABar.Font.Color := DemoColor(ttText);
  {$ENDIF}
end;

{$IFDEF VCL}
procedure DrawFrame(ADC: HDC; const ARect: TRect; AFill, ABorder: TColor; ARounding: Single);
var
  c: TCanvas;
  g: TTMSFNCGraphics;
begin
  c := TCanvas.Create;
  try
    c.Handle := ADC;
    g := TTMSFNCGraphics.Create(c);
    try
      g.Fill.Kind := gfkSolid;
      g.Fill.Color := AFill;
      g.Stroke.Kind := gskSolid;
      g.Stroke.Color := ABorder;
      g.DrawRoundRectangle(RectF(ARect.Left, ARect.Top, ARect.Right - 1, ARect.Bottom - 1), ARounding);
    finally
      g.Free;
    end;
    c.Handle := 0;
  finally
    c.Free;
  end;
end;

procedure DrawCaption(ADC: HDC; ARect: TRect; const AText: string; AFont: TFont; AColor: TColor; AFlags: Cardinal);
begin
  SelectObject(ADC, AFont.Handle);
  SetBkMode(ADC, TRANSPARENT);
  SetTextColor(ADC, ColorToRGB(AColor));
  DrawText(ADC, PChar(AText), Length(AText), ARect, AFlags or DT_VCENTER or DT_SINGLELINE);
end;

procedure FillColor(ADC: HDC; const ARect: TRect; AColor: TColor);
var
  brush: HBRUSH;
begin
  brush := CreateSolidBrush(ColorToRGB(AColor));
  FillRect(ADC, ARect, brush);
  DeleteObject(brush);
end;

{ the color behind a control: the bar or panel it stands on }
function BackColor(AControl: TControl): TColor;
var
  p: TWinControl;
begin
  p := AControl.Parent;
  while (p <> nil) and not (p is TPanel) and not (p is TScrollBox) and not (p is TTMSFNCDashboardBoard) do
    p := p.Parent;
  if p is TPanel then
    Result := TPanel(p).Color
  else if p is TTMSFNCDashboardBoard then
    Result := DemoColor(ttSurface)
  else
    Result := DemoColor(ttWindowBackground);
end;

{ TButton }

procedure TButton.CNNotify(var AMessage: TWMNotify);
var
  info: PNMCustomDraw;
  fill, border, text: TColor;
begin
  info := PNMCustomDraw(AMessage.NMHdr);
  if (AMessage.NMHdr.code <> NM_CUSTOMDRAW) or (info.dwDrawStage <> CDDS_PREPAINT) then
  begin
    inherited;
    Exit;
  end;
  text := DemoColor(ttText);
  border := DemoColor(ttBorder);
  fill := DemoColor(ttSurface);
  if Tag = 1 then
  begin
    text := DemoColor(ttTextOnAccent);
    fill := DemoColor(ttAccent);
    border := fill;
  end
  else if info.uItemState and (CDIS_HOT or CDIS_SELECTED) <> 0 then
    fill := DemoColor(ttHover);
  if not Enabled then
    text := DemoColor(ttTextSecondary)
  else if (info.uItemState and CDIS_FOCUS <> 0) and (Tag <> 1) then
    border := DemoColor(ttAccent);
  FillColor(info.hdc, info.rc, BackColor(Self));
  DrawFrame(info.hdc, info.rc, fill, border, 4);
  DrawCaption(info.hdc, info.rc, Caption, Font, text, DT_CENTER);
  AMessage.Result := CDRF_SKIPDEFAULT;
end;

{ TCheckBox }

procedure TCheckBox.CNNotify(var AMessage: TWMNotify);
var
  info: PNMCustomDraw;
  box, text: TRect;
  size: Integer;
  pen: HPEN;
  old: HGDIOBJ;
begin
  info := PNMCustomDraw(AMessage.NMHdr);
  if (AMessage.NMHdr.code <> NM_CUSTOMDRAW) or (info.dwDrawStage <> CDDS_PREPAINT) then
  begin
    inherited;
    Exit;
  end;
  FillColor(info.hdc, info.rc, BackColor(Self));
  size := MulDiv(Abs(Font.Height), 5, 4);
  box := Rect(1, (Height - size) div 2, 1 + size, (Height - size) div 2 + size);
  if Checked then
  begin
    DrawFrame(info.hdc, box, DemoColor(ttAccent), DemoColor(ttAccent), 3);
    pen := CreatePen(PS_SOLID, Max(2, size div 8), ColorToRGB(DemoColor(ttTextOnAccent)));
    old := SelectObject(info.hdc, pen);
    MoveToEx(info.hdc, box.Left + size div 4, box.Top + size div 2, nil);
    LineTo(info.hdc, box.Left + size * 7 div 16, box.Top + size * 11 div 16);
    LineTo(info.hdc, box.Left + size * 3 div 4, box.Top + size * 5 div 16);
    SelectObject(info.hdc, old);
    DeleteObject(pen);
  end
  else
    DrawFrame(info.hdc, box, DemoColor(ttSurface), DemoColor(ttTextSecondary), 3);
  text := Rect(box.Right + size div 2, 0, Width, Height);
  DrawCaption(info.hdc, text, Caption, Font, DemoColor(ttText), DT_LEFT);
  if info.uItemState and CDIS_FOCUS <> 0 then
  begin
    InflateRect(text, 0, -2);
    DrawFocusRect(info.hdc, text);
  end;
  AMessage.Result := CDRF_SKIPDEFAULT;
end;

{ TTrackBar }

{ the channel is the track, filled up to the thumb; the thumb is a dot in the accent color }
procedure TTrackBar.CNNotify(var AMessage: TWMNotifyTRB);
var
  info: PNMCustomDraw;
  thumb, fill: TRect;
begin
  info := AMessage.NMCustomDraw;
  if (AMessage.NMHdr.code <> NM_CUSTOMDRAW) or (info.dwDrawStage <> CDDS_ITEMPREPAINT) or
    not ((info.dwItemSpec = TBCD_CHANNEL) or (info.dwItemSpec = TBCD_THUMB)) then
  begin
    inherited;
    Exit;
  end;
  if info.dwItemSpec = TBCD_CHANNEL then
  begin
    SendMessage(Handle, TBM_GETTHUMBRECT, 0, LPARAM(@thumb));
    fill := info.rc;
    fill.Right := (thumb.Left + thumb.Right) div 2;
    FillColor(info.hdc, info.rc, DemoColor(ttTrack));
    FillColor(info.hdc, fill, DemoColor(ttAccent));
  end
  else
  begin
    thumb := info.rc;
    thumb.Inflate(0, (thumb.Width - thumb.Height) div 2);
    DrawFrame(info.hdc, thumb, DemoColor(ttAccent), DemoColor(ttSurface), thumb.Width / 2);
  end;
  AMessage.Result := CDRF_SKIPDEFAULT;
end;

procedure PaintInput(AControl: TWinControl; const AClassName: string);
begin
  if TTMSFNCTheme.Resolve(TTMSFNCTheme.Current).Mode = tmDark then
    SetWindowTheme(AControl.Handle, PChar(AClassName), nil)
  else
    SetWindowTheme(AControl.Handle, nil, nil);
end;
{$ENDIF}

{$IFDEF FMX}
{ a button gets a face in the colors of the theme in place of the background of the platform style: always for the
  primary button; for the others where the theme does not recolor the platform style (it does so on Windows) }
procedure PaintButton(AButton: TButton);
var
  bg: TFmxObject;
  face: TRectangle;
begin
  {$IFDEF MSWINDOWS}
  if AButton.Tag <> 1 then
    Exit;
  {$ENDIF}
  AButton.ApplyStyleLookup;
  if not AButton.FindStyleResource<TRectangle>('demoface', face) then
  begin
    bg := AButton.FindStyleResource('background');
    if not (bg is TControl) or not Assigned(bg.Parent) then
      Exit;
    face := TRectangle.Create(nil);
    face.StyleName := 'demoface';
    face.Align := TAlignLayout.Contents;
    face.HitTest := False;
    face.XRadius := 4;
    face.YRadius := 4;
    bg.Parent.InsertObject(bg.Index, face);
    TControl(bg).Visible := False;
  end;
  AButton.StyledSettings := AButton.StyledSettings - [TStyledSetting.FontColor];
  if AButton.Tag = 1 then
  begin
    face.Fill.Color := DemoColor(ttAccent);
    face.Stroke.Color := DemoColor(ttAccent);
    AButton.TextSettings.FontColor := DemoColor(ttTextOnAccent);
  end
  else
  begin
    face.Fill.Color := DemoColor(ttSurface);
    face.Stroke.Color := DemoColor(ttBorder);
    AButton.TextSettings.FontColor := DemoColor(ttText);
  end;
end;
{$ENDIF}

{ TDemoPage }

constructor TDemoPage.Create(AForm: TForm; AManager: TTMSFNCThemeManager; AAccent: Cardinal);
var
  I: Integer;
begin
  inherited Create(AForm);
  FForm := AForm;
  FManager := AManager;
  FAccent := MakeGraphicsColor(Byte(AAccent shr 16), Byte(AAccent shr 8), Byte(AAccent));
  TTMSFNCTheme.SetThemeAccent(CLightTheme, FAccent);
  for I := 0 to FForm.ComponentCount - 1 do
  begin
    if Assigned(BoardAt(I, False)) then
      BoardAt(I, False).OnAfterDrawTile := {$IFDEF WEBLIB}@{$ENDIF}BoardAfterDrawTile;
    if Assigned(BoardAt(I, True)) and not Assigned(BoardAt(I, True).OnResize) then
      BoardAt(I, True).OnResize := {$IFDEF WEBLIB}@{$ENDIF}BoardResize;
  end;
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(Self);
  FitToScreen;
  {$IFDEF VCL}
  FForm.OnMouseWheel := FormMouseWheel;
  {$ENDIF}
end;

destructor TDemoPage.Destroy;
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  inherited;
end;

procedure TDemoPage.ThemeChanged(Sender: TObject);
begin
  // the theme manager also reports when it goes with the form
  if csDestroying in FForm.ComponentState then
    Exit;
  Paint;
  if Assigned(FOnThemeChanged) then
    FOnThemeChanged(Self);
  RedrawPage;
  FitBoards;
end;

{ what is drawn by code, the tables and the notes of the tiles, takes the new colors too }
procedure TDemoPage.RedrawPage;
var
  I: Integer;
begin
  for I := 0 to FForm.ComponentCount - 1 do
  begin
    if FForm.Components[I] is TPaintBox then
      RedrawBox(TPaintBox(FForm.Components[I]));
    if Assigned(BoardAt(I, False)) then
      BoardAt(I, False).Invalidate;
  end;
end;

procedure TDemoPage.Paint;
var
  I: Integer;
  c: TComponent;
begin
  FNoteColor := DemoColor(ttTextSecondary);
  {$IFDEF FMX}
  FForm.Fill.Kind := TBrushKind.Solid;
  FForm.Fill.Color := DemoColor(ttWindowBackground);
  {$ELSE}
  FForm.Color := DemoColor(ttWindowBackground);
  {$ENDIF}
  // the bars last: a label on a switch button takes its color from the button
  for I := 0 to FForm.ComponentCount - 1 do
  begin
    c := FForm.Components[I];
    if c is TLabel then
      PaintLabel(TLabel(c))
    {$IFNDEF FMX}
    else if c is TDemoScroll then
      TDemoScroll(c).Color := DemoColor(ttWindowBackground)
    {$ENDIF}
    {$IFDEF FMX}
    else if c is TButton then
      PaintButton(TButton(c))
    {$ENDIF}
    {$IFDEF VCL}
    else if (c is TButton) or (c is TCheckBox) then
      TWinControl(c).Invalidate
    else if c is TTrackBar then
    begin
      TTrackBar(c).TickStyle := tsNone;
      TTrackBar(c).ShowSelRange := False;
      // the trackbar keeps the channel it drew: a changed style makes it draw again
      PaintInput(TTrackBar(c), 'DarkMode_Explorer');
    end
    else if c is TCustomEdit then
    begin
      TEdit(c).Color := DemoColor(ttSurface);
      TEdit(c).Font.Color := DemoColor(ttText);
      PaintInput(TWinControl(c), 'DarkMode_CFD');
    end
    else if c is TComboBox then
    begin
      TComboBox(c).Color := DemoColor(ttSurface);
      TComboBox(c).Font.Color := DemoColor(ttText);
      PaintInput(TWinControl(c), 'DarkMode_CFD');
    end
    {$ENDIF}
    {$IFDEF WEBLIB}
    else if c is TButton then
    begin
      if c.Tag = 1 then
        TTMSFNCTheme.ThemeElement(TControl(c), tekPrimaryButton)
      else
        TTMSFNCTheme.ThemeElement(TControl(c), tekButton);
    end
    else if (c is TCustomEdit) or (c is TComboBox) then
      TTMSFNCTheme.ThemeElement(TControl(c), tekInput)
    else if c is TCheckBox then
      TCheckBox(c).Font.Color := DemoColor(ttText)
    {$ENDIF};
    {$IFDEF WEBLIB}
    if (c is TCheckBox) or (c is TTrackBar) then
      TControl(c).ElementHandle['style'] := string(TControl(c).ElementHandle['style']) + ';accent-color:' +
        ColorToHtml(DemoColor(ttAccent));
    {$ENDIF}
  end;
  for I := 0 to FForm.ComponentCount - 1 do
    if FForm.Components[I] is TDemoBar then
      PaintBar(TDemoBar(FForm.Components[I]));
end;

procedure TDemoPage.ShowTheme(const AName: string);
begin
  FManager.Theme := AName;
  // the two modes of a theme share one accent: a lighter one stands out on a dark page
  if AName = CDarkTheme then
    TTMSFNCTheme.SetThemeAccent(CLightTheme, TTMSFNCGraphics.MixColor(FAccent, gcWhite, 40))
  else
    TTMSFNCTheme.SetThemeAccent(CLightTheme, FAccent);
end;

procedure TDemoPage.SwitchTheme;
begin
  if FManager.Theme = CDarkTheme then
    ShowTheme(CLightTheme)
  else
    ShowTheme(CDarkTheme);
end;

procedure TDemoPage.Select(const AButtons: array of TDemoBar; ASelected: TDemoBar);
var
  I: Integer;
begin
  for I := 0 to High(AButtons) do
  begin
    if AButtons[I] = ASelected then
      AButtons[I].Tag := 4
    else
      AButtons[I].Tag := 3;
    PaintBar(AButtons[I]);
  end;
end;

function TDemoPage.BoardAt(AIndex: Integer; AFull: Boolean): TTMSFNCDashboardBoard;
begin
  Result := nil;
  if FForm.Components[AIndex] is TTMSFNCDashboardBoard then
    Result := TTMSFNCDashboardBoard(FForm.Components[AIndex]);
  if Assigned(Result) and AFull and (Result.Align <> {$IFDEF FMX}TAlignLayout.Top{$ELSE}alTop{$ENDIF}) then
    Result := nil;
end;

procedure TDemoPage.FitBoards;
var
  I: Integer;
begin
  for I := 0 to FForm.ComponentCount - 1 do
  begin
    if Assigned(BoardAt(I, True)) then
      FitHeight(BoardAt(I, True));
    {$IFDEF WEBLIB}
    // a board is as wide as its scroll box: only the height scrolls
    if FForm.Components[I] is TDemoScroll then
      TJSHTMLElement(TDemoScroll(FForm.Components[I]).ElementHandle).style.setProperty('overflow-x', 'hidden');
    {$ENDIF}
  end;
end;

{ a new width can start or end a breakpoint: the board lays the tiles out for it before it is fitted }
procedure TDemoPage.BoardResize(Sender: TObject);
begin
  TTMSFNCDashboardBoard(Sender).ArrangeTiles;
  FitHeight(TTMSFNCDashboardBoard(Sender));
end;

{ the note of a tile at the right of its header: the Hint of its widget, while there is room for it }
procedure TDemoPage.BoardAfterDrawTile(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
  ATile: TTMSFNCDashboardBoardTile);
var
  board: TTMSFNCDashboardBoard;
  p: Integer;
  r: TRectF;
  title: Single;
begin
  board := TTMSFNCDashboardBoard(Sender);
  if not Assigned(ATile.Control) or (ATile.Control.Hint = '') or board.EditMode then
    Exit;
  p := board.ScalePaintValue(board.Appearance.TilePadding);
  r := RectF(ARect.Left + p, ARect.Top + p, ARect.Right - p,
    ARect.Top + p + board.ScalePaintValue(board.Appearance.HeaderHeight));
  AGraphics.Font.Assign(board.Appearance.HeaderFont);
  title := AGraphics.CalculateTextWidth(ATile.Title);
  AGraphics.Font.Size := AGraphics.Font.Size - 1;
  AGraphics.Font.Style := [];
  if title + p + AGraphics.CalculateTextWidth(ATile.Control.Hint) > r.Right - r.Left then
    Exit;
  AGraphics.Font.Color := FNoteColor;
  AGraphics.DrawText(r, ATile.Control.Hint, False, gtaTrailing, gtaCenter);
end;

procedure TDemoPage.FitToScreen;
begin
  {$IFNDEF WEBLIB}
  if (FForm.Width > Screen.WorkAreaWidth) or (FForm.Height > Screen.WorkAreaHeight) then
    FForm.SetBounds(Round(Screen.WorkAreaLeft), Round(Screen.WorkAreaTop),
      Min(FForm.Width, Round(Screen.WorkAreaWidth)), Min(FForm.Height, Round(Screen.WorkAreaHeight)));
  {$ENDIF}
end;

{$IFDEF VCL}
{ a VCL scroll box does not scroll with the mouse wheel by itself }
procedure TDemoPage.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
var
  c: TWinControl;
begin
  c := FindVCLWindow(MousePos);
  while Assigned(c) and not (c is TScrollBox) do
    c := c.Parent;
  if not Assigned(c) then
    Exit;
  TScrollBox(c).VertScrollBar.Position := TScrollBox(c).VertScrollBar.Position - WheelDelta;
  Handled := True;
end;
{$ENDIF}

end.
