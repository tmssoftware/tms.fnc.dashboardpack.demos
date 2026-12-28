object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Number Formatting'
  ClientHeight = 730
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
      Caption = 'Number formatting'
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
  object ValueStrip: TPanel
    Align = alTop
    Left = 0
    Top = 57
    Width = 1280
    Height = 72
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object ValuePanel: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 14
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 20
      Top = 14
      Width = 230
      Height = 56
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object ValueLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 0
        Width = 230
        Height = 18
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
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 22
        Width = 230
        Height = 28
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Text = '1234567.89'
        OnChange = ValueEditChange
      end
    end
    object HintLabel: TLabel
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 34
      Margins.Right = 20
      Margins.Bottom = 0
      Left = 274
      Top = 34
      Width = 980
      Height = 30
      Tag = 1
      Caption = 'One value, six formats. Type another number to see all of them change.'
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
    Width = 1280
    Height = 620
    BorderStyle = bsNone
    TabOrder = 3
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 620
      TabOrder = 0
      Tiles = <
        item
          Control = Card1
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Card2
          Column = 4
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Card3
          Column = 8
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Card4
          Row = 1
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Card5
          Column = 4
          Row = 1
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Card6
          Column = 8
          Row = 1
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Card
          Row = 2
          ColSpan = 4
          RowSpan = 2
          Title = 'KPI card'
        end
        item
          Control = Trend
          Column = 4
          Row = 2
          ColSpan = 4
          RowSpan = 2
          Title = 'Trend indicator'
        end
        item
          Control = Bullet
          Column = 8
          Row = 2
          ColSpan = 4
          RowSpan = 2
          Title = 'Bullet graph'
        end>
      Columns = 12
      RowHeight = 118
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 700
          Columns = 4
        end>
      object Card1: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 0
        Title = 'Decimals 0'
        Value = 1234567.889999999897554517
        ShowDelta = False
        ShowSparkline = False
        Stroke.Kind = gskNone
        Formatting.Decimals = 0
      end
      object Card2: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 1
        Title = 'Decimals 2'
        Value = 1234567.889999999897554517
        ShowDelta = False
        ShowSparkline = False
        Stroke.Kind = gskNone
        Formatting.Decimals = 2
      end
      object Card3: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 2
        Title = 'Abbreviate'
        Value = 1234567.889999999897554517
        ShowDelta = False
        ShowSparkline = False
        Stroke.Kind = gskNone
        Formatting.Abbreviate = True
        Formatting.Decimals = 1
      end
      object Card4: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 3
        Title = 'Prefix "'#8364' ", Decimals 0'
        Value = 1234567.889999999897554517
        ShowDelta = False
        ShowSparkline = False
        Stroke.Kind = gskNone
        Formatting.Prefix = #8364' '
        Formatting.Decimals = 0
      end
      object Card5: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 4
        Title = 'Suffix " kWh", Decimals 0'
        Value = 1234567.889999999897554517
        ShowDelta = False
        ShowSparkline = False
        Stroke.Kind = gskNone
        Formatting.Suffix = ' kWh'
        Formatting.Decimals = 0
      end
      object Card6: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 5
        Title = 'Prefix "'#8364' " and Abbreviate'
        Value = 1234567.889999999897554517
        ShowDelta = False
        ShowSparkline = False
        Stroke.Kind = gskNone
        Formatting.Prefix = #8364' '
        Formatting.Abbreviate = True
        Formatting.Decimals = 1
      end
      object Card: TTMSFNCWidgetKPICard
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 6
        Title = 'Revenue'
        Value = 1234567.889999999897554517
        PreviousValue = 1100000.000000000000000000
        DeltaCaption = 'vs last month'
        Formatting.Prefix = #8364' '
        Formatting.Abbreviate = True
        Formatting.Decimals = 1
        AddToHistory = False
        History = <
          item
            Value = 880.000000000000000000
          end
          item
            Value = 930.000000000000000000
          end
          item
            Value = 905.000000000000000000
          end
          item
            Value = 980.000000000000000000
          end
          item
            Value = 1010.000000000000000000
          end
          item
            Value = 1002.000000000000000000
          end
          item
            Value = 1075.000000000000000000
          end
          item
            Value = 1120.000000000000000000
          end
          item
            Value = 1098.000000000000000000
          end
          item
            Value = 1170.000000000000000000
          end
          item
            Value = 1190.000000000000000000
          end
          item
            Value = 1234.000000000000000000
          end>
        Stroke.Kind = gskNone
      end
      object Trend: TTMSFNCWidgetTrendIndicator
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 7
        Value = 1234567.889999999897554517
        ValueFormat = '%.0n'
        Formatting.Decimals = 0
        DescriptionText = '+1.9 %'
        Values = <
          item
            Value = 880.000000000000000000
          end
          item
            Value = 930.000000000000000000
          end
          item
            Value = 905.000000000000000000
          end
          item
            Value = 980.000000000000000000
          end
          item
            Value = 1010.000000000000000000
          end
          item
            Value = 1002.000000000000000000
          end
          item
            Value = 1075.000000000000000000
          end
          item
            Value = 1120.000000000000000000
          end
          item
            Value = 1098.000000000000000000
          end
          item
            Value = 1170.000000000000000000
          end
          item
            Value = 1190.000000000000000000
          end
          item
            Value = 1234.000000000000000000
          end>
        Border.Kind = gskNone
      end
      object Bullet: TTMSFNCWidgetBulletGraph
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 8
        Title = 'Value'
        Value = 1234567.889999999897554517
        Maximum = 2000000.000000000000000000
        Target = 1500000.000000000000000000
        Formatting.Prefix = #8364' '
        Formatting.Abbreviate = True
        Formatting.Decimals = 1
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 1000000.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 1000000.000000000000000000
            EndValue = 1500000.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 1500000.000000000000000000
            EndValue = 2000000.000000000000000000
            Kind = wbkGood
          end>
        Border.Kind = gskNone
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 670
  end
end
