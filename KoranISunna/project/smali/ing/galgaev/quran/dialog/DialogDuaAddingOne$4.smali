.class Ling/galgaev/quran/dialog/DialogDuaAddingOne$4;
.super Ljava/lang/Object;
.source "DialogDuaAddingOne.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 216
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$4;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 220
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$4;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etTri:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result p1

    if-nez p1, :cond_0

    .line 221
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$4;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etTri:Landroid/widget/EditText;

    const-string v0, " "

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 224
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$4;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    const/4 v0, 0x3

    iget-object v1, p1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etTri:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->access$000(Ling/galgaev/quran/dialog/DialogDuaAddingOne;ILjava/lang/String;)V

    return-void
.end method
