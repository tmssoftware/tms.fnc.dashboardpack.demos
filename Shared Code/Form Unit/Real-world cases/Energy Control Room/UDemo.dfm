object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Energy Control Room'
  ClientHeight = 760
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
      Width = 200
      Height = 56
      Caption = 'Coastal grid control'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object PageSwitch: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 200
      Top = 0
      Width = 282
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object PageOverviewButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 0
        Top = 0
        Width = 84
        Height = 32
        Tag = 4
        BorderStyle = bsNone
        Caption = 'Overview'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = PageButtonClick
      end
      object PageSitesButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 84
        Top = 0
        Width = 64
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Sites'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = PageButtonClick
      end
      object PageAlarmsButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 148
        Top = 0
        Width = 70
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Alarms'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = PageButtonClick
      end
      object PageLimitsButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 218
        Top = 0
        Width = 64
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Limits'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = PageButtonClick
      end
    end
    object HeaderTools: TPanel
      Align = alRight
      Left = 812
      Top = 0
      Width = 468
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object GridText: TTMSFNCWidgetMatrixLabel
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 12
        Top = 0
        Width = 250
        Height = 32
        TabOrder = 0
        Text = 'GRID 50.02 HZ'
        Leds = 14
        Appearance.LedStyle = mls9x13
      end
      object ClockLabel: TLabel
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 274
        Top = 0
        Width = 66
        Height = 32
        Caption = '14:32:08'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 352
        Top = 0
        Width = 96
        Height = 32
        TabOrder = 1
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
  object OverviewScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 703
    BorderStyle = bsNone
    TabOrder = 2
    object OverviewBoard: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 703
      TabOrder = 0
      Tiles = <
        item
          Control = FlowPanel
          ColSpan = 8
          RowSpan = 2
          Title = 'Power flow now'
        end
        item
          Control = Frequency
          Column = 8
          ColSpan = 4
          RowSpan = 1
          Title = 'Grid frequency'
        end
        item
          Control = Battery
          Column = 8
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Battery'
        end
        item
          Control = Renewable
          Row = 2
          ColSpan = 3
          RowSpan = 1
        end
        item
          Control = Energy
          Column = 3
          Row = 2
          ColSpan = 3
          RowSpan = 1
        end
        item
          Control = Carbon
          Column = 6
          Row = 2
          ColSpan = 3
          RowSpan = 1
        end
        item
          Control = Price
          Column = 9
          Row = 2
          ColSpan = 3
          RowSpan = 1
        end>
      Columns = 12
      RowHeight = 205
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 8
        end>
      object FlowPanel: TPanel
        Left = 0
        Top = 0
        Width = 780
        Height = 380
        Hint = 'updated every second'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object FlowBox: TPaintBox
          Align = alClient
          Left = 0
          Top = 0
          Width = 780
          Height = 380
          OnPaint = FlowBoxPaint
        end
      end
      object Frequency: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = '49.8 to 50.2 Hz'
        TabOrder = 1
        MinimumValue = 49.799999999999997158
        MaximumValue = 50.200000000000002842
        Value = 50.020000000000003126
        ValueFormat = '%.2f'
        GaugeValuesFormat = '%.1f'
        DivisionCount = 4
        DialText = 'Hz'
        Arc.StartAngle = 150
        Arc.StopAngle = 390
        Bands.Items = <
          item
            StartValue = 49.799999999999997158
            EndValue = 49.899999999999998579
            Kind = wbkBad
          end
          item
            StartValue = 49.899999999999998579
            EndValue = 49.950000000000002842
            Kind = wbkWarning
          end
          item
            StartValue = 49.950000000000002842
            EndValue = 50.049999999999997158
            Kind = wbkGood
          end
          item
            StartValue = 50.049999999999997158
            EndValue = 50.100000000000001421
            Kind = wbkWarning
          end
          item
            StartValue = 50.100000000000001421
            EndValue = 50.200000000000002842
            Kind = wbkBad
          end>
      end
      object Battery: TTMSFNCWidgetLinearGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = '5 h 10 min left'
        TabOrder = 2
        Kind = lgkTank
        Look = lkClassic
        Orientation = wsoHorizontal
        Value = 64.000000000000000000
        Formatting.Suffix = ' %'
        Formatting.Decimals = 0
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object Renewable: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 3
        Title = 'Renewable share'
        Value = 92.700000000000002842
        PreviousValue = 89.599999999999994316
        Formatting.Decimals = 1
        Formatting.Suffix = ' %'
        DeltaCaption = 'vs yesterday'
        AddToHistory = False
        History = <
          item
            Value = 80.000000000000000000
          end
          item
            Value = 82.000000000000000000
          end
          item
            Value = 81.000000000000000000
          end
          item
            Value = 84.000000000000000000
          end
          item
            Value = 86.000000000000000000
          end
          item
            Value = 85.000000000000000000
          end
          item
            Value = 88.000000000000000000
          end
          item
            Value = 87.000000000000000000
          end
          item
            Value = 90.000000000000000000
          end
          item
            Value = 93.000000000000000000
          end>
        Stroke.Kind = gskNone
      end
      object Energy: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 4
        Title = 'Energy today'
        Value = 1486.000000000000000000
        PreviousValue = 1402.000000000000000000
        Formatting.Decimals = 0
        Formatting.Suffix = ' MWh'
        DeltaCaption = 'vs yesterday'
        AddToHistory = False
        History = <
          item
            Value = 10.000000000000000000
          end
          item
            Value = 9.000000000000000000
          end
          item
            Value = 11.000000000000000000
          end
          item
            Value = 13.000000000000000000
          end
          item
            Value = 12.000000000000000000
          end
          item
            Value = 14.000000000000000000
          end
          item
            Value = 13.000000000000000000
          end
          item
            Value = 15.000000000000000000
          end
          item
            Value = 14.000000000000000000
          end
          item
            Value = 16.000000000000000000
          end>
        Stroke.Kind = gskNone
      end
      object Carbon: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 5
        Title = 'CO'#8322' per kWh'
        Value = 34.000000000000000000
        PreviousValue = 38.000000000000000000
        Formatting.Decimals = 0
        Formatting.Suffix = ' g'
        HigherIsBetter = False
        DeltaCaption = 'vs yesterday'
        AddToHistory = False
        History = <
          item
            Value = 48.000000000000000000
          end
          item
            Value = 46.000000000000000000
          end
          item
            Value = 47.000000000000000000
          end
          item
            Value = 43.000000000000000000
          end
          item
            Value = 44.000000000000000000
          end
          item
            Value = 41.000000000000000000
          end
          item
            Value = 39.000000000000000000
          end
          item
            Value = 40.000000000000000000
          end
          item
            Value = 36.000000000000000000
          end
          item
            Value = 34.000000000000000000
          end>
        Stroke.Kind = gskNone
      end
      object Price: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 6
        Title = 'Price per MWh'
        Value = 61.399999999999998579
        PreviousValue = 62.700000000000002842
        Formatting.Decimals = 2
        Formatting.Prefix = #8364' '
        HigherIsBetter = False
        DeltaCaption = 'vs yesterday'
        AddToHistory = False
        History = <
          item
            Value = 66.000000000000000000
          end
          item
            Value = 66.000000000000000000
          end
          item
            Value = 64.000000000000000000
          end
          item
            Value = 66.000000000000000000
          end
          item
            Value = 66.000000000000000000
          end
          item
            Value = 62.000000000000000000
          end
          item
            Value = 64.000000000000000000
          end
          item
            Value = 60.000000000000000000
          end
          item
            Value = 62.000000000000000000
          end
          item
            Value = 61.000000000000000000
          end>
        Stroke.Kind = gskNone
      end
    end
  end
  object SitesPage: TPanel
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 703
    Tag = 2
    Visible = False
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 3
    object SitesSide: TPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 350
      Height = 703
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object SitesSideLine: TPanel
        Align = alRight
        Left = 349
        Top = 0
        Width = 1
        Height = 703
        Tag = 1
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
      end
      object SitesSidePanel: TPanel
        Align = alClient
        Left = 0
        Top = 0
        Width = 349
        Height = 703
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 1
        object SitesLabel: TLabel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 18
          Margins.Top = 14
          Margins.Right = 18
          Margins.Bottom = 0
          Left = 18
          Top = 14
          Width = 313
          Height = 22
          Caption = 'Sites'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object SitesRowsPanel: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 18
          Margins.Top = 6
          Margins.Right = 18
          Margins.Bottom = 0
          Left = 18
          Top = 42
          Width = 313
          Height = 312
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object SitesBox: TPaintBox
            Align = alLeft
            Left = 0
            Top = 0
            Width = 204
            Height = 312
            OnPaint = SitesBoxPaint
            OnMouseDown = SitesBoxMouseDown
          end
          object SitesBoard: TTMSFNCDashboardBoard
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 57
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 204
            Top = 57
            Width = 110
            Height = 260
            TabOrder = 0
            Tiles = <
              item
                Control = Site1Trend
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Site2Trend
                Row = 1
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Site3Trend
                Row = 2
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Site4Trend
                Row = 3
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Site5Trend
                Row = 4
                ColSpan = 1
                RowSpan = 1
              end>
            Columns = 1
            RowHeight = 42
            Gap = 10
            Margin = 0
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Appearance.TileFill.Kind = gfkNone
            Appearance.TileStroke.Kind = gskNone
            Appearance.TilePadding = 0
            Appearance.HeaderHeight = 0
            object Site1Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 0
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Site2Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 1
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Site3Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 2
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Site4Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 3
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Site5Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 4
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
          end
        end
      end
    end
    object SiteBar: TPanel
      Align = alTop
      Left = 350
      Top = 0
      Width = 930
      Height = 60
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object SiteLabel: TLabel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 20
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 20
        Top = 12
        Width = 250
        Height = 36
        Caption = 'North Sea wind farm'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object SiteNoteLabel: TLabel
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 14
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 290
        Top = 14
        Width = 360
        Height = 36
        Tag = 1
        Caption = '2 units need attention'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object SiteButtons: TPanel
        Align = alRight
        Left = 650
        Top = 0
        Width = 270
        Height = 60
        Tag = 2
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object AlarmsButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 16
          Margins.Right = 0
          Margins.Bottom = 12
          Left = 0
          Top = 16
          Width = 110
          Height = 32
          TabOrder = 0
          Caption = 'Open alarms'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          OnClick = AlarmsButtonClick
        end
        object LimitsButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 10
          Margins.Top = 16
          Margins.Right = 0
          Margins.Bottom = 12
          Left = 120
          Top = 16
          Width = 120
          Height = 32
          Tag = 1
          TabOrder = 1
          Caption = 'Change limits'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          OnClick = LimitsButtonClick
        end
      end
    end
    object SiteScroll: TScrollBox
      Align = alClient
      Left = 350
      Top = 60
      Width = 930
      Height = 643
      BorderStyle = bsNone
      TabOrder = 2
      object SiteBoard: TTMSFNCDashboardBoard
        Align = alTop
        Left = 0
        Top = 0
        Width = 930
        Height = 643
        TabOrder = 0
        Tiles = <
          item
            Control = Wind
            ColSpan = 3
            RowSpan = 1
            Title = 'Wind'
          end
          item
            Control = WindAngle
            Column = 3
            ColSpan = 3
            RowSpan = 1
            Title = 'Wind to rotor'
          end
          item
            Control = Output
            Column = 6
            ColSpan = 3
            RowSpan = 1
            Title = 'Output against plan'
          end
          item
            Control = Oil
            Column = 9
            ColSpan = 3
            RowSpan = 1
            Title = 'Gearbox oil'
          end
          item
            Control = UnitBoard
            Row = 1
            ColSpan = 6
            RowSpan = 1
            Title = 'Units'
          end
          item
            Control = Available
            Column = 6
            Row = 1
            ColSpan = 6
            RowSpan = 1
            Title = 'Availability'
          end
          item
            Control = Power
            Row = 2
            ColSpan = 12
            RowSpan = 1
            Title = 'Output'
          end>
        Columns = 12
        RowHeight = 200
        Margin = 20
        Breakpoints = <
          item
            MaxWidth = 640
            Columns = 6
          end>
        object Wind: TTMSFNCWidgetGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          Value = 11.599999999999999645
          MaximumValue = 25.000000000000000000
          DivisionCount = 5
          DialText = 'm/s'
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 15.000000000000000000
              Kind = wbkGood
            end
            item
              StartValue = 15.000000000000000000
              EndValue = 20.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 20.000000000000000000
              EndValue = 25.000000000000000000
              Kind = wbkBad
            end>
        end
        object WindAngle: TTMSFNCWidgetArrow
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          Hint = '0'#176' is straight ahead'
          TabOrder = 1
          Value = -12
          Formatting.Decimals = 0
          Formatting.Suffix = #176
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
          ValueAnimation.Active = True
        end
        object Output: TTMSFNCWidgetBulletGraph
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
          Title = 'MW'
          Value = 31.399999999999998579
          Target = 36.000000000000000000
          Maximum = 50.000000000000000000
          Border.Kind = gskNone
          ValueAnimation.Active = True
        end
        object Oil: TTMSFNCWidgetLinearGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Look = lkClassic
          Value = 78.000000000000000000
          Formatting.Suffix = ' '#176'C'
          Formatting.Decimals = 0
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 59.000000000000000000
              Kind = wbkGood
            end
            item
              StartValue = 59.000000000000000000
              EndValue = 71.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 71.000000000000000000
              EndValue = 95.000000000000000000
              Kind = wbkBad
            end>
          Maximum = 95.000000000000000000
          Border.Kind = gskNone
          ValueAnimation.Active = True
        end
        object UnitBoard: TTMSFNCDashboardBoard
          Left = 0
          Top = 0
          Width = 100
          Height = 24
          Hint = 'green runs, orange is reduced, red has stopped'
          TabOrder = 4
          Tiles = <
            item
              Control = Unit1Light
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = Unit2Light
              Column = 1
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = Unit3Light
              Column = 2
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = Unit4Light
              Column = 3
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = Unit5Light
              Row = 1
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = Unit6Light
              Column = 1
              Row = 1
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = Unit7Light
              Column = 2
              Row = 1
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = Unit8Light
              Column = 3
              Row = 1
              ColSpan = 1
              RowSpan = 1
            end>
          Columns = 4
          RowHeight = 70
          Gap = 6
          Margin = 0
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Appearance.TileFill.Kind = gfkNone
          Appearance.TileStroke.Kind = gskNone
          Appearance.TilePadding = 0
          Appearance.HeaderHeight = 0
          object Unit1Light: TTMSFNCWidgetStatusLight
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 0
            Kind = wslDot
            Text = 'Unit 1'
            State = wssGood
            Orientation = wsoHorizontal
            Stroke.Kind = gskNone
            OnClick = UnitLightClick
          end
          object Unit2Light: TTMSFNCWidgetStatusLight
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 1
            Kind = wslDot
            Text = 'Unit 2'
            State = wssGood
            Orientation = wsoHorizontal
            Stroke.Kind = gskNone
            OnClick = UnitLightClick
          end
          object Unit3Light: TTMSFNCWidgetStatusLight
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 2
            Kind = wslDot
            Text = 'Unit 3'
            State = wssGood
            Orientation = wsoHorizontal
            Stroke.Kind = gskNone
            OnClick = UnitLightClick
          end
          object Unit4Light: TTMSFNCWidgetStatusLight
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 3
            Kind = wslDot
            Text = 'Unit 4'
            State = wssGood
            Orientation = wsoHorizontal
            Stroke.Kind = gskNone
            OnClick = UnitLightClick
          end
          object Unit5Light: TTMSFNCWidgetStatusLight
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 4
            Kind = wslDot
            Text = 'Unit 5'
            State = wssGood
            Orientation = wsoHorizontal
            Stroke.Kind = gskNone
            OnClick = UnitLightClick
          end
          object Unit6Light: TTMSFNCWidgetStatusLight
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 5
            Kind = wslDot
            Text = 'Unit 6'
            State = wssGood
            Orientation = wsoHorizontal
            Stroke.Kind = gskNone
            OnClick = UnitLightClick
          end
          object Unit7Light: TTMSFNCWidgetStatusLight
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 6
            Kind = wslDot
            Text = 'Unit 7'
            State = wssGood
            Orientation = wsoHorizontal
            Stroke.Kind = gskNone
            OnClick = UnitLightClick
          end
          object Unit8Light: TTMSFNCWidgetStatusLight
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 7
            Kind = wslDot
            Text = 'Unit 8'
            State = wssGood
            Orientation = wsoHorizontal
            Stroke.Kind = gskNone
            OnClick = UnitLightClick
          end
        end
        object Available: TTMSFNCWidgetStatusStrip
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          Hint = 'last 30 days'
          TabOrder = 5
          Caption = 'Available'
          Summary = 97.400000000000005684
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
              State = wssBad
            end
            item
              State = wssBad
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
              State = wssWarning
            end>
          Stroke.Kind = gskNone
        end
        object Power: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          Hint = 'MW, last 24 hours'
          TabOrder = 6
          Appearance.Kind = spkArea
          Appearance.ShowMinimum = True
          Appearance.ShowMaximum = True
          Border.Kind = gskNone
        end
      end
    end
  end
  object AlarmsScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 703
    Visible = False
    BorderStyle = bsNone
    TabOrder = 4
    object AlarmsBoard: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 703
      TabOrder = 0
      Tiles = <
        item
          Control = Open
          ColSpan = 3
          RowSpan = 1
          Title = 'Open now'
        end
        item
          Control = PerHour
          Column = 3
          ColSpan = 3
          RowSpan = 1
          Title = 'Alarms per hour'
        end
        item
          Control = Answered
          Column = 6
          ColSpan = 3
          RowSpan = 1
          Title = 'Answered in 15 minutes'
        end
        item
          Control = Origin
          Column = 9
          ColSpan = 3
          RowSpan = 1
          Title = 'Where they come from'
        end
        item
          Control = AlarmsPanel
          Row = 1
          ColSpan = 12
          RowSpan = 2
          Title = 'Alarm list'
        end>
      Columns = 12
      RowHeight = 218
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 700
          Columns = 6
        end>
      object Open: TTMSFNCWidgetStatusLight
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 0
        State = wssBad
        Text = '3 open'
        Stroke.Kind = gskNone
      end
      object PerHour: TTMSFNCWidgetSparkline
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'last 14 hours'
        TabOrder = 1
        Appearance.Kind = spkBars
        Values = <
          item
            Value = 1.000000000000000000
          end
          item
            Value = 2.000000000000000000
          end
          item
            Value = 1.000000000000000000
          end
          item
            Value = 1.000000000000000000
          end
          item
            Value = 0.000000000000000000
          end
          item
            Value = 3.000000000000000000
          end
          item
            Value = 2.000000000000000000
          end
          item
            Value = 1.000000000000000000
          end
          item
            Value = 4.000000000000000000
          end
          item
            Value = 2.000000000000000000
          end
          item
            Value = 2.000000000000000000
          end
          item
            Value = 1.000000000000000000
          end
          item
            Value = 2.000000000000000000
          end
          item
            Value = 3.000000000000000000
          end>
        Border.Kind = gskNone
      end
      object Answered: TTMSFNCWidgetProgress
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 2
        Value = 86.000000000000000000
        ValueFormat = '%.0f %%'
        CaptionOptions.Text = 'target 90 %'
        Border.Kind = gskNone
      end
      object Origin: TTMSFNCWidgetDistributionIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 3
        Header.Visible = False
        Footer.Visible = False
        Legend.Position = lpRight
        Values = <
          item
            Value = 46.000000000000000000
            Text = 'Wind'
          end
          item
            Value = 28.000000000000000000
            Text = 'Solar'
          end
          item
            Value = 17.000000000000000000
            Text = 'Battery'
          end
          item
            Value = 9.000000000000000000
            Text = 'Grid'
          end>
        Border.Kind = gskNone
      end
      object AlarmsPanel: TPanel
        Left = 0
        Top = 0
        Width = 1240
        Height = 430
        Hint = 'click Acknowledge when you have seen one'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 4
        object AlarmsRow: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 1240
          Height = 32
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object FilterSwitch: TPanel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 0
            Width = 260
            Height = 32
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
            object FilterOpenButton: TPanel
              Align = alLeft
              Left = 0
              Top = 0
              Width = 70
              Height = 32
              Tag = 3
              BorderStyle = bsNone
              Caption = 'Open'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              OnClick = FilterButtonClick
            end
            object FilterAllTodayButton: TPanel
              Align = alLeft
              Left = 70
              Top = 0
              Width = 90
              Height = 32
              Tag = 4
              BorderStyle = bsNone
              Caption = 'All today'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              OnClick = FilterButtonClick
            end
            object FilterLast7DaysButton: TPanel
              Align = alLeft
              Left = 160
              Top = 0
              Width = 100
              Height = 32
              Tag = 3
              BorderStyle = bsNone
              Caption = 'Last 7 days'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              OnClick = FilterButtonClick
            end
          end
          object FindEdit: TEdit
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 268
            Top = 0
            Width = 200
            Height = 32
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Text = ''
            TextHint = 'Search alarms'
            OnChange = FindEditChange
          end
        end
        object AlarmsBox: TPaintBox
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 8
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 40
          Width = 1240
          Height = 370
          OnPaint = AlarmsBoxPaint
          OnMouseDown = AlarmsBoxMouseDown
        end
      end
    end
  end
  object LimitsScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 703
    Visible = False
    BorderStyle = bsNone
    TabOrder = 5
    object LimitsBoard: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 703
      TabOrder = 0
      Tiles = <
        item
          Control = SignalsPanel
          ColSpan = 7
          RowSpan = 3
          Title = 'Limits per signal'
        end
        item
          Control = Limit
          Column = 7
          ColSpan = 5
          RowSpan = 1
          Title = 'Gearbox oil'
        end
        item
          Control = BandsPanel
          Column = 7
          Row = 1
          ColSpan = 5
          RowSpan = 2
          Title = 'Its ranges'
        end>
      Columns = 12
      RowHeight = 205
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 7
        end>
      object SignalsPanel: TPanel
        Left = 0
        Top = 0
        Width = 700
        Height = 600
        Hint = 'choose a signal'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object SignalsRowsPanel: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 6
          Width = 700
          Height = 576
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object SignalsBox: TPaintBox
            Align = alLeft
            Left = 0
            Top = 0
            Width = 300
            Height = 576
            OnPaint = SignalsBoxPaint
            OnMouseDown = SignalsBoxMouseDown
          end
          object SignalsBoard: TTMSFNCDashboardBoard
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 77
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 300
            Top = 77
            Width = 400
            Height = 504
            TabOrder = 0
            Tiles = <
              item
                Control = Signal1Bullet
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Signal2Bullet
                Row = 1
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Signal3Bullet
                Row = 2
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Signal4Bullet
                Row = 3
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Signal5Bullet
                Row = 4
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Signal6Bullet
                Row = 5
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Signal7Bullet
                Row = 6
                ColSpan = 1
                RowSpan = 1
              end>
            Columns = 1
            RowHeight = 62
            Gap = 10
            Margin = 0
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Appearance.TileFill.Kind = gfkNone
            Appearance.TileStroke.Kind = gskNone
            Appearance.TilePadding = 0
            Appearance.HeaderHeight = 0
            object Signal1Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 0
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Signal2Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 1
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Signal3Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 2
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Signal4Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 3
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Signal5Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 4
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Signal6Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 5
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Signal7Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 6
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
          end
        end
      end
      object Limit: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 1
        Value = 78.000000000000000000
        MaximumValue = 95.000000000000000000
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 59.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 59.000000000000000000
            EndValue = 71.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 71.000000000000000000
            EndValue = 95.000000000000000000
            Kind = wbkBad
          end>
      end
      object BandsPanel: TPanel
        Left = 0
        Top = 0
        Width = 480
        Height = 380
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 2
        object BandsBox: TPaintBox
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 480
          Height = 170
          OnPaint = BandsBoxPaint
        end
        object AlarmCheck: TCheckBox
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 14
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 184
          Width = 480
          Height = 24
          TabOrder = 0
          Caption = 'Raise an alarm when the value enters a red band'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Checked = True
          State = cbChecked
          OnClick = AlarmCheckChange
        end
        object SavedLabel: TLabel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 10
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 218
          Width = 480
          Height = 18
          Tag = 1
          Caption = 'Nothing changed'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object BandsRow: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 10
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 246
          Width = 480
          Height = 32
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 1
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
          object UndoButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 118
            Top = 0
            Width = 70
            Height = 32
            TabOrder = 1
            Caption = 'Undo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = UndoButtonClick
          end
          object SaveButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 196
            Top = 0
            Width = 100
            Height = 32
            TabOrder = 2
            Caption = 'Save limits'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = SaveButtonClick
          end
        end
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 700
  end
  object Timer: TTimer
    Interval = 1000
    OnTimer = TimerTimer
    Left = 130
    Top = 700
  end
  object BandsEditor: TTMSFNCWidgetBandsEditor
    Left = 220
    Top = 700
  end
end
