object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Dashboard Board'
  ClientHeight = 657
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
      Width = 150
      Height = 56
      Caption = 'Dashboard board'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object ModeSwitch: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 190
      Top = 0
      Width = 128
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object ModeEditButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 0
        Top = 0
        Width = 64
        Height = 32
        Tag = 4
        BorderStyle = bsNone
        Caption = 'Edit'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = ModeButtonClick
      end
      object ModeUseButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 64
        Top = 0
        Width = 64
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Use'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = ModeButtonClick
      end
    end
    object HeaderTools: TPanel
      Align = alRight
      Left = 846
      Top = 0
      Width = 434
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object SaveButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 12
        Top = 0
        Width = 100
        Height = 32
        TabOrder = 0
        Caption = 'Save layout'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = SaveButtonClick
      end
      object LoadButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 124
        Top = 0
        Width = 100
        Height = 32
        TabOrder = 1
        Caption = 'Load layout'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = LoadButtonClick
      end
      object ResetButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 236
        Top = 0
        Width = 70
        Height = 32
        TabOrder = 2
        Caption = 'Reset'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = ResetButtonClick
      end
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 318
        Top = 0
        Width = 96
        Height = 32
        TabOrder = 3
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
  object HintBar: TPanel
    Align = alTop
    Left = 0
    Top = 57
    Width = 1280
    Height = 36
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object HintLabel: TLabel
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 12
      Margins.Right = 20
      Margins.Bottom = 0
      Left = 20
      Top = 12
      Width = 1240
      Height = 24
      Tag = 1
      Caption = 'Drag a tile to move it, pull its corner to resize it, or hide it.'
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
  object HiddenBar: TPanel
    Align = alBottom
    Left = 0
    Top = 600
    Width = 1280
    Height = 56
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 3
    object HiddenLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 20
      Top = 0
      Width = 90
      Height = 32
      Caption = 'Hidden tiles'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object ShowTrendButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 118
      Top = 0
      Width = 110
      Height = 32
      Visible = False
      TabOrder = 0
      Caption = '+ Trend'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ShowButtonClick
    end
    object ShowSparkButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 236
      Top = 0
      Width = 110
      Height = 32
      Visible = False
      TabOrder = 1
      Caption = '+ Sparkline'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ShowButtonClick
    end
    object ShowDialButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 354
      Top = 0
      Width = 110
      Height = 32
      Visible = False
      TabOrder = 2
      Caption = '+ Gauge'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ShowButtonClick
    end
    object ShowFunnelButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 472
      Top = 0
      Width = 110
      Height = 32
      Visible = False
      TabOrder = 3
      Caption = '+ Distribution'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ShowButtonClick
    end
    object ShowStripButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 590
      Top = 0
      Width = 110
      Height = 32
      Visible = False
      TabOrder = 4
      Caption = '+ Status strip'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ShowButtonClick
    end
    object ShowRingButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 708
      Top = 0
      Width = 110
      Height = 32
      Visible = False
      TabOrder = 5
      Caption = '+ Progress'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ShowButtonClick
    end
    object ShowLedsButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 826
      Top = 0
      Width = 110
      Height = 32
      TabOrder = 6
      Caption = '+ LED bar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ShowButtonClick
    end
    object ShowCardButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 944
      Top = 0
      Width = 110
      Height = 32
      TabOrder = 7
      Caption = '+ KPI card'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ShowButtonClick
    end
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 500
    BorderStyle = bsNone
    TabOrder = 4
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 500
      TabOrder = 0
      Tiles = <
        item
          Control = Trend
          ColSpan = 3
          RowSpan = 1
          Title = 'Trend'
        end
        item
          Control = Spark
          Column = 3
          ColSpan = 6
          RowSpan = 1
          Title = 'Sparkline'
        end
        item
          Control = Dial
          Column = 9
          ColSpan = 3
          RowSpan = 1
          Title = 'Gauge'
        end
        item
          Control = Funnel
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Distribution'
        end
        item
          Control = Strip
          Column = 4
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Status strip'
        end
        item
          Control = Ring
          Column = 8
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Progress'
        end
        item
          Control = Leds
          Row = 2
          ColSpan = 6
          RowSpan = 1
          Title = 'LED bar'
          Visible = False
        end
        item
          Control = Card
          Column = 6
          Row = 2
          ColSpan = 6
          RowSpan = 1
          Title = 'KPI card'
          Visible = False
        end>
      Columns = 12
      RowHeight = 220
      Margin = 20
      EditMode = True
      Breakpoints = <
        item
          MaxWidth = 700
          Columns = 6
        end>
      OnTileVisibleChanged = BoardTileVisibleChanged
      OnLayoutChanged = BoardLayoutChanged
      object Trend: TTMSFNCWidgetTrendIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 0
        Value = 1284.000000000000000000
        ValueFormat = '%.0n'
        DescriptionText = '+4.2 % vs last week'
        Values = <
          item
            Value = 900.000000000000000000
          end
          item
            Value = 960.000000000000000000
          end
          item
            Value = 940.000000000000000000
          end
          item
            Value = 1010.000000000000000000
          end
          item
            Value = 1000.000000000000000000
          end
          item
            Value = 1080.000000000000000000
          end
          item
            Value = 1060.000000000000000000
          end
          item
            Value = 1130.000000000000000000
          end
          item
            Value = 1120.000000000000000000
          end
          item
            Value = 1190.000000000000000000
          end
          item
            Value = 1180.000000000000000000
          end
          item
            Value = 1284.000000000000000000
          end>
        Border.Kind = gskNone
      end
      object Spark: TTMSFNCWidgetSparkline
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 1
        Appearance.Kind = spkBars
        Values = <
          item
            Value = 34.000000000000000000
          end
          item
            Value = 42.000000000000000000
          end
          item
            Value = 31.000000000000000000
          end
          item
            Value = 48.000000000000000000
          end
          item
            Value = 55.000000000000000000
          end
          item
            Value = 51.000000000000000000
          end
          item
            Value = 26.000000000000000000
          end
          item
            Value = 37.000000000000000000
          end
          item
            Value = 48.000000000000000000
          end
          item
            Value = 52.000000000000000000
          end
          item
            Value = 58.000000000000000000
          end
          item
            Value = 62.000000000000000000
          end
          item
            Value = 59.000000000000000000
          end
          item
            Value = 30.000000000000000000
          end>
        Border.Kind = gskNone
      end
      object Dial: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 2
        Value = 70.000000000000000000
        DialText = '%'
        Arc.StartAngle = 180
        Arc.StopAngle = 360
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 60.000000000000000000
            EndValue = 80.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 80.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
      end
      object Funnel: TTMSFNCWidgetDistributionIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 3
        DistributionType = dtFunnel
        Header.Visible = False
        Footer.Visible = False
        Legend.Visible = False
        Values = <
          item
            Value = 100.000000000000000000
            Text = 'Step 1'
          end
          item
            Value = 78.000000000000000000
            Text = 'Step 2'
          end
          item
            Value = 62.000000000000000000
            Text = 'Step 3'
          end
          item
            Value = 50.000000000000000000
            Text = 'Step 4'
          end>
        Border.Kind = gskNone
      end
      object Strip: TTMSFNCWidgetStatusStrip
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 4
        Caption = 'Last day'
        Summary = 99.799999999999997158
        SummaryFormat = '%.1f %%'
        Items = <
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssWarning
          end
          item
            State = wssWarning
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end>
        Stroke.Kind = gskNone
      end
      object Ring: TTMSFNCWidgetProgress
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 5
        Value = 72.000000000000000000
        ValueFormat = '%.0f %%'
        CaptionOptions.Text = 'of target'
        Border.Kind = gskNone
      end
      object Leds: TTMSFNCWidgetLEDBar
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 6
        Value = 65
        Spacing = 3
        Leds = <
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end>
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 60.000000000000000000
            EndValue = 80.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 80.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
      end
      object Card: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 7
        Title = 'Revenue'
        Value = 48200.000000000000000000
        PreviousValue = 43000.000000000000000000
        Formatting.Abbreviate = True
        Formatting.Decimals = 1
        Formatting.Prefix = #8364' '
        DeltaCaption = 'vs last month'
        History = <
          item
            Value = 36.000000000000000000
          end
          item
            Value = 38.000000000000000000
          end
          item
            Value = 37.000000000000000000
          end
          item
            Value = 41.000000000000000000
          end
          item
            Value = 40.000000000000000000
          end
          item
            Value = 43.000000000000000000
          end
          item
            Value = 48.000000000000000000
          end>
        Stroke.Kind = gskNone
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 597
  end
end
