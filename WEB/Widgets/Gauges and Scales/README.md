# TMS FNC Dashboard Pack - Gauges and Scales (WEB)

Dials, scales, a bullet graph, a set point, an arrow, a dual gauge and a compass, all on one value.

Open `TMSWeb_FNCGaugesAndScales.dproj`.

## Try this

- Move the value in the header.
- Drag the set point.
- The logarithmic dial shows 1 to 10,000.

## In the code

`DialShape` makes a gauge half round. `Bands` gives the colored ranges, `ExtraNeedles` the second needle and `Shape` the form of a needle.
`AllowSetPointDrag` lets the user drag the set point, `OnSetPointChange` tells about it.

The form and its code are in `Shared Code\Form Unit\Widgets\Gauges and Scales`, the same for FMX, VCL and WEB.
