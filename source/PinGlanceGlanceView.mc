import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

(:glance)
class PinGlanceGlanceView extends WatchUi.GlanceView {

    function initialize() {
        GlanceView.initialize();
    }

    function onUpdate(dc as Dc) as Void {
        var count = PinGlanceApp.getPinCount();

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(0, dc.getHeight() / 2 - 24, Graphics.FONT_GLANCE, "PIN Glance", Graphics.TEXT_JUSTIFY_LEFT);

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        var msg = count + " PIN" + (count != 1 ? "s" : "") + " stored";
        dc.drawText(0, dc.getHeight() / 2 + 4, Graphics.FONT_GLANCE, msg, Graphics.TEXT_JUSTIFY_LEFT);
    }
}
