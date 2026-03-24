import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class NamePicker extends WatchUi.Picker {

    var _curString as Lang.String;
    var _title as WatchUi.Text;
    var _factory as CharacterFactory;

    function initialize(prompt as Lang.String) {
        _curString = "";
        _factory = new CharacterFactory("ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 ");
        _title = new WatchUi.Text({
            :text => prompt,
            :color => Graphics.COLOR_WHITE,
            :font => Graphics.FONT_SMALL,
            :locX => WatchUi.LAYOUT_HALIGN_CENTER,
            :locY => WatchUi.LAYOUT_VALIGN_BOTTOM
        });
        Picker.initialize({:title => _title, :pattern => [_factory]});
    }

    function addCharacter(c as Lang.String) as Void {
        _curString += c;
        _title.setText("Name: " + _curString);
    }

    function removeCharacter() as Void {
        if (_curString.length() > 0) {
            _curString = _curString.substring(0, _curString.length() - 1) as Lang.String;
            if (_curString.length() > 0) {
                _title.setText("Name: " + _curString);
            } else {
                _title.setText("Name:");
            }
        }
    }

    function getString() as Lang.String {
        return _curString;
    }
}

class NamePickerDelegate extends WatchUi.PickerDelegate {

    var _picker as NamePicker;
    var _view as PinGlanceView;

    function initialize(picker as NamePicker, view as PinGlanceView) {
        PickerDelegate.initialize();
        _picker = picker;
        _view = view;
    }

    function onAccept(values as Lang.Array) as Lang.Boolean {
        var val = values[0];
        if (_picker._factory.isDone(val)) {
            if (_picker.getString().length() > 0) {
                // Name is done, now enter PIN value
                var pinPicker = new PinValuePicker("PIN:");
                WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
                WatchUi.pushView(pinPicker, new PinValuePickerDelegate(pinPicker, _picker.getString(), _view), WatchUi.SLIDE_UP);
            }
        } else {
            _picker.addCharacter(val as Lang.String);
        }
        return true;
    }

    function onCancel() as Lang.Boolean {
        if (_picker.getString().length() == 0) {
            WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
        } else {
            _picker.removeCharacter();
        }
        return true;
    }
}
