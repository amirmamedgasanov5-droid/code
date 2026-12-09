.class Ling/galgaev/quran/dialog/DialogDuaAddingOne$7;
.super Ljava/lang/Object;
.source "DialogDuaAddingOne.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogDuaAddingOne;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)V
    .locals 0

    .line 267
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$7;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 270
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$7;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    invoke-virtual {p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;

    invoke-interface {p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;->onDuaAddingCancel()V

    .line 271
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
