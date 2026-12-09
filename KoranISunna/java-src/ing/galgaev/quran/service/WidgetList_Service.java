package ing.galgaev.quran.service;

import android.content.Intent;
import android.widget.RemoteViewsService;
import ing.galgaev.quran.adapters.WidjetListFactory;

/* loaded from: classes.dex */
public class WidgetList_Service extends RemoteViewsService {
    @Override // android.widget.RemoteViewsService
    public RemoteViewsService.RemoteViewsFactory onGetViewFactory(Intent intent) {
        return new WidjetListFactory(getApplicationContext(), intent);
    }
}
