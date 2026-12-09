package ing.galgaev.quran.common;

import android.media.MediaPlayer;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.io.IOException;

/* loaded from: classes.dex */
public class vaiPlayerFromInet implements MediaPlayer.OnPreparedListener, MediaPlayer.OnCompletionListener {
    private int posAya;
    private int posSura;

    public vaiPlayerFromInet(int i, int i2) {
        this.posSura = i;
        this.posAya = i2;
        playHttp();
    }

    private void playHttp() {
        try {
            Log.d("myTags", sobratHttpAdr());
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
            str = PNG_Paper_Service.D00 + this.posSura;
        } else {
            str = null;
        }
        if ((this.posSura > 9) & (this.posSura < 99)) {
            str = PNG_Paper_Service.D0 + this.posSura;
        }
        if (this.posSura > 99) {
            str = this.posSura + "";
        }
        if (this.posAya <= 9) {
            str2 = PNG_Paper_Service.D00 + this.posAya;
        }
        if ((this.posAya > 9) & (this.posAya < 99)) {
            str2 = PNG_Paper_Service.D0 + this.posAya;
        }
        if (this.posAya > 99) {
            str2 = this.posAya + "";
        }
        return "http://www.everyayah.com/data/Husary_128kbps/" + str + str2 + ".mp3";
    }

    @Override // android.media.MediaPlayer.OnPreparedListener
    public void onPrepared(MediaPlayer mediaPlayer) {
        mediaPlayer.start();
    }

    @Override // android.media.MediaPlayer.OnCompletionListener
    public void onCompletion(MediaPlayer mediaPlayer) {
        this.posAya++;
        playHttp();
    }
}
