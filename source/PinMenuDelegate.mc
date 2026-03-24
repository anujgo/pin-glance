import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.WatchUi;

class PinMenuDelegate extends WatchUi.Menu2InputDelegate {

    var _view as PinGlanceView;

    function initialize(view as PinGlanceView) {
        Menu2InputDelegate.initialize();
        _view = view;
    }

    function onSelect(item as WatchUi.MenuItem) as Void {
        var id = item.getId();

        if (id == :addPin) {
            var count = PinGlanceApp.getPinCount();
            if (count >= 8) {
                // Max 8 PINs
                WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
                return;
            }
            // Start name entry flow
            var picker = new NamePicker("Name:");
            WatchUi.pushView(picker, new NamePickerDelegate(picker, _view), WatchUi.SLIDE_UP);
        } else if (id == :deletePin) {
            // Show list of PINs to delete
            var count = PinGlanceApp.getPinCount();
            var deleteMenu = new WatchUi.Menu2({:title => "Delete PIN"});
            for (var i = 0; i < count; i++) {
                var name = PinGlanceApp.getPinName(i);
                var value = PinGlanceApp.getPinValue(i);
                deleteMenu.addItem(new WatchUi.MenuItem(name, value, i, null));
            }
            WatchUi.pushView(deleteMenu, new DeletePinDelegate(_view), WatchUi.SLIDE_UP);
        } else if (id == :deleteAll) {
            var count = PinGlanceApp.getPinCount();
            for (var i = 0; i < count; i++) {
                Storage.deleteValue("pinName_" + i);
                Storage.deleteValue("pinValue_" + i);
            }
            Storage.setValue("pinCount", 0);
            _view._currentIndex = 0;
            WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
        }
    }
}

class DeletePinDelegate extends WatchUi.Menu2InputDelegate {

    var _view as PinGlanceView;

    function initialize(view as PinGlanceView) {
        Menu2InputDelegate.initialize();
        _view = view;
    }

    function onSelect(item as WatchUi.MenuItem) as Void {
        var index = item.getId() as Lang.Number;
        PinGlanceApp.deletePin(index);
        _view._currentIndex = 0;
        // Pop delete menu and main menu
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
    }
}
