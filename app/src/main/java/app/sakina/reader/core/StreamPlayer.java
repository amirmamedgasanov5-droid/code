package app.sakina.reader.core;

import android.media.MediaPlayer;
import app.sakina.reader.services.PageImageService;
import java.io.IOException;

public class StreamPlayer implements MediaPlayer.OnPreparedListener, MediaPlayer.OnCompletionListener {
    private int posAya;
    private int posSura;

    public StreamPlayer(int i, int i2) {
        this.posSura = i;
        this.posAya = i2;
        playHttp();
    }

    private void playHttp() {
        try {
            AppLog.d("myTags", sobratHttpAdr());
            String sobratHttpAdr = sobratHttpAdr();
            MediaPlayer mediaPlayer = new MediaPlayer();
            mediaPlayer.setDataSource(sobratHttpAdr);
            mediaPlayer.setAudioStreamType(3);
            mediaPlayer.setOnPreparedListener(this);
            mediaPlayer.prepareAsync();
            mediaPlayer.setOnCompletionListener(this);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private String sobratHttpAdr() {
        String str;
        String str2 = null;
        if (this.posSura <= 9) {
            str = PageImageService.D00 + this.posSura;
        } else {
            str = null;
        }
        if ((this.posSura > 9) & (this.posSura < 99)) {
            str = PageImageService.D0 + this.posSura;
        }
        if (this.posSura > 99) {
            str = this.posSura + "";
        }
        if (this.posAya <= 9) {
            str2 = PageImageService.D00 + this.posAya;
        }
        if ((this.posAya > 9) & (this.posAya < 99)) {
            str2 = PageImageService.D0 + this.posAya;
        }
        if (this.posAya > 99) {
            str2 = this.posAya + "";
        }
        return "http://www.everyayah.com/data/Husary_128kbps/" + str + str2 + ".mp3";
    }

    @Override
    public void onPrepared(MediaPlayer mediaPlayer) {
        mediaPlayer.start();
    }

    @Override
    public void onCompletion(MediaPlayer mediaPlayer) {
        this.posAya++;
        playHttp();
    }
}
