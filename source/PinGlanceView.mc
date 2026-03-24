import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class PinGlanceView extends WatchUi.View {

    var _currentIndex as Lang.Number;

    function initialize() {
        View.initialize();
        _currentIndex = 0;
    }

    function onShow() as Void {
        var count = PinGlanceApp.getPinCount();
        if (_currentIndex >= count) {
            _currentIndex = 0;
        }
    }

    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var w = dc.getWidth();
        var h = dc.getHeight();
        var centerX = w / 2;
        var centerY = h / 2;
        var count = PinGlanceApp.getPinCount();

        if (count == 0) {
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, centerY - 20, Graphics.FONT_SMALL, "No PINs", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(centerX, centerY + 10, Graphics.FONT_TINY, "Press MENU", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(centerX, centerY + 35, Graphics.FONT_TINY, "to add", Graphics.TEXT_JUSTIFY_CENTER);
            return;
        }

        if (_currentIndex >= count) {
            _currentIndex = 0;
        }

        var name = PinGlanceApp.getPinName(_currentIndex);
        var value = PinGlanceApp.getPinValue(_currentIndex);

        // Page indicator
        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, 20, Graphics.FONT_XTINY, (_currentIndex + 1) + " / " + count, Graphics.TEXT_JUSTIFY_CENTER);

        // PIN name
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, centerY - 35, Graphics.FONT_SMALL, name, Graphics.TEXT_JUSTIFY_CENTER);

        // PIN value
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, centerY, Graphics.FONT_NUMBER_MILD, value, Graphics.TEXT_JUSTIFY_CENTER);

        // Hint
        if (count > 1) {
            dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, h - 45, Graphics.FONT_XTINY, "UP/DOWN to scroll", Graphics.TEXT_JUSTIFY_CENTER);
        }
    }

    function nextPin() as Void {
        var count = PinGlanceApp.getPinCount();
        if (count > 0) {
            _currentIndex = (_currentIndex + 1) % count;
            WatchUi.requestUpdate();
        }
    }

    function previousPin() as Void {
        var count = PinGlanceApp.getPinCount();
        if (count > 0) {
            _currentIndex = (_currentIndex - 1 + count) % count;
            WatchUi.requestUpdate();
        }
    }
}
