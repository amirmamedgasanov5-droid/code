.class Ling/galgaev/quran/dialog/DialogSendMail$1;
.super Ljava/lang/Object;
.source "DialogSendMail.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogSendMail;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogSendMail;

.field final synthetic val$cnText:Ljava/lang/String;

.field final synthetic val$mailTo:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogSendMail;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSendMail$1;->this$0:Ling/galgaev/quran/dialog/DialogSendMail;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSendMail$1;->val$mailTo:Ljava/lang/String;

    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogSendMail$1;->val$cnText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 50
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSendMail$1;->this$0:Ling/galgaev/quran/dialog/DialogSendMail;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSendMail$1;->val$mailTo:Ljava/lang/String;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSendMail$1;->val$cnText:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/dialog/DialogSendMail;->access$000(Ling/galgaev/quran/dialog/DialogSendMail;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
