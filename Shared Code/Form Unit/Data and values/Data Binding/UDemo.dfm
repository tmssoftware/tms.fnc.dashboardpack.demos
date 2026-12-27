object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Data Binding'
  ClientHeight = 697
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
      Width = 120
      Height = 56
      Caption = 'Data binding'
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
  object Side: TPanel
    Align = alLeft
    Left = 0
    Top = 57
    Width = 380
    Height = 640
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object SideLine: TPanel
      Align = alRight
      Left = 379
      Top = 0
      Width = 1
      Height = 640
      Tag = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
    end
    object SidePanel: TPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 379
      Height = 640
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object DataLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 18
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 18
        Width = 343
        Height = 20
        Caption = 'Data set'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object DataBox: TPaintBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 8
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 46
        Width = 343
        Height = 364
        OnPaint = DataBoxPaint
        OnMouseDown = DataBoxMouseDown
      end
      object EditRow: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 14
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 424
        Width = 343
        Height = 28
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object ValueLabel: TLabel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 44
          Height = 28
          Tag = 1
          Caption = 'Value'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object ValueEdit: TEdit
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 52
          Top = 0
          Width = 92
          Height = 28
          TabOrder = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Text = ''
          OnChange = NumberEditChange
        end
        object TargetLabel: TLabel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 152
          Top = 0
          Width = 48
          Height = 28
          Tag = 1
          Caption = 'Target'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object TargetEdit: TEdit
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 208
          Top = 0
          Width = 92
          Height = 28
          TabOrder = 1
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Text = ''
          OnChange = NumberEditChange
        end
      end
      object ButtonRow: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 14
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 466
        Width = 343
        Height = 32
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 1
        object PreviousButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 90
          Height = 32
          TabOrder = 0
          Caption = 'Previous'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          OnClick = PreviousButtonClick
        end
        object NextButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 98
          Top = 0
          Width = 70
          Height = 32
          TabOrder = 1
          Caption = 'Next'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          OnClick = NextButtonClick
        end
        object AddButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 176
          Top = 0
          Width = 96
          Height = 32
          Tag = 1
          TabOrder = 2
          Caption = 'Add a row'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          OnClick = AddButtonClick
        end
      end
    end
  end
  object HintBar: TPanel
    Align = alTop
    Left = 380
    Top = 57
    Width = 900
    Height = 36
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 3
    object HintLabel: TLabel
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 12
      Margins.Right = 20
      Margins.Bottom = 0
      Left = 20
      Top = 12
      Width = 860
      Height = 24
      Tag = 1
      Caption = 'Every widget reads the same data set and follows the current row.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 900
    Height = 600
    BorderStyle = bsNone
    TabOrder = 4
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 900
      Height = 600
      TabOrder = 0
      Tiles = <
        item
          Control = Dial
          ColSpan = 1
          RowSpan = 1
          Title = 'Gauge'
        end
        item
          Control = Bullet
          Column = 1
          ColSpan = 1
          RowSpan = 1
          Title = 'Bullet graph'
        end
        item
          Control = Spark
          Row = 1
          ColSpan = 2
          RowSpan = 1
          Title = 'Sparkline'
        end>
      Columns = 2
      RowHeight = 270
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 520
          Columns = 1
        end>
      object Dial: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'current row, Value'
        TabOrder = 0
        MaximumValue = 700.000000000000000000
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 400.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 400.000000000000000000
            EndValue = 480.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 480.000000000000000000
            EndValue = 700.000000000000000000
            Kind = wbkGood
          end>
      end
      object Bullet: TTMSFNCWidgetBulletGraph
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'current row, Value and Target'
        TabOrder = 1
        Title = 'Value and target'
        Maximum = 700.000000000000000000
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object Spark: TTMSFNCWidgetSparkline
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'all rows, Value'
        TabOrder = 2
        Appearance.Kind = spkBars
        Border.Kind = gskNone
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 637
  end
  object Binder: TTMSFNCDataBinder
    Left = 130
    Top = 637
  end
end
