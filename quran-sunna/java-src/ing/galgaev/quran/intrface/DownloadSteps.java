package ing.galgaev.quran.intrface;

/* loaded from: classes.dex */
public interface DownloadSteps {
    void onCancelled();

    void onDowloadComplite(Integer num);

    void onProgress(Long... lArr);

    void onStart();
}
