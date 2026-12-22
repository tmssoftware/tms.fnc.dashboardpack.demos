object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Operations Dashboard'
  ClientHeight = 860
  ClientWidth = 1280
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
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
      Margins.Left = 24
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 24
      Top = 0
      Width = 160
      Height = 20
      AutoSize = False
      Caption = 'Operations '#183' Plant 4'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object UpdatedLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 200
      Top = 0
      Width = 120
      Height = 20
      AutoSize = False
      Caption = 'Updated 14:02 '#183' live'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object HeaderTools: TPanel
      Align = alRight
      Left = 1000
      Top = 0
      Width = 280
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object EditButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 12
        Margins.Right = 24
        Margins.Bottom = 12
        Left = 136
        Top = 0
        Width = 120
        Height = 32
        Caption = 'Edit layout'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = EditButtonClick
      end
      object DarkButton: TPanel
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 60
        Top = 0
        Width = 60
        Height = 32
        BorderStyle = bsNone
        Caption = 'Dark'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = ThemeButtonClick
      end
      object LightButton: TPanel
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 0
        Top = 0
        Width = 60
        Height = 32
        BorderStyle = bsNone
        Caption = 'Light'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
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
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 1
  end
  object HintBar: TPanel
    Align = alTop
    Left = 0
    Top = 57
    Width = 1280
    Height = 40
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    Visible = False
    object HintTitle: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 24
      Top = 0
      Width = 110
      Height = 20
      AutoSize = False
      Caption = 'Editing the layout'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object HintText: TLabel
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 146
      Top = 0
      Width = 460
      Height = 20
      AutoSize = False
      WordWrap = True
      Caption = 'Drag a tile to move it, drag its corner to resize, or hide it with its close button.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object HintTools: TPanel
      Align = alRight
      Left = 1000
      Top = 0
      Width = 280
      Height = 40
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object ResetButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 24
        Margins.Bottom = 4
        Left = 136
        Top = 0
        Width = 120
        Height = 32
        Caption = 'Reset layout'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = ResetButtonClick
      end
      object AddWidgetButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 4
        Left = 8
        Top = 0
        Width = 120
        Height = 32
        Caption = 'Add widget'#8230
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = AddWidgetButtonClick
      end
    end
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 97
    Width = 1280
    Height = 763
    BorderStyle = bsNone
    Color = clWindow
    TabOrder = 3
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 1376
      Tiles = <
        item
          Control = RevenueCard
        end
        item
          Control = OrdersCard
          Column = 3
        end
        item
          Control = ChurnCard
          Column = 6
        end
        item
          Control = UptimeCard
          Column = 9
        end
        item
          Control = LineSpeedGauge
          Row = 2
          RowSpan = 3
          Title = 'Line speed'
        end
        item
          Control = PressLoadBar
          Column = 3
          Row = 2
          RowSpan = 3
          Title = 'Press load'
        end
        item
          Control = RevenueBullet
          Column = 6
          Row = 2
          RowSpan = 3
          Title = 'Revenue vs target'
        end
        item
          Control = OvenGauge
          Column = 9
          Row = 2
          RowSpan = 3
          Title = 'Oven temperature'
        end
        item
          Control = UptimeStrip
          Row = 5
          ColSpan = 6
          Title = 'API uptime'
        end
        item
          Control = OrdersTrend
          Column = 6
          Row = 5
          Title = 'Orders today'
        end
        item
          Control = ServicesLight
          Column = 9
          Row = 5
          Title = 'Services'
        end
        item
          Control = ShiftProgress
          Row = 7
          RowSpan = 3
          Title = 'Shift'
        end
        item
          Control = LinesProgress
          Column = 3
          Row = 7
          RowSpan = 3
          Title = 'Line load'
        end
        item
          Control = OutputDistribution
          Column = 6
          Row = 7
          RowSpan = 3
          Title = 'Output by line'
        end
        item
          Control = CoolantSetPoint
          Column = 9
          Row = 7
          RowSpan = 3
          Title = 'Coolant'
        end
        item
          Control = EnergySparkline
          Row = 10
          Title = 'Energy use'
        end
        item
          Control = VibrationScope
          Column = 3
          Row = 10
          Title = 'Vibration by line'
        end
        item
          Control = DemandArrow
          Column = 6
          Row = 10
          Title = 'Demand trend'
        end
        item
          Control = UnitsLCD
          Column = 9
          Row = 10
          Title = 'Units this shift'
        end
        item
          Control = MessagesMatrix
          Row = 12
          ColSpan = 6
          Title = 'Plant messages'
        end
        item
          Control = ErpMarquee
          Column = 6
          Row = 12
          Title = 'ERP sync'
        end
        item
          Control = FeedMarquee
          Column = 9
          Row = 12
          Title = 'Sensor feed'
        end>
      OnLayoutChanged = BoardLayoutChanged
      TabOrder = 0
      Breakpoints = <
        item
          Columns = 2
        end
        item
          MaxWidth = 1000
          Columns = 6
        end>
      object RevenueCard: TTMSFNCWidgetKPICard
        Left = 24
        Top = 24
        Width = 296
        Height = 176
        TabOrder = 0
        Title = 'Revenue'
        Formatting.Decimals = 1
        Formatting.Abbreviate = True
        Formatting.Prefix = #8364
        HistoryMaxCount = 24
        ValueAnimation.Active = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 40000.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 40000.000000000000000000
            EndValue = 45000.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 45000.000000000000000000
            EndValue = 100000.000000000000000000
            Kind = wbkGood
          end>
      end
      object OrdersCard: TTMSFNCWidgetKPICard
        Left = 336
        Top = 24
        Width = 296
        Height = 176
        Title = 'Orders'
        Formatting.Decimals = 0
        DeltaKind = kdkAbsolute
        HistoryMaxCount = 24
        ValueAnimation.Active = True
        TabOrder = 1
      end
      object ChurnCard: TTMSFNCWidgetKPICard
        Left = 648
        Top = 24
        Width = 296
        Height = 176
        TabOrder = 2
        Title = 'Churn'
        Formatting.Decimals = 1
        Formatting.Suffix = '%'
        DeltaKind = kdkAbsolute
        HigherIsBetter = False
        HistoryMaxCount = 24
        ValueAnimation.Active = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 2.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 2.000000000000000000
            EndValue = 3.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 3.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
      end
      object UptimeCard: TTMSFNCWidgetKPICard
        Left = 960
        Top = 24
        Width = 296
        Height = 176
        TabOrder = 3
        Title = 'Uptime'
        Formatting.Decimals = 2
        Formatting.Suffix = '%'
        DeltaKind = kdkAbsolute
        HistoryMaxCount = 24
        ValueAnimation.Active = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 99.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 99.000000000000000000
            EndValue = 99.500000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 99.500000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkGood
          end>
      end
      object LineSpeedGauge: TTMSFNCWidgetGauge
        Left = 24
        Top = 216
        Width = 296
        Height = 272
        TabOrder = 4
        MaximumValue = 160.000000000000000000
        DivisionCount = 8
        SubDivisionCount = 4
        DialText = 'm/min'
        ValueFormat = '000'
        GaugeValuesFormat = '0'
        Digit.Visible = True
        Animation = True
        Border.Kind = gskNone
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 40.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 40.000000000000000000
            EndValue = 130.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 130.000000000000000000
            EndValue = 160.000000000000000000
            Kind = wbkBad
          end>
      end
      object PressLoadBar: TTMSFNCWidgetLEDBar
        Left = 336
        Top = 216
        Width = 296
        Height = 272
        TabOrder = 5
        Spacing = 3
        ValueAnimation.Active = True
        Leds = <
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end
          item
            OffColor = 11119017
          end>
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 6.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 6.000000000000000000
            EndValue = 8.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 8.000000000000000000
            EndValue = 10.000000000000000000
            Kind = wbkBad
          end>
      end
      object RevenueBullet: TTMSFNCWidgetBulletGraph
        Left = 648
        Top = 216
        Width = 296
        Height = 272
        TabOrder = 6
        Maximum = 70000.000000000000000000
        Target = 55000.000000000000000000
        Title = 'Revenue'
        Subtitle = 'target 55K'
        Formatting.Decimals = 1
        Formatting.Abbreviate = True
        Formatting.Prefix = #8364
        ValueAnimation.Active = True
        Border.Kind = gskNone
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 40000.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 40000.000000000000000000
            EndValue = 50000.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 50000.000000000000000000
            EndValue = 70000.000000000000000000
            Kind = wbkGood
          end>
      end
      object OvenGauge: TTMSFNCWidgetLinearGauge
        Left = 960
        Top = 216
        Width = 296
        Height = 272
        TabOrder = 7
        Kind = lgkThermometer
        Orientation = wsoVertical
        Minimum = 150.000000000000000000
        Maximum = 250.000000000000000000
        Formatting.Decimals = 0
        Formatting.Suffix = ' '#176'C'
        ValueAnimation.Active = True
        Border.Kind = gskNone
        Bands.Items = <
          item
            StartValue = 150.000000000000000000
            EndValue = 190.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 190.000000000000000000
            EndValue = 230.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 230.000000000000000000
            EndValue = 250.000000000000000000
            Kind = wbkBad
          end>
      end
      object UptimeStrip: TTMSFNCWidgetStatusStrip
        Left = 24
        Top = 504
        Width = 608
        Height = 176
        TabOrder = 8
        Caption = 'Last 24 readings'
        SummaryFormat = '%.2f %% now'
        MaxCount = 24
        Stroke.Kind = gskNone
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 99.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 99.000000000000000000
            EndValue = 99.500000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 99.500000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkGood
          end>
      end
      object OrdersTrend: TTMSFNCWidgetTrendIndicator
        Left = 648
        Top = 504
        Width = 296
        Height = 176
        ValueFormat = '%.0n'
        GraphType = gtBar
        BarGap = 2
        DescriptionText = 'Orders per reading'
        ValueAnimation.Active = True
        Border.Kind = gskNone
        TabOrder = 9
      end
      object ServicesLight: TTMSFNCWidgetStatusLight
        Left = 960
        Top = 504
        Width = 296
        Height = 176
        TabOrder = 10
        Kind = wslTrafficLight
        Orientation = wsoHorizontal
        Text = 'Service load'
        Stroke.Kind = gskNone
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 60.000000000000000000
            EndValue = 85.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 85.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
      end
      object ShiftProgress: TTMSFNCWidgetProgress
        Left = 24
        Top = 696
        Width = 296
        Height = 272
        CircleOptions.Thickness = 18
        CircleOptions.UnfinishedThickness = 18
        ValueIndicator.Kind = piNone
        Tickmarks.Count = 0
        ValueFormat = '%.0f%%'
        CaptionOptions.Text = 'Shift done'
        ValueAnimation.Active = True
        Border.Kind = gskNone
        TabOrder = 11
      end
      object LinesProgress: TTMSFNCWidgetMultiProgress
        Left = 336
        Top = 696
        Width = 296
        Height = 272
        Legend.Position = lpOnCircle
        CircleOptions.Thickness = 12
        Border.Kind = gskNone
        CircleItems = <>
        TabOrder = 12
      end
      object OutputDistribution: TTMSFNCWidgetDistributionIndicator
        Left = 648
        Top = 696
        Width = 296
        Height = 272
        DistributionType = dtDonut
        ValueType = vtPercentage
        Legend.Visible = True
        Legend.Position = lpRight
        Border.Kind = gskNone
        Values = <>
        TabOrder = 13
      end
      object CoolantSetPoint: TTMSFNCWidgetSetPoint
        Left = 960
        Top = 696
        Width = 296
        Height = 272
        ValueOptions.Min = 10.000000000000000000
        ValueOptions.Max = 30.000000000000000000
        ValueOptions.Step = 0.500000000000000000
        ValueOptions.Format = '%.1f '#176'C'
        SetPoint = 21.000000000000000000
        CaptionOptions.Text = 'Supply temperature'
        Border.Kind = gskNone
        TabOrder = 14
      end
      object EnergySparkline: TTMSFNCWidgetSparkline
        Left = 24
        Top = 984
        Width = 296
        Height = 176
        Appearance.Kind = spkArea
        Appearance.ShowLast = True
        Appearance.ShowMinimum = True
        Appearance.ShowMaximum = True
        MaxCount = 24
        Border.Kind = gskNone
        Values = <>
        TabOrder = 15
      end
      object VibrationScope: TTMSFNCWidgetLEDScope
        Left = 336
        Top = 984
        Width = 296
        Height = 176
        TabOrder = 16
        Count = 10
        Channels = <>
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 6.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 6.000000000000000000
            EndValue = 8.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 8.000000000000000000
            EndValue = 10.000000000000000000
            Kind = wbkBad
          end>
      end
      object DemandArrow: TTMSFNCWidgetArrow
        Left = 648
        Top = 984
        Width = 296
        Height = 176
        CaptionOptions.Text = 'Demand'
        ValueAnimation.Active = True
        Border.Kind = gskNone
        TabOrder = 17
      end
      object UnitsLCD: TTMSFNCWidgetLCDLabel
        Left = 960
        Top = 984
        Width = 296
        Height = 176
        Caption.ValueType = vtNormal
        Caption.Format = '000000'
        TabOrder = 18
      end
      object MessagesMatrix: TTMSFNCWidgetMatrixLabel
        Left = 24
        Top = 1176
        Width = 608
        Height = 176
        Text = 'ALL LINES RUNNING'
        Leds = 24
        Appearance.LedStyle = mls9x13
        Scroll.Enabled = True
        Scroll.Direction = msdRightToLeft
        Scroll.Interval = 150
        TabOrder = 19
      end
      object ErpMarquee: TTMSFNCWidgetMarqueeProgress
        Value = 30.000000000000000000
        ValueFormat = ''
        Left = 648
        Top = 1176
        Width = 296
        Height = 176
        MarqueeAnimation.Active = True
        MarqueeAnimation.Step = 2
        CircleOptions.Thickness = 12
        CaptionOptions.Position = cpBottom
        CaptionOptions.Text = 'Syncing orders'
        Border.Kind = gskNone
        TabOrder = 20
      end
      object FeedMarquee: TTMSFNCWidgetMarqueeContinuousProgress
        Left = 960
        Top = 1176
        Width = 296
        Height = 176
        MarqueeAnimation.Active = True
        MarqueeAnimation.SectionCount = 24
        MarqueeAnimation.SectionGapAngle = 3
        CircleOptions.Thickness = 12
        CenterText = 'live'
        CaptionOptions.Position = cpNone
        Border.Kind = gskNone
        TabOrder = 21
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 1080
    Top = 700
  end
  object ReadingsSource: TDataSource
    Left = 1144
    Top = 700
  end
  object LinesSource: TDataSource
    Left = 1208
    Top = 700
  end
  object LiveTimer: TTimer
    Interval = 2000
    OnTimer = LiveTimerTimer
    Left = 1080
    Top = 760
  end
  object HiddenTilesMenu: TPopupMenu
    Left = 1144
    Top = 760
  end
  object Binder: TTMSFNCDataBinder
    Left = 1208
    Top = 760
    Width = 26
    Height = 26
    Visible = True
    DataSource = ReadingsSource
    Items = <
      item
        BindComponent = RevenueCard
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'Revenue'
        ReadOnly = True
      end
      item
        BindComponent = OrdersCard
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'Orders'
        ReadOnly = True
      end
      item
        BindComponent = ChurnCard
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'Churn'
        ReadOnly = True
      end
      item
        BindComponent = UptimeCard
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'Uptime'
        ReadOnly = True
      end
      item
        BindComponent = LineSpeedGauge
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'LineSpeed'
        ReadOnly = True
      end
      item
        BindComponent = PressLoadBar
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'PressLevel'
        ReadOnly = True
      end
      item
        BindComponent = RevenueBullet
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'Revenue'
        ReadOnly = True
      end
      item
        BindComponent = OvenGauge
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'OvenTemp'
        ReadOnly = True
      end
      item
        BindComponent = UptimeStrip
        PropertyName = 'Summary'
        DataSource = ReadingsSource
        FieldName = 'Uptime'
        ReadOnly = True
      end
      item
        BindComponent = OrdersTrend
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'Orders'
        ReadOnly = True
      end
      item
        BindComponent = ServicesLight
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'ServiceLoad'
        ReadOnly = True
      end
      item
        BindComponent = ShiftProgress
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'ShiftDone'
        ReadOnly = True
      end
      item
        BindComponent = CoolantSetPoint
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'Coolant'
        ReadOnly = True
      end
      item
        BindComponent = DemandArrow
        PropertyName = 'Value'
        DataSource = ReadingsSource
        FieldName = 'Demand'
        ReadOnly = True
      end
      item
        BindComponent = UnitsLCD
        PropertyName = 'Caption.Value'
        DataSource = ReadingsSource
        FieldName = 'Units'
        ReadOnly = True
      end
      item
        BindComponent = MessagesMatrix
        PropertyName = 'Text'
        DataSource = ReadingsSource
        FieldName = 'Message'
        ReadOnly = True
      end
      item
        BindComponent = UptimeStrip
        PropertyName = 'Items'
        SubPropertyNames = <
          item
            Value = 'Value'
          end
          item
            Value = 'Text'
          end>
        SubFieldNames = <
          item
            Value = 'Uptime'
          end
          item
            Value = 'Time'
          end>
        DataSource = ReadingsSource
        BindType = dbbtList
        ReadOnly = True
      end
      item
        BindComponent = OrdersTrend
        PropertyName = 'Values'
        SubPropertyNames = <
          item
            Value = 'Value'
          end>
        SubFieldNames = <
          item
            Value = 'Orders'
          end>
        DataSource = ReadingsSource
        BindType = dbbtList
        ReadOnly = True
      end
      item
        BindComponent = EnergySparkline
        PropertyName = 'Values'
        SubPropertyNames = <
          item
            Value = 'Value'
          end>
        SubFieldNames = <
          item
            Value = 'Energy'
          end>
        DataSource = ReadingsSource
        BindType = dbbtList
        ReadOnly = True
      end
      item
        BindComponent = LinesProgress
        PropertyName = 'CircleItems'
        SubPropertyNames = <
          item
            Value = 'Value'
          end
          item
            Value = 'Caption'
          end>
        SubFieldNames = <
          item
            Value = 'Load'
          end
          item
            Value = 'Name'
          end>
        DataSource = LinesSource
        BindType = dbbtList
        ReadOnly = True
      end
      item
        BindComponent = OutputDistribution
        PropertyName = 'Values'
        SubPropertyNames = <
          item
            Value = 'Value'
          end
          item
            Value = 'Text'
          end>
        SubFieldNames = <
          item
            Value = 'Output'
          end
          item
            Value = 'Name'
          end>
        DataSource = LinesSource
        BindType = dbbtList
        ReadOnly = True
      end
      item
        BindComponent = VibrationScope
        PropertyName = 'Channels'
        SubPropertyNames = <
          item
            Value = 'Value'
          end>
        SubFieldNames = <
          item
            Value = 'Vibration'
          end>
        DataSource = LinesSource
        BindType = dbbtList
        ReadOnly = True
      end>
    Active = True
  end
end
