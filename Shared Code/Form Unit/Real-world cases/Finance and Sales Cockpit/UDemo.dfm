object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Finance and Sales Cockpit'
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
      Width = 120
      Height = 56
      Caption = 'Results 2026'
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
      Left = 150
      Top = 0
      Width = 294
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object PageCompanyButton: TPanel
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
        Caption = 'Company'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = PageButtonClick
      end
      object PageBudgetButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 84
        Top = 0
        Width = 70
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Budget'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = PageButtonClick
      end
      object PageRegionButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 154
        Top = 0
        Width = 70
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Region'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = PageButtonClick
      end
      object PageOrdersButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 224
        Top = 0
        Width = 70
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Orders'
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
      Left = 1152
      Top = 0
      Width = 128
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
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
  object FilterBar: TPanel
    Align = alTop
    Left = 0
    Top = 57
    Width = 1280
    Height = 70
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object PeriodFilter: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 10
      Margins.Right = 0
      Margins.Bottom = 8
      Left = 20
      Top = 10
      Width = 180
      Height = 52
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object PeriodLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 180
        Height = 18
        Tag = 1
        Caption = 'Period'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object PeriodCombo: TComboBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 3
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 21
        Width = 180
        Height = 30
        TabOrder = 0
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        ItemIndex = 0
        Text = 'January to September'
        Items.Strings = (
          'January to September'
          'First quarter'
          'Second quarter'
          'Third quarter')
        OnChange = FilterComboChange
      end
    end
    object RegionFilter: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 10
      Margins.Right = 0
      Margins.Bottom = 8
      Left = 212
      Top = 10
      Width = 130
      Height = 52
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object RegionLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 130
        Height = 18
        Tag = 1
        Caption = 'Region'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object RegionCombo: TComboBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 3
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 21
        Width = 130
        Height = 30
        TabOrder = 0
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        ItemIndex = 0
        Text = 'All regions'
        Items.Strings = (
          'All regions'
          'Benelux'
          'Germany'
          'France'
          'Nordics'
          'Iberia'
          'Other')
        OnChange = FilterComboChange
      end
    end
    object ProductFilter: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 10
      Margins.Right = 0
      Margins.Bottom = 8
      Left = 354
      Top = 10
      Width = 130
      Height = 52
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 2
      object ProductLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 130
        Height = 18
        Tag = 1
        Caption = 'Product group'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object ProductCombo: TComboBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 3
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 21
        Width = 130
        Height = 30
        TabOrder = 0
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        ItemIndex = 0
        Text = 'All products'
        Items.Strings = (
          'All products'
          'Software'
          'Hardware'
          'Service')
        OnChange = FilterComboChange
      end
    end
    object CompareFilter: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 10
      Margins.Right = 0
      Margins.Bottom = 8
      Left = 496
      Top = 10
      Width = 180
      Height = 52
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 3
      object CompareLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 180
        Height = 18
        Tag = 1
        Caption = 'Compare with'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object CompareCombo: TComboBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 3
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 21
        Width = 180
        Height = 30
        TabOrder = 0
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        ItemIndex = 0
        Text = 'Same period last year'
        Items.Strings = (
          'Same period last year'
          'Plan: last year + 5 %')
        OnChange = FilterComboChange
      end
    end
    object ClearButton: TButton
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 28
      Margins.Right = 0
      Margins.Bottom = 10
      Left = 688
      Top = 10
      Width = 110
      Height = 32
      TabOrder = 4
      Caption = 'Clear filters'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = ClearButtonClick
    end
    object CountLabel: TLabel
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 28
      Margins.Right = 20
      Margins.Bottom = 10
      Left = 1010
      Top = 28
      Width = 250
      Height = 32
      Tag = 1
      Caption = ''
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Alignment = taRightJustify
      AutoSize = False
      Layout = tlCenter
    end
  end
  object CompanyScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 127
    Width = 1280
    Height = 633
    BorderStyle = bsNone
    TabOrder = 3
    object CompanyBoard: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 633
      TabOrder = 0
      Tiles = <
        item
          Control = Revenue
          ColSpan = 2
          RowSpan = 1
        end
        item
          Control = Margin
          Column = 2
          ColSpan = 2
          RowSpan = 1
        end
        item
          Control = Costs
          Column = 4
          ColSpan = 2
          RowSpan = 1
        end
        item
          Control = Customers
          Column = 6
          ColSpan = 2
          RowSpan = 1
        end
        item
          Control = Invoices
          Column = 8
          ColSpan = 2
          RowSpan = 1
        end
        item
          Control = Months
          Row = 1
          ColSpan = 4
          RowSpan = 2
          Title = 'Revenue per month'
        end
        item
          Control = Channels
          Column = 4
          Row = 1
          ColSpan = 3
          RowSpan = 2
          Title = 'Sales per channel'
        end
        item
          Control = RevenueTarget
          Column = 7
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Against target'
        end
        item
          Control = MarginTarget
          Column = 7
          Row = 2
          ColSpan = 3
          RowSpan = 1
        end>
      Columns = 10
      RowHeight = 184
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 4
        end>
      object Revenue: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 0
        Title = 'Revenue'
        Value = 0.000000000000000000
        PreviousValue = 0.000000000000000000
        Formatting.Decimals = 2
        Formatting.Prefix = #8364' '
        Formatting.Suffix = 'M'
        DeltaCaption = 'vs last year'
        AddToHistory = False
        Stroke.Kind = gskNone
      end
      object Margin: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 1
        Title = 'Gross margin'
        Value = 0.000000000000000000
        PreviousValue = 0.000000000000000000
        Formatting.Decimals = 1
        Formatting.Suffix = ' %'
        DeltaCaption = 'vs last year'
        AddToHistory = False
        Stroke.Kind = gskNone
      end
      object Costs: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 2
        Title = 'Costs'
        Value = 0.000000000000000000
        PreviousValue = 0.000000000000000000
        Formatting.Decimals = 2
        Formatting.Prefix = #8364' '
        Formatting.Suffix = 'M'
        HigherIsBetter = False
        DeltaCaption = 'vs last year'
        AddToHistory = False
        Stroke.Kind = gskNone
      end
      object Customers: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 3
        Title = 'New customers'
        Value = 0.000000000000000000
        PreviousValue = 0.000000000000000000
        Formatting.Decimals = 0
        DeltaCaption = 'vs last year'
        AddToHistory = False
        Stroke.Kind = gskNone
      end
      object Invoices: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 4
        Title = 'Open invoices'
        Value = 0.000000000000000000
        PreviousValue = 0.000000000000000000
        Formatting.Decimals = 0
        Formatting.Prefix = #8364' '
        Formatting.Suffix = 'k'
        HigherIsBetter = False
        DeltaCaption = 'vs last year'
        AddToHistory = False
        Stroke.Kind = gskNone
      end
      object Months: TTMSFNCWidgetSparkline
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = #8364' thousand'
        TabOrder = 5
        Appearance.Kind = spkBars
        Border.Kind = gskNone
      end
      object Channels: TTMSFNCWidgetDistributionIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 6
        DistributionType = dtDonut
        ValueType = vtPercentage
        Header.Visible = False
        Footer.Visible = False
        Legend.Position = lpBottom
        Values = <
          item
            Value = 1.000000000000000000
            Text = 'Web shop'
          end
          item
            Value = 1.000000000000000000
            Text = 'Partners'
          end
          item
            Value = 1.000000000000000000
            Text = 'Stores'
          end
          item
            Value = 1.000000000000000000
            Text = 'Phone'
          end>
        Border.Kind = gskNone
      end
      object RevenueTarget: TTMSFNCWidgetBulletGraph
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 7
        Title = 'Revenue'
        Formatting.Prefix = #8364' '
        Formatting.Abbreviate = True
        Formatting.Decimals = 1
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object MarginTarget: TTMSFNCWidgetBulletGraph
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 8
        Title = 'Margin'
        Formatting.Suffix = ' %'
        Formatting.Decimals = 0
        Maximum = 60.000000000000000000
        Target = 40.000000000000000000
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 30.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 30.000000000000000000
            EndValue = 40.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 40.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
          end>
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
    end
  end
  object BudgetScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 127
    Width = 1280
    Height = 633
    Visible = False
    BorderStyle = bsNone
    TabOrder = 4
    object BudgetBoard: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 633
      TabOrder = 0
      Tiles = <
        item
          Control = DepartmentsPanel
          ColSpan = 8
          RowSpan = 2
          Title = 'Budget against actual'
        end
        item
          Control = Spent
          Column = 8
          ColSpan = 4
          RowSpan = 1
          Title = 'Marketing'
        end
        item
          Control = YearBudget
          Column = 8
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Year budget used'
        end>
      Columns = 12
      RowHeight = 275
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 8
        end>
      object DepartmentsPanel: TPanel
        Left = 0
        Top = 0
        Width = 780
        Height = 520
        Hint = 'the marker is the budget; choose a row for its months'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object DepartmentsRowsPanel: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 6
          Width = 780
          Height = 462
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object DepartmentsBox: TPaintBox
            Align = alLeft
            Left = 0
            Top = 0
            Width = 520
            Height = 462
            OnPaint = DepartmentsBoxPaint
            OnMouseDown = DepartmentsBoxMouseDown
          end
          object DepartmentsBoard: TTMSFNCDashboardBoard
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 71
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 520
            Top = 71
            Width = 260
            Height = 396
            TabOrder = 0
            Tiles = <
              item
                Control = Department1Bullet
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Department2Bullet
                Row = 1
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Department3Bullet
                Row = 2
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Department4Bullet
                Row = 3
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Department5Bullet
                Row = 4
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Department6Bullet
                Row = 5
                ColSpan = 1
                RowSpan = 1
              end>
            Columns = 1
            RowHeight = 56
            Gap = 10
            Margin = 0
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Appearance.TileFill.Kind = gfkNone
            Appearance.TileStroke.Kind = gskNone
            Appearance.TilePadding = 0
            Appearance.HeaderHeight = 0
            object Department1Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 0
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Department2Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 1
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Department3Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 2
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Department4Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 3
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Department5Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 4
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
            object Department6Bullet: TTMSFNCWidgetBulletGraph
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 5
              ShowValue = False
              TickCount = 0
              Border.Kind = gskNone
            end
          end
        end
      end
      object Spent: TTMSFNCWidgetSparkline
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = #8364' thousand per month'
        TabOrder = 1
        Appearance.Kind = spkArea
        Appearance.ShowLast = True
        Border.Kind = gskNone
      end
      object YearBudget: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 2
        ValueFormat = '0'
        DialText = '% used'
        Arc.StartAngle = 180
        Arc.StopAngle = 360
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 75.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 75.000000000000000000
            EndValue = 90.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 90.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
      end
    end
  end
  object RegionScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 127
    Width = 1280
    Height = 633
    Visible = False
    BorderStyle = bsNone
    TabOrder = 5
    object RegionBoard: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 633
      TabOrder = 0
      Tiles = <
        item
          Control = RegionsPanel
          ColSpan = 6
          RowSpan = 2
          Title = 'Regions'
        end
        item
          Control = RegionRevenue
          Column = 6
          ColSpan = 3
          RowSpan = 1
        end
        item
          Control = RegionOrders
          Column = 9
          ColSpan = 3
          RowSpan = 1
        end
        item
          Control = RegionAverage
          Column = 12
          ColSpan = 3
          RowSpan = 1
        end
        item
          Control = Funnel
          Column = 6
          Row = 1
          ColSpan = 5
          RowSpan = 1
          Title = 'From quote to order'
        end
        item
          Control = Score
          Column = 11
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Customer score'
        end>
      Columns = 15
      RowHeight = 275
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 9
        end>
      object RegionsPanel: TPanel
        Left = 0
        Top = 0
        Width = 480
        Height = 520
        Hint = 'choose one to filter every page'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object RegionsRowsPanel: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 6
          Width = 480
          Height = 434
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object RegionsBox: TPaintBox
            Align = alLeft
            Left = 0
            Top = 0
            Width = 340
            Height = 434
            OnPaint = RegionsBoxPaint
            OnMouseDown = RegionsBoxMouseDown
          end
          object RegionsBoard: TTMSFNCDashboardBoard
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 67
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 340
            Top = 67
            Width = 140
            Height = 372
            TabOrder = 0
            Tiles = <
              item
                Control = Region1Trend
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Region2Trend
                Row = 1
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Region3Trend
                Row = 2
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Region4Trend
                Row = 3
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Region5Trend
                Row = 4
                ColSpan = 1
                RowSpan = 1
              end
              item
                Control = Region6Trend
                Row = 5
                ColSpan = 1
                RowSpan = 1
              end>
            Columns = 1
            RowHeight = 52
            Gap = 10
            Margin = 0
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Appearance.TileFill.Kind = gfkNone
            Appearance.TileStroke.Kind = gskNone
            Appearance.TilePadding = 0
            Appearance.HeaderHeight = 0
            object Region1Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 0
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Region2Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 1
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Region3Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 2
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Region4Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 3
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Region5Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 4
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
            object Region6Trend: TTMSFNCWidgetSparkline
              Left = 0
              Top = 0
              Width = 240
              Height = 160
              TabOrder = 5
              Appearance.ShowLast = True
              Border.Kind = gskNone
            end
          end
        end
        object RegionsRow: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 16
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 456
          Width = 480
          Height = 32
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 1
          object OrdersButton: TButton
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
            Caption = 'Show orders'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = OrdersButtonClick
          end
          object AllButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 118
            Top = 0
            Width = 100
            Height = 32
            TabOrder = 1
            Caption = 'All regions'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = AllButtonClick
          end
        end
      end
      object RegionRevenue: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 1
        Title = 'Revenue'
        Value = 0.000000000000000000
        PreviousValue = 0.000000000000000000
        Formatting.Decimals = 2
        Formatting.Prefix = #8364' '
        Formatting.Suffix = 'M'
        DeltaCaption = 'vs last year'
        AddToHistory = False
        Stroke.Kind = gskNone
      end
      object RegionOrders: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 2
        Title = 'Orders'
        Value = 0.000000000000000000
        PreviousValue = 0.000000000000000000
        Formatting.Decimals = 0
        DeltaCaption = 'vs last year'
        AddToHistory = False
        Stroke.Kind = gskNone
      end
      object RegionAverage: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 3
        Title = 'Average order'
        Value = 0.000000000000000000
        PreviousValue = 0.000000000000000000
        Formatting.Decimals = 0
        Formatting.Prefix = #8364' '
        DeltaCaption = 'vs last year'
        AddToHistory = False
        Stroke.Kind = gskNone
      end
      object Funnel: TTMSFNCWidgetDistributionIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 4
        DistributionType = dtFunnel
        Header.Visible = False
        Footer.Visible = False
        Legend.Visible = False
        Values = <
          item
            Value = 1.000000000000000000
            Text = 'Quotes'
          end
          item
            Value = 1.000000000000000000
            Text = 'Talks'
          end
          item
            Value = 1.000000000000000000
            Text = 'Offers'
          end
          item
            Value = 1.000000000000000000
            Text = 'Orders'
          end>
        Border.Kind = gskNone
      end
      object Score: TTMSFNCWidgetSetPoint
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'goal 8.5'
        TabOrder = 5
        ValueOptions.Max = 10.000000000000000000
        ValueOptions.Format = '%.1f'
        SetPoint = 8.500000000000000000
        Value = 7.400000000000000355
        CaptionOptions.Position = cpNone
        Border.Kind = gskNone
      end
    end
  end
  object OrdersScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 127
    Width = 1280
    Height = 633
    Visible = False
    BorderStyle = bsNone
    TabOrder = 6
    object OrdersBoard: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 633
      TabOrder = 0
      Tiles = <
        item
          Control = OrdersPanel
          ColSpan = 12
          RowSpan = 1
          Title = 'Orders behind the numbers'
        end>
      Columns = 12
      RowHeight = 555
      Margin = 20
      object OrdersPanel: TPanel
        Left = 0
        Top = 0
        Width = 1240
        Height = 520
        Hint = 'newest first'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object OrdersBox: TPaintBox
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 1240
          Height = 444
          OnPaint = OrdersBoxPaint
        end
        object OrdersRow: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 14
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 458
          Width = 1240
          Height = 32
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object ExportButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 0
            Width = 120
            Height = 32
            Tag = 1
            TabOrder = 0
            Caption = 'Export to CSV'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = ExportButtonClick
          end
          object ExportLabel: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 128
            Top = 0
            Width = 700
            Height = 32
            Tag = 1
            Caption = 'The dashboard and this list use the same orders and the same filters.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            AutoSize = False
            Layout = tlCenter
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
end
