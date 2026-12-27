object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Themes and Look'
  ClientHeight = 740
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
      Caption = 'Themes and look'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object LookSwitch: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 200
      Top = 0
      Width = 220
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object LookClassicLookButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 0
        Top = 0
        Width = 110
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Classic look'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = LookButtonClick
      end
      object LookModernLookButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 110
        Top = 0
        Width = 110
        Height = 32
        Tag = 4
        BorderStyle = bsNone
        Caption = 'Modern look'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = LookButtonClick
      end
    end
    object HeaderTools: TPanel
      Align = alRight
      Left = 990
      Top = 0
      Width = 290
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object ValuePanel: TPanel
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 6
        Left = 12
        Top = 0
        Width = 150
        Height = 44
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object ValueLabel: TLabel
          Align = alTop
          Left = 0
          Top = 0
          Width = 150
          Height = 16
          Tag = 1
          Caption = 'Value '#183' 45 %'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object ValueBar: TTrackBar
          Align = alTop
          Left = 0
          Top = 16
          Width = 150
          Height = 28
          TabOrder = 0
          Min = 0
          Max = 100
          Position = 45
          OnChange = ValueBarChange
        end
      end
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 174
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
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 660
    BorderStyle = bsNone
    TabOrder = 2
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 660
      TabOrder = 0
      Tiles = <
        item
          Control = Theme1Board
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Theme2Board
          Column = 4
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Theme3Board
          Column = 8
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Theme4Board
          Row = 1
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Theme5Board
          Column = 4
          Row = 1
          ColSpan = 4
          RowSpan = 1
        end
        item
          Control = Theme6Board
          Column = 8
          Row = 1
          ColSpan = 4
          RowSpan = 1
        end>
      Columns = 12
      RowHeight = 300
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 620
          Columns = 4
        end
        item
          MaxWidth = 980
          Columns = 8
        end>
      Appearance.TilePadding = 1
      object Theme1Board: TTMSFNCDashboardBoard
        Left = 0
        Top = 0
        Width = 100
        Height = 24
        TabOrder = 0
        Columns = 3
        RowHeight = 124
        Gap = 10
        Margin = 12
        Appearance.TileStroke.Kind = gskNone
        Appearance.TilePadding = 0
        Tiles = <
          item
            Control = Theme1Gauge
            ColSpan = 1
            RowSpan = 1
            Title = 'Fluent Light'
          end
          item
            Control = Theme1Card
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme1Ring
            Column = 2
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme1Bullet
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme1Spark
            Column = 1
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme1Strip
            Column = 2
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end>
        ThemeName = 'Fluent Light'
        object Theme1Gauge: TTMSFNCWidgetGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          Value = 45.000000000000000000
          DialText = '%'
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
          ThemeName = 'Fluent Light'
        end
        object Theme1Card: TTMSFNCWidgetKPICard
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 1
          Title = 'Revenue'
          Value = 48200.000000000000000000
          PreviousValue = 43000.000000000000000000
          Formatting.Abbreviate = True
          Formatting.Decimals = 1
          Formatting.Prefix = #8364' '
          AddToHistory = False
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
          ThemeName = 'Fluent Light'
        end
        object Theme1Ring: TTMSFNCWidgetProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
          Value = 45.000000000000000000
          ValueFormat = '%.0f %%'
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
          ThemeName = 'Fluent Light'
        end
        object Theme1Bullet: TTMSFNCWidgetBulletGraph
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Title = 'Target'
          Value = 45.000000000000000000
          Target = 70.000000000000000000
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 50.000000000000000000
              Kind = wbkBad
            end
            item
              StartValue = 50.000000000000000000
              EndValue = 75.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 75.000000000000000000
              EndValue = 100.000000000000000000
              Kind = wbkGood
            end>
          Border.Kind = gskNone
          ThemeName = 'Fluent Light'
        end
        object Theme1Spark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 4
          Appearance.Kind = spkArea
          Values = <
            item
              Value = 20.000000000000000000
            end
            item
              Value = 34.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 30.000000000000000000
            end
            item
              Value = 38.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 46.000000000000000000
            end
            item
              Value = 28.000000000000000000
            end
            item
              Value = 24.000000000000000000
            end
            item
              Value = 33.000000000000000000
            end>
          Border.Kind = gskNone
          ThemeName = 'Fluent Light'
        end
        object Theme1Strip: TTMSFNCWidgetStatusStrip
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 5
          Caption = 'Uptime'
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
          ThemeName = 'Fluent Light'
        end
      end
      object Theme2Board: TTMSFNCDashboardBoard
        Left = 0
        Top = 0
        Width = 100
        Height = 24
        TabOrder = 1
        Columns = 3
        RowHeight = 124
        Gap = 10
        Margin = 12
        Appearance.TileStroke.Kind = gskNone
        Appearance.TilePadding = 0
        Tiles = <
          item
            Control = Theme2Gauge
            ColSpan = 1
            RowSpan = 1
            Title = 'Fluent Dark'
          end
          item
            Control = Theme2Card
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme2Ring
            Column = 2
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme2Bullet
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme2Spark
            Column = 1
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme2Strip
            Column = 2
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end>
        ThemeName = 'Fluent Dark'
        object Theme2Gauge: TTMSFNCWidgetGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          Value = 45.000000000000000000
          DialText = '%'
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
          ThemeName = 'Fluent Dark'
        end
        object Theme2Card: TTMSFNCWidgetKPICard
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 1
          Title = 'Revenue'
          Value = 48200.000000000000000000
          PreviousValue = 43000.000000000000000000
          Formatting.Abbreviate = True
          Formatting.Decimals = 1
          Formatting.Prefix = #8364' '
          AddToHistory = False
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
          ThemeName = 'Fluent Dark'
        end
        object Theme2Ring: TTMSFNCWidgetProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
          Value = 45.000000000000000000
          ValueFormat = '%.0f %%'
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
          ThemeName = 'Fluent Dark'
        end
        object Theme2Bullet: TTMSFNCWidgetBulletGraph
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Title = 'Target'
          Value = 45.000000000000000000
          Target = 70.000000000000000000
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 50.000000000000000000
              Kind = wbkBad
            end
            item
              StartValue = 50.000000000000000000
              EndValue = 75.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 75.000000000000000000
              EndValue = 100.000000000000000000
              Kind = wbkGood
            end>
          Border.Kind = gskNone
          ThemeName = 'Fluent Dark'
        end
        object Theme2Spark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 4
          Appearance.Kind = spkArea
          Values = <
            item
              Value = 20.000000000000000000
            end
            item
              Value = 34.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 30.000000000000000000
            end
            item
              Value = 38.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 46.000000000000000000
            end
            item
              Value = 28.000000000000000000
            end
            item
              Value = 24.000000000000000000
            end
            item
              Value = 33.000000000000000000
            end>
          Border.Kind = gskNone
          ThemeName = 'Fluent Dark'
        end
        object Theme2Strip: TTMSFNCWidgetStatusStrip
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 5
          Caption = 'Uptime'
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
          ThemeName = 'Fluent Dark'
        end
      end
      object Theme3Board: TTMSFNCDashboardBoard
        Left = 0
        Top = 0
        Width = 100
        Height = 24
        TabOrder = 2
        Columns = 3
        RowHeight = 124
        Gap = 10
        Margin = 12
        Appearance.TileStroke.Kind = gskNone
        Appearance.TilePadding = 0
        Tiles = <
          item
            Control = Theme3Gauge
            ColSpan = 1
            RowSpan = 1
            Title = 'Windows 11 Light'
          end
          item
            Control = Theme3Card
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme3Ring
            Column = 2
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme3Bullet
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme3Spark
            Column = 1
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme3Strip
            Column = 2
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end>
        ThemeName = 'Windows11 Modern Light'
        object Theme3Gauge: TTMSFNCWidgetGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          Value = 45.000000000000000000
          DialText = '%'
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
          ThemeName = 'Windows11 Modern Light'
        end
        object Theme3Card: TTMSFNCWidgetKPICard
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 1
          Title = 'Revenue'
          Value = 48200.000000000000000000
          PreviousValue = 43000.000000000000000000
          Formatting.Abbreviate = True
          Formatting.Decimals = 1
          Formatting.Prefix = #8364' '
          AddToHistory = False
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
          ThemeName = 'Windows11 Modern Light'
        end
        object Theme3Ring: TTMSFNCWidgetProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
          Value = 45.000000000000000000
          ValueFormat = '%.0f %%'
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
          ThemeName = 'Windows11 Modern Light'
        end
        object Theme3Bullet: TTMSFNCWidgetBulletGraph
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Title = 'Target'
          Value = 45.000000000000000000
          Target = 70.000000000000000000
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 50.000000000000000000
              Kind = wbkBad
            end
            item
              StartValue = 50.000000000000000000
              EndValue = 75.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 75.000000000000000000
              EndValue = 100.000000000000000000
              Kind = wbkGood
            end>
          Border.Kind = gskNone
          ThemeName = 'Windows11 Modern Light'
        end
        object Theme3Spark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 4
          Appearance.Kind = spkArea
          Values = <
            item
              Value = 20.000000000000000000
            end
            item
              Value = 34.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 30.000000000000000000
            end
            item
              Value = 38.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 46.000000000000000000
            end
            item
              Value = 28.000000000000000000
            end
            item
              Value = 24.000000000000000000
            end
            item
              Value = 33.000000000000000000
            end>
          Border.Kind = gskNone
          ThemeName = 'Windows11 Modern Light'
        end
        object Theme3Strip: TTMSFNCWidgetStatusStrip
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 5
          Caption = 'Uptime'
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
          ThemeName = 'Windows11 Modern Light'
        end
      end
      object Theme4Board: TTMSFNCDashboardBoard
        Left = 0
        Top = 0
        Width = 100
        Height = 24
        TabOrder = 3
        Columns = 3
        RowHeight = 124
        Gap = 10
        Margin = 12
        Appearance.TileStroke.Kind = gskNone
        Appearance.TilePadding = 0
        Tiles = <
          item
            Control = Theme4Gauge
            ColSpan = 1
            RowSpan = 1
            Title = 'Material 3 Light'
          end
          item
            Control = Theme4Card
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme4Ring
            Column = 2
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme4Bullet
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme4Spark
            Column = 1
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme4Strip
            Column = 2
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end>
        ThemeName = 'Material 3 Light'
        object Theme4Gauge: TTMSFNCWidgetGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          Value = 45.000000000000000000
          DialText = '%'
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
          ThemeName = 'Material 3 Light'
        end
        object Theme4Card: TTMSFNCWidgetKPICard
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 1
          Title = 'Revenue'
          Value = 48200.000000000000000000
          PreviousValue = 43000.000000000000000000
          Formatting.Abbreviate = True
          Formatting.Decimals = 1
          Formatting.Prefix = #8364' '
          AddToHistory = False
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
          ThemeName = 'Material 3 Light'
        end
        object Theme4Ring: TTMSFNCWidgetProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
          Value = 45.000000000000000000
          ValueFormat = '%.0f %%'
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
          ThemeName = 'Material 3 Light'
        end
        object Theme4Bullet: TTMSFNCWidgetBulletGraph
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Title = 'Target'
          Value = 45.000000000000000000
          Target = 70.000000000000000000
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 50.000000000000000000
              Kind = wbkBad
            end
            item
              StartValue = 50.000000000000000000
              EndValue = 75.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 75.000000000000000000
              EndValue = 100.000000000000000000
              Kind = wbkGood
            end>
          Border.Kind = gskNone
          ThemeName = 'Material 3 Light'
        end
        object Theme4Spark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 4
          Appearance.Kind = spkArea
          Values = <
            item
              Value = 20.000000000000000000
            end
            item
              Value = 34.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 30.000000000000000000
            end
            item
              Value = 38.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 46.000000000000000000
            end
            item
              Value = 28.000000000000000000
            end
            item
              Value = 24.000000000000000000
            end
            item
              Value = 33.000000000000000000
            end>
          Border.Kind = gskNone
          ThemeName = 'Material 3 Light'
        end
        object Theme4Strip: TTMSFNCWidgetStatusStrip
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 5
          Caption = 'Uptime'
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
          ThemeName = 'Material 3 Light'
        end
      end
      object Theme5Board: TTMSFNCDashboardBoard
        Left = 0
        Top = 0
        Width = 100
        Height = 24
        TabOrder = 4
        Columns = 3
        RowHeight = 124
        Gap = 10
        Margin = 12
        Appearance.TileStroke.Kind = gskNone
        Appearance.TilePadding = 0
        Tiles = <
          item
            Control = Theme5Gauge
            ColSpan = 1
            RowSpan = 1
            Title = 'Office 2019'
          end
          item
            Control = Theme5Card
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme5Ring
            Column = 2
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme5Bullet
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme5Spark
            Column = 1
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme5Strip
            Column = 2
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end>
        ThemeName = 'Office 2019 White'
        object Theme5Gauge: TTMSFNCWidgetGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          Value = 45.000000000000000000
          DialText = '%'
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
          ThemeName = 'Office 2019 White'
        end
        object Theme5Card: TTMSFNCWidgetKPICard
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 1
          Title = 'Revenue'
          Value = 48200.000000000000000000
          PreviousValue = 43000.000000000000000000
          Formatting.Abbreviate = True
          Formatting.Decimals = 1
          Formatting.Prefix = #8364' '
          AddToHistory = False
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
          ThemeName = 'Office 2019 White'
        end
        object Theme5Ring: TTMSFNCWidgetProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
          Value = 45.000000000000000000
          ValueFormat = '%.0f %%'
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
          ThemeName = 'Office 2019 White'
        end
        object Theme5Bullet: TTMSFNCWidgetBulletGraph
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Title = 'Target'
          Value = 45.000000000000000000
          Target = 70.000000000000000000
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 50.000000000000000000
              Kind = wbkBad
            end
            item
              StartValue = 50.000000000000000000
              EndValue = 75.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 75.000000000000000000
              EndValue = 100.000000000000000000
              Kind = wbkGood
            end>
          Border.Kind = gskNone
          ThemeName = 'Office 2019 White'
        end
        object Theme5Spark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 4
          Appearance.Kind = spkArea
          Values = <
            item
              Value = 20.000000000000000000
            end
            item
              Value = 34.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 30.000000000000000000
            end
            item
              Value = 38.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 46.000000000000000000
            end
            item
              Value = 28.000000000000000000
            end
            item
              Value = 24.000000000000000000
            end
            item
              Value = 33.000000000000000000
            end>
          Border.Kind = gskNone
          ThemeName = 'Office 2019 White'
        end
        object Theme5Strip: TTMSFNCWidgetStatusStrip
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 5
          Caption = 'Uptime'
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
          ThemeName = 'Office 2019 White'
        end
      end
      object Theme6Board: TTMSFNCDashboardBoard
        Left = 0
        Top = 0
        Width = 100
        Height = 24
        TabOrder = 5
        Columns = 3
        RowHeight = 124
        Gap = 10
        Margin = 12
        Appearance.TileStroke.Kind = gskNone
        Appearance.TilePadding = 0
        Tiles = <
          item
            Control = Theme6Gauge
            ColSpan = 1
            RowSpan = 1
            Title = 'High contrast'
          end
          item
            Control = Theme6Card
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme6Ring
            Column = 2
            ColSpan = 1
            RowSpan = 1
            Title = ' '
          end
          item
            Control = Theme6Bullet
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme6Spark
            Column = 1
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme6Strip
            Column = 2
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end>
        ThemeName = 'High Contrast Black'
        object Theme6Gauge: TTMSFNCWidgetGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          Value = 45.000000000000000000
          DialText = '%'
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
          ThemeName = 'High Contrast Black'
        end
        object Theme6Card: TTMSFNCWidgetKPICard
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 1
          Title = 'Revenue'
          Value = 48200.000000000000000000
          PreviousValue = 43000.000000000000000000
          Formatting.Abbreviate = True
          Formatting.Decimals = 1
          Formatting.Prefix = #8364' '
          AddToHistory = False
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
          ThemeName = 'High Contrast Black'
        end
        object Theme6Ring: TTMSFNCWidgetProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
          Value = 45.000000000000000000
          ValueFormat = '%.0f %%'
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
          ThemeName = 'High Contrast Black'
        end
        object Theme6Bullet: TTMSFNCWidgetBulletGraph
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Title = 'Target'
          Value = 45.000000000000000000
          Target = 70.000000000000000000
          Bands.Items = <
            item
              StartValue = 0.000000000000000000
              EndValue = 50.000000000000000000
              Kind = wbkBad
            end
            item
              StartValue = 50.000000000000000000
              EndValue = 75.000000000000000000
              Kind = wbkWarning
            end
            item
              StartValue = 75.000000000000000000
              EndValue = 100.000000000000000000
              Kind = wbkGood
            end>
          Border.Kind = gskNone
          ThemeName = 'High Contrast Black'
        end
        object Theme6Spark: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 4
          Appearance.Kind = spkArea
          Values = <
            item
              Value = 20.000000000000000000
            end
            item
              Value = 34.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 30.000000000000000000
            end
            item
              Value = 38.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 46.000000000000000000
            end
            item
              Value = 28.000000000000000000
            end
            item
              Value = 24.000000000000000000
            end
            item
              Value = 33.000000000000000000
            end>
          Border.Kind = gskNone
          ThemeName = 'High Contrast Black'
        end
        object Theme6Strip: TTMSFNCWidgetStatusStrip
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 5
          Caption = 'Uptime'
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
          ThemeName = 'High Contrast Black'
        end
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 680
  end
end
