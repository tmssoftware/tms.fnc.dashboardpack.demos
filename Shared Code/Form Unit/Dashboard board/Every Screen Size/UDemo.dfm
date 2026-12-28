object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Every Screen Size'
  ClientHeight = 800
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
      Width = 170
      Height = 56
      Caption = 'Every screen size'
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
      Left = 1044
      Top = 0
      Width = 236
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object EditButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 12
        Top = 0
        Width = 96
        Height = 32
        TabOrder = 0
        Caption = 'Edit'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = EditButtonClick
      end
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 120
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
  object HintBar: TPanel
    Align = alTop
    Left = 0
    Top = 57
    Width = 1280
    Height = 44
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
      Caption = 'The board changes its number of columns at the widths you choose. Make the window narrower to see it.'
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
  object WidthBar: TPanel
    Align = alBottom
    Left = 0
    Top = 700
    Width = 1280
    Height = 74
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 3
    object FourPanel: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 10
      Margins.Right = 0
      Margins.Bottom = 8
      Left = 20
      Top = 0
      Width = 120
      Height = 50
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object FourLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 120
        Height = 18
        Tag = 1
        Caption = '4 columns from'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object FourEdit: TEdit
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 22
        Width = 120
        Height = 28
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Text = '500'
        OnChange = WidthEditChange
      end
    end
    object TwoPanel: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 10
      Margins.Right = 0
      Margins.Bottom = 8
      Left = 160
      Top = 0
      Width = 120
      Height = 50
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object TwoLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 120
        Height = 18
        Tag = 1
        Caption = '2 columns from'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object TwoEdit: TEdit
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 22
        Width = 120
        Height = 28
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Text = '300'
        OnChange = WidthEditChange
      end
    end
    object BelowLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 28
      Margins.Right = 0
      Margins.Bottom = 8
      Left = 300
      Top = 0
      Width = 300
      Height = 30
      Tag = 1
      Caption = 'Below that: 1 column'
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
  object SmallPanel: TPanel
    Align = alRight
    AlignWithMargins = True
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 20
    Margins.Bottom = 8
    Left = 1030
    Top = 94
    Width = 234
    Height = 590
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 4
    object SmallLabel: TLabel
      Align = alTop
      Left = 0
      Top = 0
      Width = 234
      Height = 30
      Caption = 'Small'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object SmallFrame: TPanel
      Align = alClient
      Left = 0
      Top = 30
      Width = 234
      Height = 552
      Tag = 5
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object SmallScroll: TScrollBox
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 6
        Margins.Right = 6
        Margins.Bottom = 6
        Left = 6
        Top = 6
        Width = 222
        Height = 540
        BorderStyle = bsNone
        TabOrder = 0
        object SmallBoard: TTMSFNCDashboardBoard
          Align = alTop
          Left = 0
          Top = 0
          Width = 222
          Height = 540
          TabOrder = 0
          OnLayoutChanged = BoardResize
          Columns = 4
          RowHeight = 170
          Margin = 10
          Gap = 10
          Breakpoints = <
            item
              MaxWidth = 300
              Columns = 1
            end
            item
              MaxWidth = 500
              Columns = 2
            end>
          Appearance.TilePadding = 8
          Tiles = <
            item
              Control = SmallTrend
              ColSpan = 1
              RowSpan = 1
              Title = 'Trend'
            end
            item
              Control = SmallDial
              Column = 1
              ColSpan = 1
              RowSpan = 1
              Title = 'Gauge'
            end
            item
              Control = SmallRing
              Column = 2
              ColSpan = 1
              RowSpan = 1
              Title = 'Progress'
            end
            item
              Control = SmallStrip
              Column = 3
              ColSpan = 1
              RowSpan = 1
              Title = 'Status'
            end>
          OnResize = BoardResize
          object SmallTrend: TTMSFNCWidgetTrendIndicator
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 0
            Value = 1284.000000000000000000
            ValueFormat = '%.0n'
            DescriptionText = '+4.2 %'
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
          object SmallDial: TTMSFNCWidgetGauge
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 1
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
          object SmallRing: TTMSFNCWidgetProgress
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 2
            Value = 72.000000000000000000
            ValueFormat = '%.0f %%'
            CaptionOptions.Position = cpNone
            Border.Kind = gskNone
          end
          object SmallStrip: TTMSFNCWidgetStatusStrip
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 3
            Caption = '24 h'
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
        end
      end
    end
  end
  object MediumPanel: TPanel
    Align = alRight
    AlignWithMargins = True
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 16
    Margins.Bottom = 8
    Left = 630
    Top = 94
    Width = 384
    Height = 590
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 5
    object MediumLabel: TLabel
      Align = alTop
      Left = 0
      Top = 0
      Width = 384
      Height = 30
      Caption = 'Medium'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object MediumFrame: TPanel
      Align = alClient
      Left = 0
      Top = 30
      Width = 384
      Height = 552
      Tag = 5
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object MediumScroll: TScrollBox
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 6
        Margins.Right = 6
        Margins.Bottom = 6
        Left = 6
        Top = 6
        Width = 372
        Height = 540
        BorderStyle = bsNone
        TabOrder = 0
        object MediumBoard: TTMSFNCDashboardBoard
          Align = alTop
          Left = 0
          Top = 0
          Width = 372
          Height = 540
          TabOrder = 0
          OnLayoutChanged = BoardResize
          Columns = 4
          RowHeight = 170
          Margin = 10
          Gap = 10
          Breakpoints = <
            item
              MaxWidth = 300
              Columns = 1
            end
            item
              MaxWidth = 500
              Columns = 2
            end>
          Appearance.TilePadding = 8
          Tiles = <
            item
              Control = MediumTrend
              ColSpan = 1
              RowSpan = 1
              Title = 'Trend'
            end
            item
              Control = MediumDial
              Column = 1
              ColSpan = 1
              RowSpan = 1
              Title = 'Gauge'
            end
            item
              Control = MediumRing
              Column = 2
              ColSpan = 1
              RowSpan = 1
              Title = 'Progress'
            end
            item
              Control = MediumStrip
              Column = 3
              ColSpan = 1
              RowSpan = 1
              Title = 'Status'
            end>
          OnResize = BoardResize
          object MediumTrend: TTMSFNCWidgetTrendIndicator
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 0
            Value = 1284.000000000000000000
            ValueFormat = '%.0n'
            DescriptionText = '+4.2 %'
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
          object MediumDial: TTMSFNCWidgetGauge
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 1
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
          object MediumRing: TTMSFNCWidgetProgress
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 2
            Value = 72.000000000000000000
            ValueFormat = '%.0f %%'
            CaptionOptions.Position = cpNone
            Border.Kind = gskNone
          end
          object MediumStrip: TTMSFNCWidgetStatusStrip
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 3
            Caption = '24 h'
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
        end
      end
    end
  end
  object WidePanel: TPanel
    Align = alClient
    AlignWithMargins = True
    Margins.Left = 20
    Margins.Top = 0
    Margins.Right = 16
    Margins.Bottom = 8
    Left = 20
    Top = 94
    Width = 594
    Height = 590
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 6
    object WideLabel: TLabel
      Align = alTop
      Left = 0
      Top = 0
      Width = 594
      Height = 30
      Caption = 'Wide'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object WideFrame: TPanel
      Align = alClient
      Left = 0
      Top = 30
      Width = 594
      Height = 552
      Tag = 5
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object WideScroll: TScrollBox
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 6
        Margins.Right = 6
        Margins.Bottom = 6
        Left = 6
        Top = 6
        Width = 582
        Height = 540
        BorderStyle = bsNone
        TabOrder = 0
        object WideBoard: TTMSFNCDashboardBoard
          Align = alTop
          Left = 0
          Top = 0
          Width = 582
          Height = 540
          TabOrder = 0
          OnLayoutChanged = BoardResize
          Columns = 4
          RowHeight = 170
          Margin = 10
          Gap = 10
          Breakpoints = <
            item
              MaxWidth = 300
              Columns = 1
            end
            item
              MaxWidth = 500
              Columns = 2
            end>
          Appearance.TilePadding = 8
          Tiles = <
            item
              Control = WideTrend
              ColSpan = 1
              RowSpan = 1
              Title = 'Trend'
            end
            item
              Control = WideDial
              Column = 1
              ColSpan = 1
              RowSpan = 1
              Title = 'Gauge'
            end
            item
              Control = WideRing
              Column = 2
              ColSpan = 1
              RowSpan = 1
              Title = 'Progress'
            end
            item
              Control = WideStrip
              Column = 3
              ColSpan = 1
              RowSpan = 1
              Title = 'Status'
            end>
          OnResize = BoardResize
          object WideTrend: TTMSFNCWidgetTrendIndicator
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 0
            Value = 1284.000000000000000000
            ValueFormat = '%.0n'
            DescriptionText = '+4.2 %'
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
          object WideDial: TTMSFNCWidgetGauge
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 1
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
          object WideRing: TTMSFNCWidgetProgress
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 2
            Value = 72.000000000000000000
            ValueFormat = '%.0f %%'
            CaptionOptions.Position = cpNone
            Border.Kind = gskNone
          end
          object WideStrip: TTMSFNCWidgetStatusStrip
            Left = 0
            Top = 0
            Width = 240
            Height = 160
            TabOrder = 3
            Caption = '24 h'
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
        end
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 740
  end
end
