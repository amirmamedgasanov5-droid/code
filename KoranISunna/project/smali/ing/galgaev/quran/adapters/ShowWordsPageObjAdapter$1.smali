.class Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;
.super Ljava/lang/Object;
.source "ShowWordsPageObjAdapter.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->dobavit(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

.field final synthetic val$clrTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;Ljava/lang/String;)V
    .locals 0

    .line 235
    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;->this$0:Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;->val$clrTitle:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4

    .line 240
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;->this$0:Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->db_slovar:Ling/galgaev/quran/database/DB_Doshlorg;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "word"

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/database/DB_Doshlorg;->getWordDicTrans(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ";"

    const-string v2, "<br>"

    .line 241
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 244
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;->this$0:Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->access$000(Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;)Landroid/view/ViewGroup;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 245
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;->this$0:Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;->access$000(Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;)Landroid/view/ViewGroup;

    move-result-object v1

    const v2, 0x7f090378

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v2, 0x0

    .line 246
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 248
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    .line 249
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter$1;->val$clrTitle:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 251
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
