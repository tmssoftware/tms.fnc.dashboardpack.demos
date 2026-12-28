# TMS FNC Dashboard Pack demos

Every demo exists for FMX, VCL and WEB, in the same folder of each: `FMX\<group>\<demo>`, `VCL\<group>\<demo>` and
`WEB\<group>\<demo>`. They need TMS FNC Core and TMS FNC Dashboard Pack, nothing else. Start with **Widget Explorer**.

## Start here

| Demo | What it shows |
|---|---|
| Widget Explorer | Every widget of the pack on one page. Choose one, move its settings, load a ready-made example and copy the code of what you changed. |
| Themes and Look | The same six widgets in six themes, side by side, in the classic and the modern look. |

## Widgets

| Demo | What it shows |
|---|---|
| Gauges and Scales | Dials, scales, a bullet graph, a set point, an arrow, a dual gauge and a compass, all on one value. |
| Progress | Progress with one value, with several, and of unknown length. |
| Trends and KPIs | Figures with their history: KPI cards, sparklines, a trend indicator, distributions and a ranking list. |
| Status and Displays | Status lights, a status strip, a state timeline, an alarm list, and LCD, LED and matrix displays. |

## Dashboard board

| Demo | What it shows |
|---|---|
| Dashboard Board | A board your users arrange themselves. |
| Every Screen Size | One board at three widths: four columns, two columns, one column. |

## Data and values

| Demo | What it shows |
|---|---|
| Data Binding | A gauge, a bullet graph and a sparkline that read one data set. |
| Ranges and Bands | One list of bands gives every widget its good, warning and bad ranges. |
| Number Formatting | One value written in six ways. |
| Live Values | Values that keep coming, animated. |

## Custom drawing

| Demo | What it shows |
|---|---|
| Custom Drawing | The gauge as it comes, next to one the demo draws itself. |

## Real-world cases

| Demo | What it shows |
|---|---|
| Energy Control Room | The control room of a power company on four pages: overview, sites, alarms and limits. |
| Finance and Sales Cockpit | The results of a company on four pages: company, budget, region and orders. |

## Demos of earlier versions

These five folders, directly under `FMX`, `VCL` and `WEB`, are the demos from before the groups. They still work; for a
new start, use the demo next to them.

| Earlier demo | Now |
|---|---|
| Gauges and Scales | `Widgets\Gauges and Scales` |
| Operations Dashboard | `Dashboard board\Dashboard Board` |
| Progress | `Widgets\Progress` |
| Status and Devices | `Widgets\Status and Displays` |
| Trends and KPIs | `Widgets\Trends and KPIs` |

## How they are built

- `Shared Code\Form Unit\<group>\<demo>` holds the form (`UDemo.fmx` for FMX, `UDemo.dfm` for VCL and WEB) and its code.
  Open the form in the designer: the widgets and their settings are on it.
- `Shared Code\Business Logic\Demo Page` gives the buttons, labels and boxes around the widgets the colors of the theme.
  A form without it works the same.
- `Shared Code\Business Logic` also holds the sample data.
- `LCL` holds the demos for Lazarus.
