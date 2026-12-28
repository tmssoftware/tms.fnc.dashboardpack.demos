object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Trends and KPIs'
  ClientHeight = 797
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
      Caption = 'Trends and KPIs'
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
      Left = 1040
      Top = 0
      Width = 240
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object NewButton: TButton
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
        Tag = 1
        TabOrder = 0
        Caption = 'New values'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = NewButtonClick
      end
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 124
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
  object Side: TPanel
    Align = alLeft
    Left = 0
    Top = 57
    Width = 330
    Height = 720
    Tag = 5
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object SideLine: TPanel
      Align = alRight
      Left = 329
      Top = 0
      Width = 1
      Height = 720
      Tag = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
    end
    object SidePanel: TPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 329
      Height = 720
      Tag = 5
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object CardLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 18
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 18
        Width = 293
        Height = 20
        Caption = 'KPI card'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object HigherCard: TTMSFNCWidgetKPICard
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 12
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 50
        Width = 293
        Height = 196
        TabOrder = 0
        ShowTarget = True
        Target = 1400.000000000000000000
        Title = 'Higher is better'
        DeltaCaption = 'vs last month'
        HistoryMaxCount = 12
        ValueAnimation.Active = True
        Formatting.Decimals = 0
      end
      object LowerCard: TTMSFNCWidgetKPICard
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 12
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 258
        Width = 293
        Height = 196
        TabOrder = 1
        Title = 'Lower is better'
        DeltaCaption = 'vs last month'
        HistoryMaxCount = 12
        ValueAnimation.Active = True
        HigherIsBetter = False
        DeltaKind = kdkAbsolute
        Formatting.Decimals = 1
        Formatting.Suffix = ' %'
      end
      object NeutralCard: TTMSFNCWidgetKPICard
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 12
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 466
        Width = 293
        Height = 196
        TabOrder = 2
        Title = 'No target'
        DeltaCaption = 'vs last month'
        HistoryMaxCount = 12
        ValueAnimation.Active = True
        DeltaGoodColor = clGray
        DeltaBadColor = clGray
      end
    end
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 950
    Height = 740
    BorderStyle = bsNone
    TabOrder = 3
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 950
      Height = 740
      TabOrder = 0
      Tiles = <
        item
          Control = KindsBoard
          ColSpan = 12
          RowSpan = 2
          Title = 'Sparkline'
        end
        item
          Control = Trend
          Row = 2
          ColSpan = 4
          RowSpan = 1
          Title = 'Trend indicator'
        end
        item
          Control = Funnel
          Column = 4
          Row = 2
          ColSpan = 4
          RowSpan = 1
          Title = 'Distribution'
        end
        item
          Control = OneBar
          Column = 8
          Row = 2
          ColSpan = 4
          RowSpan = 1
          Title = 'Distribution'
        end
        item
          Control = Teams
          Row = 3
          ColSpan = 12
          RowSpan = 1
          Title = 'Ranking list'
        end>
      Columns = 12
      RowHeight = 214
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 620
          Columns = 4
        end>
      object KindsBoard: TTMSFNCDashboardBoard
        Left = 0
        Top = 0
        Width = 100
        Height = 24
        Hint = 'four kinds'
        TabOrder = 0
        Tiles = <
          item
            Control = LineSpark
            ColSpan = 1
            RowSpan = 1
            Title = 'Line'
          end
          item
            Control = AreaSpark
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = 'Area'
          end
          item
            Control = ColumnSpark
            Row = 1
            ColSpan = 1
            RowSpan = 1
            Title = 'Columns'
          end
          item
            Control = WinSpark
            Column = 1
            Row = 1
            ColSpan = 1
            RowSpan = 1
            Title = 'Win and loss'
          end>
        Columns = 2
        RowHeight = 184
        Gap = 12
        Margin = 0
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Appearance.TileFill.Kind = gfkNone
        Appearance.TileStroke.Kind = gskNone
        Appearance.TilePadding = 0
        Appearance.HeaderHeight = 20
        object LineSpark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          ShowHoverValue = True
          Appearance.Kind = spkLine
          Border.Kind = gskNone
          Appearance.ShowMinimum = True
          Appearance.ShowMaximum = True
          Appearance.ShowLast = True
        end
        object AreaSpark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 1
          ShowHoverValue = True
          Appearance.Kind = spkArea
          Border.Kind = gskNone
          Appearance.ShowLast = True
        end
        object ColumnSpark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
          ShowHoverValue = True
          Appearance.Kind = spkBars
          Border.Kind = gskNone
        end
        object WinSpark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Appearance.Kind = spkWinLoss
          Border.Kind = gskNone
        end
      end
      object Trend: TTMSFNCWidgetTrendIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 1
        ShowHoverValue = True
        ValueFormat = '%.0n'
        ShowMaximum = True
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object Funnel: TTMSFNCWidgetDistributionIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'funnel'
        TabOrder = 2
        ShowHoverValue = True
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
            Value = 72.000000000000000000
            Text = 'Step 2'
          end
          item
            Value = 48.000000000000000000
            Text = 'Step 3'
          end
          item
            Value = 30.000000000000000000
            Text = 'Step 4'
          end>
        Border.Kind = gskNone
      end
      object OneBar: TTMSFNCWidgetDistributionIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'one bar'
        TabOrder = 3
        ShowHoverValue = True
        DistributionType = dtHorizontalBar
        ValueType = vtPercentage
        Header.Visible = False
        Footer.Visible = False
        Legend.Position = lpBottom
        Values = <
          item
            Value = 41.000000000000000000
            Text = 'A'
          end
          item
            Value = 27.000000000000000000
            Text = 'B'
          end
          item
            Value = 21.000000000000000000
            Text = 'C'
          end
          item
            Value = 11.000000000000000000
            Text = 'D'
          end>
        Border.Kind = gskNone
      end
      object Teams: TTMSFNCWidgetRanking
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 4
        Hint = 'who is first'
        Formatting.Prefix = '$'
        Items = <
          item
            Text = 'North'
            Value = 4820.000000000000000000
          end
          item
            Text = 'South'
            Value = 3910.000000000000000000
          end
          item
            Text = 'East'
            Value = 3150.000000000000000000
          end
          item
            Text = 'West'
            Value = 1870.000000000000000000
          end>
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 737
  end
end
