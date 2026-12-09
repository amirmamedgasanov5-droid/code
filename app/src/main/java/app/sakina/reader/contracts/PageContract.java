package app.sakina.reader.contracts;

public interface PageContract {
    void changeVISIBILITY();

    String[] dataSaveMPlayer();

    void killMediaPlayer();

    void restoreMPlayer(String[] strArr);
}
