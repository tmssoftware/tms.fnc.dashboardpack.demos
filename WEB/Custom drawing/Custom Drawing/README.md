# TMS FNC Dashboard Pack - Custom Drawing (WEB)

The gauge as it comes, next to one the demo draws itself.

Open `TMSWeb_FNCCustomDrawing.dproj`.

## Try this

- Switch the face, the rim, the numbers and the needle on and off.

## In the code

`OnBeforeDraw` with `ADefaultDraw := False` and the `TTMSFNCGraphics` calls.

The form and its code are in `Shared Code\Form Unit\Custom drawing\Custom Drawing`, the same for FMX, VCL and WEB.
