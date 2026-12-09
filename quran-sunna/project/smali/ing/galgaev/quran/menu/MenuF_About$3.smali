.class Ling/galgaev/quran/menu/MenuF_About$3;
.super Ljava/lang/Object;
.source "MenuF_About.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_About;->createListPreferenceDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_About;

.field final synthetic val$MailText:[Ljava/lang/String;

.field final synthetic val$teMail:[Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_About;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$3;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    iput-object p2, p0, Ling/galgaev/quran/menu/MenuF_About$3;->val$teMail:[Ljava/lang/String;

    iput-object p3, p0, Ling/galgaev/quran/menu/MenuF_About$3;->val$MailText:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 112
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$3;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_About;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Clicked the AlertDialog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/menu/MenuF_About$3;->val$teMail:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$3;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_About$3;->val$teMail:[Ljava/lang/String;

    aget-object v0, v0, p2

    iput-object v0, p1, Ling/galgaev/quran/menu/MenuF_About;->temaMail:Ljava/lang/String;

    .line 115
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_About$3;->val$MailText:[Ljava/lang/String;

    aget-object p2, v0, p2

    iput-object p2, p1, Ling/galgaev/quran/menu/MenuF_About;->mailText:Ljava/lang/String;

    .line 116
    invoke-virtual {p1}, Ling/galgaev/quran/menu/MenuF_About;->toMailMe()V

    return-void
.end method
