object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Ranges and Bands'
  ClientHeight = 690
  ClientWidth = 1280
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 17
  object Header: TPanel
    Align = alTop
    Left = 0
    Top = 0
    Width = 1280
    Height = 56
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 0
    object TitleLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 20
      Top = 0
      Width = 160
      Height = 56
      Caption = 'Ranges and bands'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object HeaderTools: TPanel
      Align = alRight
      Left = 1152
      Top = 0
      Width = 128
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 12
        Top = 0
        Width = 96
        Height = 32
        TabOrder = 0
        Caption = 'Light / dark'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = ThemeButtonClick
      end
    end
  end
  object HeaderLine: TPanel
    Align = alTop
    Left = 0
    Top = 56
    Width = 1280
    Height = 1
    Tag = 1
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 1
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 640
    BorderStyle = bsNone
    TabOrder = 2
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 640
      TabOrder = 0
      Tiles = <
        item
          Control = BandsPanel
          ColSpan = 6
          RowSpan = 1
          Title = 'Bands'
        end
        item
          Control = ValuePanel
          Column = 6
          ColSpan = 6
          RowSpan = 1
          Title = 'Value'
        end
        item
          Control = Dial
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Gauge'
        end
        item
          Control = Linear
          Column = 3
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Linear gauge'
        end
        item
          Control = Bullet
          Column = 6
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Bullet graph'
        end
        item
          Control = Light
          Column = 9
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Status light'
        end>
      Columns = 12
      RowHeight = 280
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 6
        end>
      object BandsPanel: TPanel
        Left = 0
        Top = 0
        Width = 580
        Height = 230
        Hint = 'one list, used by every widget below'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object BandsBox: TPaintBox
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 580
          Height = 170
          OnPaint = BandsBoxPaint
        end
        object BandsRow: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 10
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 180
          Width = 580
          Height = 32
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object EditButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 0
            Width = 110
            Height = 32
            Tag = 1
            TabOrder = 0
            Caption = 'Edit bands...'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = EditButtonClick
          end
          object ResetButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 118
            Top = 0
            Width = 80
            Height = 32
            TabOrder = 1
            Caption = 'Reset'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = ResetButtonClick
          end
        end
      end
      object ValuePanel: TPanel
        Left = 0
        Top = 0
        Width = 580
        Height = 230
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 1
        object ValueLabel: TLabel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 30
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 30
          Width = 580
          Height = 18
          Tag = 1
          Caption = '72, in the band High'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object ValueBar: TTrackBar
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 54
          Width = 580
          Height = 28
          TabOrder = 0
          Min = 0
          Max = 100
          Position = 72
          OnChange = ValueBarChange
        end
        object BandLabel: TLabel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 24
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 106
          Width = 580
          Height = 48
          Caption = '72 High'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -30
          Font.Name = 'Segoe UI Semibold'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
      end
      object Dial: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 2
        Value = 72.000000000000000000
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
            Text = 'Normal'
          end
          item
            StartValue = 60.000000000000000000
            EndValue = 80.000000000000000000
            Kind = wbkWarning
            Text = 'High'
          end
          item
            StartValue = 80.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
            Text = 'Too high'
          end>
      end
      object Linear: TTMSFNCWidgetLinearGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 3
        Kind = lgkColumn
        Orientation = wsoHorizontal
        Value = 72.000000000000000000
        Border.Kind = gskNone
      end
      object Bullet: TTMSFNCWidgetBulletGraph
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 4
        Title = 'Value'
        Value = 72.000000000000000000
        Target = 80.000000000000000000
        Border.Kind = gskNone
      end
      object Light: TTMSFNCWidgetStatusLight
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 5
        Stroke.Kind = gskNone
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 630
  end
  object BandsEditor: TTMSFNCWidgetBandsEditor
    Left = 130
    Top = 630
  end
end
