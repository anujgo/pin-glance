import Toybox.Application;
import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.WatchUi;

class PinGlanceApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        var view = new PinGlanceView();
        var delegate = new PinGlanceDelegate(view);
        return [view, delegate];
    }

    (:glance)
    function getGlanceView() as [GlanceView] or [GlanceView, GlanceViewDelegate] or Null {
        return [new PinGlanceGlanceView()];
    }

    // Helper to get pin count from storage
    static function getPinCount() as Lang.Number {
        var count = Storage.getValue("pinCount");
        if (count instanceof Lang.Number) {
            return count;
        }
        return 0;
    }

    // Helper to get pin name at index
    static function getPinName(index as Lang.Number) as Lang.String {
        var name = Storage.getValue("pinName_" + index);
        if (name instanceof Lang.String) {
            return name;
        }
        return "";
    }

    // Helper to get pin value at index
    static function getPinValue(index as Lang.Number) as Lang.String {
        var val = Storage.getValue("pinValue_" + index);
        if (val instanceof Lang.String) {
            return val;
        }
        return "";
    }

    // Save a pin at index
    static function savePin(index as Lang.Number, name as Lang.String, value as Lang.String) as Void {
        Storage.setValue("pinName_" + index, name);
        Storage.setValue("pinValue_" + index, value);
    }

    // Delete a pin at index and shift remaining pins down
    static function deletePin(index as Lang.Number) as Void {
        var count = getPinCount();
        for (var i = index; i < count - 1; i++) {
            Storage.setValue("pinName_" + i, getPinName(i + 1));
            Storage.setValue("pinValue_" + i, getPinValue(i + 1));
        }
        if (count > 0) {
            Storage.deleteValue("pinName_" + (count - 1));
            Storage.deleteValue("pinValue_" + (count - 1));
            Storage.setValue("pinCount", count - 1);
        }
    }
}
