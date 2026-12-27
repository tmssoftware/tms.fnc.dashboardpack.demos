# TMS FNC Dashboard Pack - Dashboard Board (WEB)

A board your users arrange themselves.

Open `TMSWeb_FNCDashboardBoard.dproj`.

## Try this

- Drag a tile, pull its corner, hide it and show it again at the bottom.
- The gauge is locked: the other tiles go around it.
- Make the window narrow and move a tile: that width keeps a layout of its own.
- **Save layout**, change something, **Load layout**.
- **Use** shows the board as your users see it.

## In the code

`EditMode`, `SaveLayoutToFile`, `LoadLayoutFromFile` and `Locked` of a tile do the work. The board scrolls and shows the bar with the hidden tiles
itself.

The form and its code are in `Shared Code\Form Unit\Dashboard board\Dashboard Board`, the same for FMX, VCL and WEB.
