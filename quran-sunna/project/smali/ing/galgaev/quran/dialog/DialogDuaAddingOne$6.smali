.class Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;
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

.field final synthetic val$dua:Ling/galgaev/quran/objects/ModelDua;

.field final synthetic val$etTitle:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;Ling/galgaev/quran/objects/ModelDua;Landroid/widget/EditText;)V
    .locals 0

    .line 240
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$etTitle:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 244
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$etTitle:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/objects/ModelDua;->setTitle(Ljava/lang/String;)V

    .line 245
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etAr:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/objects/ModelDua;->setArabic(Ljava/lang/String;)V

    .line 246
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etRu:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/objects/ModelDua;->setPerevod(Ljava/lang/String;)V

    .line 247
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etTri:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/objects/ModelDua;->setTransliteration(Ljava/lang/String;)V

    .line 248
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etCmt:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/objects/ModelDua;->setComment(Ljava/lang/String;)V

    .line 249
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ling/galgaev/quran/objects/ModelDua;->setStatus(I)V

    .line 251
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etAr:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etRu:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result p1

    if-eqz p1, :cond_1

    .line 252
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->access$100(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)Ljava/util/Calendar;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/objects/ModelDua;->setDate(J)V

    .line 258
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->access$200(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 259
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->duaListener:Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    invoke-interface {p1, p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;->onDuaAdded(Ling/galgaev/quran/objects/ModelDua;)V

    goto :goto_0

    .line 261
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->duaListener:Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    invoke-interface {p1, p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;->onDuaEdited(Ling/galgaev/quran/objects/ModelDua;)V

    .line 263
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    invoke-virtual {p1}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->dismiss()V

    return-void
.end method
