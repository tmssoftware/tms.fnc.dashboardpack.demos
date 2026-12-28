# TMS FNC Dashboard Pack - Trends and KPIs (WEB)

Figures with their history: KPI cards, sparklines, a trend indicator, distributions and a ranking list.

Open `TMSWeb_FNCTrendsAndKPIs.dproj`.

## Try this

- Choose New values and see the change, the history and the ranks follow.
- Point at a line, a bar or a step of the funnel to read its value.

## In the code

`ShowCard` gives a card its history, its previous value and its value.
`PreviousRank` tells the ranking list who went up or down.
`ShowTarget` adds a target to a card, `ShowHoverValue` the value under the mouse.

The form and its code are in `Shared Code\Form Unit\Widgets\Trends and KPIs`, the same for FMX, VCL and WEB.
