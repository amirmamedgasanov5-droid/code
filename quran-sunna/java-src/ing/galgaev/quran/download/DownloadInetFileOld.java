package ing.galgaev.quran.download;

import android.content.Context;
import android.os.AsyncTask;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.DownloadSteps;
import ing.galgaev.quran.service.PNG_Paper_Service;
import ing.galgaev.quran.service.Quran_Audio_Service;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

/* loaded from: classes.dex */
public class DownloadInetFileOld extends AsyncTask<String, Long, Integer> {
    static final String L = "myLogs";
    String audioFileType;
    DownloadSteps complete_runAction;
    private Context ctx;
    long currentFileSize;
    MyFileChecker fileChecker;
    Boolean isBrokenFile;
    Boolean isComeFromActivity;
    Boolean isDB;
    String pathToFile;

    public DownloadInetFileOld(Context context, String str) {
        this.audioFileType = "";
        this.isDB = false;
        this.isBrokenFile = false;
        this.isComeFromActivity = false;
        this.pathToFile = str;
        this.ctx = context;
        this.fileChecker = new MyFileChecker(context);
    }

    public DownloadInetFileOld(Context context, String str, Boolean bool) {
        this.audioFileType = "";
        this.isDB = false;
        this.isBrokenFile = false;
        this.isComeFromActivity = false;
        this.pathToFile = str;
        this.ctx = context;
        this.isDB = bool;
        this.fileChecker = new MyFileChecker(context);
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onStart();
        }
        long checkHashFile = this.fileChecker.checkHashFile(this.pathToFile);
        if (checkHashFile > -1) {
            Log.d("myLogs", "_____------_____Догружаю битый файл ");
            this.isBrokenFile = true;
            this.currentFileSize = checkHashFile;
        }
        Log.d("myLogs", "------ файла битый? " + checkHashFile + " качаем с байта " + this.currentFileSize);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public Integer doInBackground(String... strArr) {
        return Integer.valueOf(newZapros(strArr));
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public void onProgressUpdate(Long... lArr) {
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onProgress(lArr);
        }
    }

    public void setDownloadListner(DownloadSteps downloadSteps) {
        this.complete_runAction = downloadSteps;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public void onPostExecute(Integer num) {
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onDowloadComplite(num);
        }
    }

    @Override // android.os.AsyncTask
    protected void onCancelled() {
        super.onCancelled();
        Log.d("myLogs", " ОТМЕНА ЗАДАЧИ Загрузки файла  " + this.pathToFile);
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onCancelled();
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(28:0|1|(5:2|3|4|5|6)|(3:348|349|(25:351|352|353|9|10|11|12|(1:14)(1:332)|15|(1:17)(1:331)|18|(22:20|22|23|24|(2:314|315)(1:26)|27|28|29|30|31|32|33|34|35|36|(3:37|38|(12:40|41|42|43|44|45|46|47|48|(4:50|51|52|53)(1:243)|54|(2:57|58)(1:56))(2:273|274))|59|60|61|63|64|65)(1:330)|66|(2:98|99)|(1:69)|(1:71)|(1:73)|78|(1:80)|81|(1:83)|84|(2:86|(4:88|89|90|91)(2:93|(1:95)))|96|97))|8|9|10|11|12|(0)(0)|15|(0)(0)|18|(0)(0)|66|(0)|(0)|(0)|(0)|78|(0)|81|(0)|84|(0)|96|97|(1:(0))) */
    /* JADX WARN: Code restructure failed: missing block: B:106:0x0541, code lost:
    
        r13.flush();
        r13.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:108:0x0549, code lost:
    
        r15.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:110:0x054e, code lost:
    
        r18.disconnect();
     */
    /* JADX WARN: Code restructure failed: missing block: B:112:0x053d, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:114:0x0552, code lost:
    
        r0.printStackTrace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:117:0x055e, code lost:
    
        r1.unZip(r1.pathToFile);
     */
    /* JADX WARN: Code restructure failed: missing block: B:120:0x056d, code lost:
    
        r16 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:123:0x0573, code lost:
    
        r0 = new java.io.File(r1.pathToFile);
     */
    /* JADX WARN: Code restructure failed: missing block: B:124:0x0583, code lost:
    
        if (r0.length() < (r11 - 1024)) goto L269;
     */
    /* JADX WARN: Code restructure failed: missing block: B:125:0x0585, code lost:
    
        r1.fileChecker.saveHashBrokenFile(r1.pathToFile, r0.length());
        r2 = new java.lang.StringBuilder();
     */
    /* JADX WARN: Code restructure failed: missing block: B:126:0x0595, code lost:
    
        r2.append("ЗАГРУЗКА БЫЛА ПРЕРВАНА Размер ");
        r2.append(r0.length());
        r2.append(" вместо ");
        r2.append(r11);
     */
    /* JADX WARN: Code restructure failed: missing block: B:128:0x05ad, code lost:
    
        if (r1.isBrokenFile.booleanValue() != false) goto L273;
     */
    /* JADX WARN: Code restructure failed: missing block: B:129:0x05af, code lost:
    
        r1.fileChecker.deleteDatafromPref_FileRecovered(r1.pathToFile);
        r3 = new java.lang.StringBuilder();
     */
    /* JADX WARN: Code restructure failed: missing block: B:130:0x064c, code lost:
    
        r3.append("Битый Файл Догружен ");
        r3.append(r0.length());
        r3.append(" вместо ");
        r3.append(r11);
        ing.galgaev.quran.common.Log.d("myLogs", r3.toString());
     */
    /* JADX WARN: Code restructure failed: missing block: B:134:0x0536, code lost:
    
        r17.flush();
        r17.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:141:0x05e2, code lost:
    
        r13.flush();
        r13.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:143:0x05ea, code lost:
    
        r15.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:145:0x05ef, code lost:
    
        r18.disconnect();
     */
    /* JADX WARN: Code restructure failed: missing block: B:147:0x05de, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:149:0x05f3, code lost:
    
        r0.printStackTrace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:152:0x05ff, code lost:
    
        r1.unZip(r1.pathToFile);
     */
    /* JADX WARN: Code restructure failed: missing block: B:155:0x060e, code lost:
    
        r16 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:158:0x0614, code lost:
    
        r0 = new java.io.File(r1.pathToFile);
     */
    /* JADX WARN: Code restructure failed: missing block: B:159:0x0624, code lost:
    
        if (r0.length() < (r11 - 1024)) goto L300;
     */
    /* JADX WARN: Code restructure failed: missing block: B:160:0x0626, code lost:
    
        r1.fileChecker.saveHashBrokenFile(r1.pathToFile, r0.length());
        r2 = new java.lang.StringBuilder();
     */
    /* JADX WARN: Code restructure failed: missing block: B:162:0x063e, code lost:
    
        if (r1.isBrokenFile.booleanValue() != false) goto L303;
     */
    /* JADX WARN: Code restructure failed: missing block: B:163:0x0640, code lost:
    
        r1.fileChecker.deleteDatafromPref_FileRecovered(r1.pathToFile);
        r3 = new java.lang.StringBuilder();
     */
    /* JADX WARN: Code restructure failed: missing block: B:165:0x05d7, code lost:
    
        r17.flush();
        r17.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:170:0x0494, code lost:
    
        r13.flush();
        r13.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:172:0x049c, code lost:
    
        r15.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:174:0x04a1, code lost:
    
        r18.disconnect();
     */
    /* JADX WARN: Code restructure failed: missing block: B:176:0x0490, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:178:0x04a5, code lost:
    
        r0.printStackTrace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:181:0x04b1, code lost:
    
        r1.unZip(r1.pathToFile);
     */
    /* JADX WARN: Code restructure failed: missing block: B:184:0x04c0, code lost:
    
        r16 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:187:0x04c6, code lost:
    
        r0 = new java.io.File(r1.pathToFile);
        r23 = r12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:188:0x04d8, code lost:
    
        if (r0.length() < (r14 - 1024)) goto L238;
     */
    /* JADX WARN: Code restructure failed: missing block: B:189:0x04da, code lost:
    
        r1.fileChecker.saveHashBrokenFile(r1.pathToFile, r0.length());
        r2 = new java.lang.StringBuilder();
     */
    /* JADX WARN: Code restructure failed: missing block: B:191:0x04f2, code lost:
    
        if (r1.isBrokenFile.booleanValue() != false) goto L241;
     */
    /* JADX WARN: Code restructure failed: missing block: B:192:0x04f4, code lost:
    
        r1.fileChecker.deleteDatafromPref_FileRecovered(r1.pathToFile);
        ing.galgaev.quran.common.Log.d("myLogs", "Битый Файл Догружен " + r0.length() + " вместо " + r14);
     */
    /* JADX WARN: Code restructure failed: missing block: B:195:0x0518, code lost:
    
        r23 = r12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:197:0x0489, code lost:
    
        r17.flush();
        r17.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:333:0x0411, code lost:
    
        r18 = r12;
        r16 = false;
        r12 = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:334:0x042a, code lost:
    
        r10 = false;
        r11 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:335:0x0457, code lost:
    
        r13 = null;
        r15 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:336:0x0417, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:337:0x0418, code lost:
    
        r18 = r12;
        r16 = false;
        r12 = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:338:0x0433, code lost:
    
        r10 = false;
        r11 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:339:0x0465, code lost:
    
        r13 = null;
        r15 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:340:0x040b, code lost:
    
        r18 = r12;
        r16 = false;
        r12 = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:341:0x0423, code lost:
    
        r11 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:342:0x044a, code lost:
    
        r13 = null;
        r14 = 0;
        r15 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:344:0x0425, code lost:
    
        r18 = r12;
        r16 = false;
        r12 = r13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:345:0x042d, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:346:0x042e, code lost:
    
        r18 = r12;
        r16 = false;
        r12 = r13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:347:0x041e, code lost:
    
        r18 = r12;
        r16 = false;
        r12 = r13;
     */
    /* JADX WARN: Removed duplicated region for block: B:106:0x0541 A[Catch: IOException -> 0x053d, TryCatch #55 {IOException -> 0x053d, blocks: (B:134:0x0536, B:106:0x0541, B:108:0x0549, B:110:0x054e), top: B:133:0x0536 }] */
    /* JADX WARN: Removed duplicated region for block: B:108:0x0549 A[Catch: IOException -> 0x053d, TryCatch #55 {IOException -> 0x053d, blocks: (B:134:0x0536, B:106:0x0541, B:108:0x0549, B:110:0x054e), top: B:133:0x0536 }] */
    /* JADX WARN: Removed duplicated region for block: B:110:0x054e A[Catch: IOException -> 0x053d, TRY_LEAVE, TryCatch #55 {IOException -> 0x053d, blocks: (B:134:0x0536, B:106:0x0541, B:108:0x0549, B:110:0x054e), top: B:133:0x0536 }] */
    /* JADX WARN: Removed duplicated region for block: B:117:0x055e  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x056d  */
    /* JADX WARN: Removed duplicated region for block: B:123:0x0573  */
    /* JADX WARN: Removed duplicated region for block: B:133:0x0536 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:141:0x05e2 A[Catch: IOException -> 0x05de, TryCatch #72 {IOException -> 0x05de, blocks: (B:165:0x05d7, B:141:0x05e2, B:143:0x05ea, B:145:0x05ef), top: B:164:0x05d7 }] */
    /* JADX WARN: Removed duplicated region for block: B:143:0x05ea A[Catch: IOException -> 0x05de, TryCatch #72 {IOException -> 0x05de, blocks: (B:165:0x05d7, B:141:0x05e2, B:143:0x05ea, B:145:0x05ef), top: B:164:0x05d7 }] */
    /* JADX WARN: Removed duplicated region for block: B:145:0x05ef A[Catch: IOException -> 0x05de, TRY_LEAVE, TryCatch #72 {IOException -> 0x05de, blocks: (B:165:0x05d7, B:141:0x05e2, B:143:0x05ea, B:145:0x05ef), top: B:164:0x05d7 }] */
    /* JADX WARN: Removed duplicated region for block: B:14:0x0109  */
    /* JADX WARN: Removed duplicated region for block: B:152:0x05ff  */
    /* JADX WARN: Removed duplicated region for block: B:155:0x060e  */
    /* JADX WARN: Removed duplicated region for block: B:158:0x0614  */
    /* JADX WARN: Removed duplicated region for block: B:164:0x05d7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:170:0x0494 A[Catch: IOException -> 0x0490, TryCatch #26 {IOException -> 0x0490, blocks: (B:197:0x0489, B:170:0x0494, B:172:0x049c, B:174:0x04a1), top: B:196:0x0489 }] */
    /* JADX WARN: Removed duplicated region for block: B:172:0x049c A[Catch: IOException -> 0x0490, TryCatch #26 {IOException -> 0x0490, blocks: (B:197:0x0489, B:170:0x0494, B:172:0x049c, B:174:0x04a1), top: B:196:0x0489 }] */
    /* JADX WARN: Removed duplicated region for block: B:174:0x04a1 A[Catch: IOException -> 0x0490, TRY_LEAVE, TryCatch #26 {IOException -> 0x0490, blocks: (B:197:0x0489, B:170:0x0494, B:172:0x049c, B:174:0x04a1), top: B:196:0x0489 }] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0110  */
    /* JADX WARN: Removed duplicated region for block: B:181:0x04b1  */
    /* JADX WARN: Removed duplicated region for block: B:184:0x04c0  */
    /* JADX WARN: Removed duplicated region for block: B:187:0x04c6  */
    /* JADX WARN: Removed duplicated region for block: B:195:0x0518  */
    /* JADX WARN: Removed duplicated region for block: B:196:0x0489 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:203:0x067b A[Catch: IOException -> 0x0677, TryCatch #1 {IOException -> 0x0677, blocks: (B:229:0x0670, B:203:0x067b, B:205:0x0683, B:207:0x0688), top: B:228:0x0670 }] */
    /* JADX WARN: Removed duplicated region for block: B:205:0x0683 A[Catch: IOException -> 0x0677, TryCatch #1 {IOException -> 0x0677, blocks: (B:229:0x0670, B:203:0x067b, B:205:0x0683, B:207:0x0688), top: B:228:0x0670 }] */
    /* JADX WARN: Removed duplicated region for block: B:207:0x0688 A[Catch: IOException -> 0x0677, TRY_LEAVE, TryCatch #1 {IOException -> 0x0677, blocks: (B:229:0x0670, B:203:0x067b, B:205:0x0683, B:207:0x0688), top: B:228:0x0670 }] */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0116 A[Catch: Exception -> 0x040b, MalformedURLException -> 0x0411, ProtocolException -> 0x0417, all -> 0x0436, TRY_LEAVE, TryCatch #11 {all -> 0x0436, blocks: (B:5:0x0037, B:10:0x00cf, B:12:0x00f1, B:18:0x0113, B:20:0x0116), top: B:4:0x0037 }] */
    /* JADX WARN: Removed duplicated region for block: B:214:0x0698  */
    /* JADX WARN: Removed duplicated region for block: B:217:0x06a7  */
    /* JADX WARN: Removed duplicated region for block: B:220:0x06ad  */
    /* JADX WARN: Removed duplicated region for block: B:228:0x0670 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:330:0x0350  */
    /* JADX WARN: Removed duplicated region for block: B:331:0x0112  */
    /* JADX WARN: Removed duplicated region for block: B:332:0x010b  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x036c A[Catch: IOException -> 0x0368, TryCatch #67 {IOException -> 0x0368, blocks: (B:99:0x0361, B:69:0x036c, B:71:0x0374, B:73:0x0379), top: B:98:0x0361 }] */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0374 A[Catch: IOException -> 0x0368, TryCatch #67 {IOException -> 0x0368, blocks: (B:99:0x0361, B:69:0x036c, B:71:0x0374, B:73:0x0379), top: B:98:0x0361 }] */
    /* JADX WARN: Removed duplicated region for block: B:73:0x0379 A[Catch: IOException -> 0x0368, TRY_LEAVE, TryCatch #67 {IOException -> 0x0368, blocks: (B:99:0x0361, B:69:0x036c, B:71:0x0374, B:73:0x0379), top: B:98:0x0361 }] */
    /* JADX WARN: Removed duplicated region for block: B:80:0x0389  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x0398  */
    /* JADX WARN: Removed duplicated region for block: B:86:0x039e  */
    /* JADX WARN: Removed duplicated region for block: B:98:0x0361 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private int newZapros(java.lang.String[] r23) {
        /*
            Method dump skipped, instructions count: 1794
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.download.DownloadInetFileOld.newZapros(java.lang.String[]):int");
    }

    /* JADX WARN: Code restructure failed: missing block: B:101:0x0150, code lost:
    
        if (r0.length() < r10) goto L65;
     */
    /* JADX WARN: Removed duplicated region for block: B:42:0x01b0  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x01b9  */
    /* JADX WARN: Removed duplicated region for block: B:52:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01b3  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x01df  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x01e8  */
    /* JADX WARN: Removed duplicated region for block: B:65:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x01e2  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0181  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x018a  */
    /* JADX WARN: Removed duplicated region for block: B:78:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:79:0x0184  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private int oldZAPROS(java.lang.String[] r20) {
        /*
            Method dump skipped, instructions count: 548
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.download.DownloadInetFileOld.oldZAPROS(java.lang.String[]):int");
    }

    private void unZip(String str) {
        Log.d("myLogs", "ZipOpen");
        try {
            ZipFile zipFile = new ZipFile(str);
            ZipInputStream zipInputStream = new ZipInputStream(new FileInputStream(str));
            Log.d("myLogs", "ZipStart");
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry == null) {
                    break;
                }
                Log.d("myLogs", "while");
                String parent = new File(str).getParent();
                Log.d("myLogs", "fileOUT " + parent + PNG_Paper_Service.IN_DIR + nextEntry.getName());
                StringBuilder sb = new StringBuilder();
                sb.append(parent);
                sb.append(PNG_Paper_Service.IN_DIR);
                sb.append(nextEntry.getName());
                FileOutputStream fileOutputStream = new FileOutputStream(sb.toString());
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                byte[] bArr = new byte[1024];
                while (true) {
                    int read = zipInputStream.read(bArr, 0, 1024);
                    if (read >= 0) {
                        bufferedOutputStream.write(bArr, 0, read);
                    }
                }
                zipInputStream.closeEntry();
                bufferedOutputStream.close();
                fileOutputStream.close();
            }
            zipInputStream.close();
            zipFile.close();
            new File(str).delete();
            if (this.isComeFromActivity.booleanValue()) {
                return;
            }
            ((Quran_Audio_Service) this.ctx).playNOW();
        } catch (Exception e) {
            Log.d("Decompress", "unzip " + e.getMessage());
        }
    }
}
