.class Ling/galgaev/quran/Q_ListMiX$10;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_ListMiX;->showDialogShareRange(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;

.field final synthetic val$configMode:I

.field final synthetic val$posAya:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;II)V
    .locals 0

    .line 2040
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$10;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iput p2, p0, Ling/galgaev/quran/Q_ListMiX$10;->val$posAya:I

    iput p3, p0, Ling/galgaev/quran/Q_ListMiX$10;->val$configMode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2044
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2046
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX$10;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v1, v1, Ling/galgaev/quran/Q_ListMiX;->RUS:[Ljava/lang/String;

    array-length v1, v1

    const-string v2, "all_lenght"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2047
    iget v1, p0, Ling/galgaev/quran/Q_ListMiX$10;->val$posAya:I

    const-string v2, "bigin_aya"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2048
    iget v1, p0, Ling/galgaev/quran/Q_ListMiX$10;->val$posAya:I

    const-string v2, "end_aya"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2049
    iget v1, p0, Ling/galgaev/quran/Q_ListMiX$10;->val$configMode:I

    const-string v2, "open_mode"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2051
    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX$10;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v1, v1, Ling/galgaev/quran/Q_ListMiX;->dlgShareRange:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AppCompatDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 2052
    iget-object v0, p0, Ling/galgaev/quran/Q_ListMiX$10;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v0, v0, Ling/galgaev/quran/Q_ListMiX;->dlgShareRange:Landroidx/appcompat/app/AppCompatDialogFragment;

    iget-object v1, p0, Ling/galgaev/quran/Q_ListMiX$10;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-object v1, v1, Ling/galgaev/quran/Q_ListMiX;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v2, "dlgShareRange"

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AppCompatDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method
