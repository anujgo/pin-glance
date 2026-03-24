import Toybox.Lang;
import Toybox.WatchUi;

class PinGlanceDelegate extends WatchUi.BehaviorDelegate {

    var _view as PinGlanceView;

    function initialize(view as PinGlanceView) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    function onNextPage() as Lang.Boolean {
        _view.nextPin();
        return true;
    }

    function onPreviousPage() as Lang.Boolean {
        _view.previousPin();
        return true;
    }

    function onMenu() as Lang.Boolean {
        var menu = new WatchUi.Menu2({:title => "PIN Glance"});
        menu.addItem(new WatchUi.MenuItem("Add PIN", null, :addPin, null));

        var count = PinGlanceApp.getPinCount();
        if (count > 0) {
            menu.addItem(new WatchUi.MenuItem("Delete PIN", null, :deletePin, null));
            menu.addItem(new WatchUi.MenuItem("Delete All", null, :deleteAll, null));
        }

        WatchUi.pushView(menu, new PinMenuDelegate(_view), WatchUi.SLIDE_UP);
        return true;
    }
}
