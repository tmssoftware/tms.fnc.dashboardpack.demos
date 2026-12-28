# TMS FNC Dashboard Pack - Status and Displays (WEB)

Status lights, a status strip, a state timeline, an alarm list, and LCD, LED and matrix displays.

Open `TMSWeb_FNCStatusAndDisplays.dproj`.

## Try this

- Set a state and click a block of the strip. A warning or an error also comes into the alarm list.
- Acknowledge an alarm, and point at a bar of the timeline to read it.
- Type a text for the matrix label and let it scroll.

## In the code

A status comes from `State`, or from `Value` and `Bands`. `Push` puts an alarm in the list.

The form and its code are in `Shared Code\Form Unit\Widgets\Status and Displays`, the same for FMX, VCL and WEB.
