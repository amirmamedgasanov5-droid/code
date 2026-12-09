package app.sakina.reader.services;

import android.content.Intent;
import android.widget.RemoteViewsService;
import app.sakina.reader.adapters.WidgetListFactory;

public class WidgetListService extends RemoteViewsService {
    @Override
    public RemoteViewsService.RemoteViewsFactory onGetViewFactory(Intent intent) {
        return new WidgetListFactory(getApplicationContext(), intent);
    }
}
