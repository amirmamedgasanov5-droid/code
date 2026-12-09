package app.sakina.reader.contracts;

public interface UnzipSteps {
    void onProgressUnzip(Integer... numArr);

    void onStartUnzip(int i);

    void onUnzipComplite();
}
