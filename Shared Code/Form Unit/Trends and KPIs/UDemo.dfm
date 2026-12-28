object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Trends and KPIs'
  ClientHeight = 760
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
      Width = 120
      Height = 56
      AutoSize = True
      Caption = 'Sales overview'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object PeriodTools: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 144
      Width = 304
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object DayButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 16
        Top = 12
        Width = 72
        Height = 32
        BorderStyle = bsNone
        Caption = 'Day'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = PeriodButtonClick
      end
      object WeekButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 88
        Top = 12
        Width = 72
        Height = 32
        BorderStyle = bsNone
        Caption = 'Week'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = PeriodButtonClick
      end
      object MonthButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 160
        Top = 12
        Width = 72
        Height = 32
        BorderStyle = bsNone
        Caption = 'Month'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = PeriodButtonClick
      end
      object QuarterButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 232
        Top = 12
        Width = 72
        Height = 32
        BorderStyle = bsNone
        Caption = 'Quarter'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = PeriodButtonClick
      end
    end
    object RangeLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 464
      Top = 0
      Width = 200
      Height = 56
      AutoSize = True
      Caption = '1 Oct '#8211' 31 Oct '#183' all regions'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object DarkButton: TPanel
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 24
      Margins.Bottom = 12
      Left = 1196
      Top = 12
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
      TabOrder = 5
      OnClick = ThemeButtonClick
    end
    object LightButton: TPanel
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 1136
      Top = 12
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
      TabOrder = 4
      OnClick = ThemeButtonClick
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
  object BodyScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 703
    BorderStyle = bsNone
    Color = clWindow
    TabOrder = 2
    object Body: TPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 703
      BorderStyle = bsNone
      ShowCaption = False
      Padding.Left = 24
      Padding.Top = 24
      Padding.Right = 24
      Padding.Bottom = 24
      TabOrder = 0
      object KpiRow: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 16
        Left = 24
        Top = 24
        Width = 1232
        Height = 176
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object RevenueCard: TTMSFNCWidgetKPICard
          Left = 0
          Top = 0
          Width = 296
          Height = 176
          Title = 'Revenue'
          DeltaCaption = 'vs last month'
          ValueAnimation.Active = True
          Formatting.Decimals = 1
          Formatting.Abbreviate = True
          Formatting.Prefix = #8364' '
          TabOrder = 0
        end
        object OrdersCard: TTMSFNCWidgetKPICard
          Left = 312
          Top = 0
          Width = 296
          Height = 176
          Title = 'Orders'
          DeltaCaption = 'vs last month'
          ValueAnimation.Active = True
          Formatting.Decimals = 1
          Formatting.Abbreviate = True
          TabOrder = 1
        end
        object AverageCard: TTMSFNCWidgetKPICard
          Left = 624
          Top = 0
          Width = 296
          Height = 176
          Title = 'Average order'
          DeltaCaption = 'vs last month'
          ValueAnimation.Active = True
          Formatting.Decimals = 2
          Formatting.Prefix = #8364' '
          TabOrder = 2
        end
        object ReturnsCard: TTMSFNCWidgetKPICard
          Left = 936
          Top = 0
          Width = 296
          Height = 176
          TabOrder = 3
          Title = 'Return rate'
          DeltaCaption = 'vs last month'
          ValueAnimation.Active = True
          Formatting.Decimals = 1
          Formatting.Suffix = ' %'
          DeltaKind = kdkAbsolute
          HigherIsBetter = False
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 3.000000000000000000
              Kind = wbkGood
            end
            item
              StartValue = 3.000000000000000000
              EndValue = 4.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 4.000000000000000000
              EndValue = 100.000000000000000000
              Kind = wbkBad
            end>
        end
      end
      object ProductPanel: TPanel
        Align = alLeft
        Left = 24
        Top = 216
        Width = 760
        Height = 463
        BorderStyle = bsNone
        ShowCaption = False
        Padding.Left = 16
        Padding.Top = 0
        Padding.Right = 16
        Padding.Bottom = 0
        TabOrder = 1
        object ProductHead: TPanel
          Align = alTop
          Left = 16
          Top = 0
          Width = 728
          Height = 40
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object ProductHeadName: TLabel
            Align = alLeft
            Left = 0
            Top = 0
            Width = 180
            Height = 40
            AutoSize = False
            Caption = 'Product'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object ProductHeadSeries: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 192
            Top = 0
            Width = 200
            Height = 40
            AutoSize = False
            Caption = 'This month, per day'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object ProductHeadValue: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 404
            Top = 0
            Width = 110
            Height = 40
            AutoSize = False
            Caption = 'This month'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object ProductHeadChange: TLabel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 526
            Top = 0
            Width = 202
            Height = 40
            AutoSize = False
            Caption = 'Change'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
        end
        object ProductHeadLine: TPanel
          Align = alTop
          Left = 16
          Top = 40
          Width = 728
          Height = 1
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 1
        end
        object Product1: TPanel
          Align = alTop
          Left = 16
          Top = 41
          Width = 728
          Height = 96
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 2
          object Product1Info: TPanel
            Align = alLeft
            Left = 0
            Top = 0
            Width = 180
            Height = 96
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
            object Product1Name: TLabel
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 28
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 28
              Width = 180
              Height = 20
              AutoSize = False
              Caption = 'Trail runner X2'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
            object Product1Category: TLabel
              Align = alTop
              Left = 0
              Top = 48
              Width = 180
              Height = 18
              AutoSize = False
              Caption = 'Footwear'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
          end
          object Product1Spark: TTMSFNCWidgetSparkline
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 20
            Margins.Right = 0
            Margins.Bottom = 20
            Left = 192
            Top = 20
            Width = 200
            Height = 56
            Appearance.Kind = spkLine
            Appearance.ShowMaximum = True
            TabOrder = 1
            Border.Kind = gskNone
          end
          object Product1Value: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 404
            Top = 0
            Width = 110
            Height = 96
            AutoSize = False
            Caption = #8364' 18.4k'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Product1Change: TLabel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 526
            Top = 0
            Width = 202
            Height = 96
            AutoSize = False
            Caption = '+8.2 %'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
        end
        object Product1Line: TPanel
          Align = alTop
          Left = 16
          Top = 137
          Width = 728
          Height = 1
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 3
        end
        object Product2: TPanel
          Align = alTop
          Left = 16
          Top = 138
          Width = 728
          Height = 96
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 4
          object Product2Info: TPanel
            Align = alLeft
            Left = 0
            Top = 0
            Width = 180
            Height = 96
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
            object Product2Name: TLabel
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 28
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 28
              Width = 180
              Height = 20
              AutoSize = False
              Caption = 'Storm shell jacket'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
            object Product2Category: TLabel
              Align = alTop
              Left = 0
              Top = 48
              Width = 180
              Height = 18
              AutoSize = False
              Caption = 'Outerwear'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
          end
          object Product2Spark: TTMSFNCWidgetSparkline
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 20
            Margins.Right = 0
            Margins.Bottom = 20
            Left = 192
            Top = 20
            Width = 200
            Height = 56
            Appearance.Kind = spkArea
            TabOrder = 1
            Border.Kind = gskNone
          end
          object Product2Value: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 404
            Top = 0
            Width = 110
            Height = 96
            AutoSize = False
            Caption = #8364' 12.9k'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Product2Change: TLabel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 526
            Top = 0
            Width = 202
            Height = 96
            AutoSize = False
            Caption = '+3.1 %'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
        end
        object Product2Line: TPanel
          Align = alTop
          Left = 16
          Top = 234
          Width = 728
          Height = 1
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 5
        end
        object Product3: TPanel
          Align = alTop
          Left = 16
          Top = 235
          Width = 728
          Height = 96
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 6
          object Product3Info: TPanel
            Align = alLeft
            Left = 0
            Top = 0
            Width = 180
            Height = 96
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
            object Product3Name: TLabel
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 28
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 28
              Width = 180
              Height = 20
              AutoSize = False
              Caption = 'Daypack 22 L'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
            object Product3Category: TLabel
              Align = alTop
              Left = 0
              Top = 48
              Width = 180
              Height = 18
              AutoSize = False
              Caption = 'Bags'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
          end
          object Product3Spark: TTMSFNCWidgetSparkline
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 20
            Margins.Right = 0
            Margins.Bottom = 20
            Left = 192
            Top = 20
            Width = 200
            Height = 56
            Appearance.Kind = spkBars
            TabOrder = 1
            Border.Kind = gskNone
          end
          object Product3Value: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 404
            Top = 0
            Width = 110
            Height = 96
            AutoSize = False
            Caption = #8364' 9.6k'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Product3Change: TLabel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 526
            Top = 0
            Width = 202
            Height = 96
            AutoSize = False
            Caption = '+12.5 %'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
        end
        object Product3Line: TPanel
          Align = alTop
          Left = 16
          Top = 331
          Width = 728
          Height = 1
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 7
        end
        object Product4: TPanel
          Align = alTop
          Left = 16
          Top = 332
          Width = 728
          Height = 96
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 8
          object Product4Info: TPanel
            Align = alLeft
            Left = 0
            Top = 0
            Width = 180
            Height = 96
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
            object Product4Name: TLabel
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 28
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 28
              Width = 180
              Height = 20
              AutoSize = False
              Caption = 'Merino base layer'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
            object Product4Category: TLabel
              Align = alTop
              Left = 0
              Top = 48
              Width = 180
              Height = 18
              AutoSize = False
              Caption = 'Basics'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
          end
          object Product4Spark: TTMSFNCWidgetSparkline
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 20
            Margins.Right = 0
            Margins.Bottom = 20
            Left = 192
            Top = 20
            Width = 200
            Height = 56
            Appearance.Kind = spkLine
            Appearance.ShowMinimum = True
            TabOrder = 1
            Border.Kind = gskNone
          end
          object Product4Value: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 404
            Top = 0
            Width = 110
            Height = 96
            AutoSize = False
            Caption = #8364' 7.3k'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Product4Change: TLabel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 526
            Top = 0
            Width = 202
            Height = 96
            AutoSize = False
            Caption = #8722'2.4 %'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
        end
      end
      object SidePanel: TPanel
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 800
        Top = 216
        Width = 456
        Height = 463
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 2
        object SideRow: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 16
          Left = 0
          Top = 0
          Width = 456
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object OrdersTile: TPanel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 16
            Margins.Bottom = 0
            Left = 0
            Top = 0
            Width = 220
            Height = 196
            BorderStyle = bsNone
            ShowCaption = False
            Padding.Left = 12
            Padding.Top = 12
            Padding.Right = 12
            Padding.Bottom = 12
            TabOrder = 0
            object OrdersHead: TPanel
              Align = alTop
              Left = 12
              Top = 12
              Width = 196
              Height = 20
              BorderStyle = bsNone
              ShowCaption = False
              TabOrder = 0
              object OrdersTitle: TLabel
                Align = alLeft
                Left = 0
                Top = 0
                Width = 120
                Height = 20
                AutoSize = True
                Caption = 'Orders today'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                Layout = tlCenter
              end
              object OrdersNote: TLabel
                Align = alRight
                Left = 96
                Top = 0
                Width = 100
                Height = 20
                AutoSize = True
                Caption = 'Trend indicator'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Segoe UI'
                Font.Style = []
                ParentFont = False
                Layout = tlCenter
              end
            end
            object OrdersTrend: TTMSFNCWidgetTrendIndicator
              Align = alClient
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 8
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 12
              Top = 40
              Width = 196
              Height = 144
              GraphType = gtBar
              BarGap = 2
              ValueFormat = '%.0n'
              DescriptionText = 'orders per hour'
              ShowMinimum = True
              ShowMaximum = True
              ValueAnimation.Active = True
              TabOrder = 1
              Border.Kind = gskNone
            end
          end
          object ConversionTile: TPanel
            Align = alClient
            Left = 236
            Top = 0
            Width = 220
            Height = 196
            BorderStyle = bsNone
            ShowCaption = False
            Padding.Left = 12
            Padding.Top = 12
            Padding.Right = 12
            Padding.Bottom = 12
            TabOrder = 1
            object ConversionHead: TPanel
              Align = alTop
              Left = 12
              Top = 12
              Width = 196
              Height = 20
              BorderStyle = bsNone
              ShowCaption = False
              TabOrder = 0
              object ConversionTitle: TLabel
                Align = alLeft
                Left = 0
                Top = 0
                Width = 120
                Height = 20
                AutoSize = True
                Caption = 'Conversion'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                Layout = tlCenter
              end
              object ConversionNote: TLabel
                Align = alRight
                Left = 96
                Top = 0
                Width = 100
                Height = 20
                AutoSize = True
                Caption = 'Arrow'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Segoe UI'
                Font.Style = []
                ParentFont = False
                Layout = tlCenter
              end
            end
            object ConversionArrow: TTMSFNCWidgetArrow
              Align = alClient
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 8
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 12
              Top = 40
              Width = 196
              Height = 144
              CaptionOptions.Text = 'orders per visit'
              ArrowOptions.Width = 14
              ArrowOptions.HeadWidth = 30
              ArrowOptions.HeadLength = 24
              ArrowOptions.Margin = 8
              ValueAnimation.Active = True
              OnGetValueText = ConversionArrowGetValueText
              TabOrder = 1
              Border.Kind = gskNone
            end
          end
        end
        object FunnelTile: TPanel
          Align = alClient
          Left = 0
          Top = 212
          Width = 456
          Height = 251
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 1
          object FunnelHead: TPanel
            Align = alTop
            Left = 12
            Top = 12
            Width = 432
            Height = 20
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
            object FunnelTitle: TLabel
              Align = alLeft
              Left = 0
              Top = 0
              Width = 120
              Height = 20
              AutoSize = True
              Caption = 'From visit to customer'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
            object FunnelNote: TLabel
              Align = alRight
              Left = 332
              Top = 0
              Width = 100
              Height = 20
              AutoSize = True
              Caption = 'Distribution indicator'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
            end
          end
          object Funnel: TTMSFNCWidgetDistributionIndicator
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 40
            Width = 432
            Height = 199
            TabOrder = 1
            Border.Kind = gskNone
            DistributionType = dtFunnel
            ValueType = vtAbsolute
            ValueFormatAbsolute = '%.0n'
            Header.Visible = False
            Footer.Visible = False
            Legend.Visible = True
            Legend.Position = lpRight
            Values = <
              item
                Text = 'Visits'
              end
              item
                Text = 'Product views'
              end
              item
                Text = 'Added to cart'
              end
              item
                Text = 'Checkout'
              end
              item
                Text = 'Orders'
              end>
          end
        end
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
  end
  object LiveTimer: TTimer
    Interval = 2000
    OnTimer = LiveTimerTimer
  end
end
