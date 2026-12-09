package app.sakina.reader.contracts;

public interface DownloadSteps {
    void onCancelled();

    void onDowloadComplite(Integer num);

    void onProgress(Long... lArr);

    void onStart();
}
