import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class CharacterFactory extends WatchUi.PickerFactory {

    var _chars as Lang.String;
    private const DONE = -1;

    function initialize(chars as Lang.String) {
        PickerFactory.initialize();
        _chars = chars;
    }

    function getSize() as Lang.Number {
        return _chars.length() + 1; // +1 for OK
    }

    function getValue(index as Lang.Number) as Lang.Object or Null {
        if (index == _chars.length()) {
            return DONE;
        }
        return _chars.substring(index, index + 1);
    }

    function getDrawable(index as Lang.Number, selected as Lang.Boolean) as WatchUi.Drawable or Null {
        var text;
        if (index == _chars.length()) {
            text = "OK";
        } else {
            text = _chars.substring(index, index + 1);
        }
        return new WatchUi.Text({
            :text => text as Lang.String,
            :color => Graphics.COLOR_WHITE,
            :font => Graphics.FONT_LARGE,
            :locX => WatchUi.LAYOUT_HALIGN_CENTER,
            :locY => WatchUi.LAYOUT_VALIGN_CENTER
        });
    }

    function isDone(value as Lang.Object) as Lang.Boolean {
        return value == DONE;
    }
}
