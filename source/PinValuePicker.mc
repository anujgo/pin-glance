import Toybox.Application.Storage;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class PinValuePicker extends WatchUi.Picker {

    var _curString as Lang.String;
    var _title as WatchUi.Text;
    var _factory as CharacterFactory;

    function initialize(prompt as Lang.String) {
        _curString = "";
        _factory = new CharacterFactory("0123456789");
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
        _title.setText("PIN: " + _curString);
    }

    function removeCharacter() as Void {
        if (_curString.length() > 0) {
            _curString = _curString.substring(0, _curString.length() - 1) as Lang.String;
            if (_curString.length() > 0) {
                _title.setText("PIN: " + _curString);
            } else {
                _title.setText("PIN:");
            }
        }
    }

    function getString() as Lang.String {
        return _curString;
    }
}

class PinValuePickerDelegate extends WatchUi.PickerDelegate {

    var _picker as PinValuePicker;
    var _name as Lang.String;
    var _view as PinGlanceView;

    function initialize(picker as PinValuePicker, name as Lang.String, view as PinGlanceView) {
        PickerDelegate.initialize();
        _picker = picker;
        _name = name;
        _view = view;
    }

    function onAccept(values as Lang.Array) as Lang.Boolean {
        var val = values[0];
        if (_picker._factory.isDone(val)) {
            if (_picker.getString().length() > 0) {
                // Save the PIN
                var count = PinGlanceApp.getPinCount();
                PinGlanceApp.savePin(count, _name, _picker.getString());
                Storage.setValue("pinCount", count + 1);
                // Pop pin picker and menu
                WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
                WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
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
