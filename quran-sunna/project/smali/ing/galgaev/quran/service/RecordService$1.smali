.class Ling/galgaev/quran/service/RecordService$1;
.super Ljava/lang/Object;
.source "RecordService.java"

# interfaces
.implements Landroid/media/MediaScannerConnection$OnScanCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/RecordService;->shareVideo(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/RecordService;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/RecordService;Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Ling/galgaev/quran/service/RecordService$1;->this$0:Ling/galgaev/quran/service/RecordService;

    iput-object p2, p0, Ling/galgaev/quran/service/RecordService$1;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 2

    .line 159
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "video/*"

    .line 160
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 161
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService$1;->val$title:Ljava/lang/String;

    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 162
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService$1;->val$title:Ljava/lang/String;

    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.STREAM"

    .line 163
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/high16 p2, 0x80000

    .line 164
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 166
    new-instance p2, Landroid/os/StrictMode$VmPolicy$Builder;

    invoke-direct {p2}, Landroid/os/StrictMode$VmPolicy$Builder;-><init>()V

    .line 167
    invoke-virtual {p2}, Landroid/os/StrictMode$VmPolicy$Builder;->build()Landroid/os/StrictMode$VmPolicy;

    move-result-object p2

    invoke-static {p2}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    .line 169
    iget-object p2, p0, Ling/galgaev/quran/service/RecordService$1;->this$0:Ling/galgaev/quran/service/RecordService;

    const-string v0, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u0432\u0438\u0434\u0435\u043e\u0437\u0430\u043f\u0438\u0441\u044c\u044e"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p2, p1}, Ling/galgaev/quran/service/RecordService;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
