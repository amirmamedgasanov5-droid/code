.class Ling/galgaev/quran/dialog/DialogMushaf$1;
.super Ljava/lang/Object;
.source "DialogMushaf.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogMushaf;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogMushaf;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogMushaf;)V
    .locals 0

    .line 426
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-string p1, "myLogs"

    const-string p2, "prefBackSimple setOnItemSelectedListener "

    .line 428
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-virtual {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->isSingleChoice()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 430
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p2, p1, Ling/galgaev/quran/dialog/DialogMushaf;->sPref:Landroid/content/SharedPreferences;

    iget-object p4, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p4, p4, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    aget-object p3, p4, p3

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/dialog/DialogMushaf;->setOneMushaf(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 433
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    aget-object p1, p1, p3

    .line 435
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p2}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object p2

    const/4 p3, 0x0

    .line 437
    :goto_0
    iget-object p4, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p4, p4, Ling/galgaev/quran/dialog/DialogMushaf;->titlesLV:[I

    array-length p4, p4

    if-ge p3, p4, :cond_3

    .line 438
    invoke-virtual {p2, p3}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 439
    iget-object p4, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-static {p4}, Ling/galgaev/quran/dialog/DialogMushaf;->access$000(Ling/galgaev/quran/dialog/DialogMushaf;)Ljava/util/List;

    move-result-object p4

    iget-object p5, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p5, p5, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    aget-object p5, p5, p3

    invoke-interface {p4, p5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_2

    .line 440
    iget-object p4, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-static {p4}, Ling/galgaev/quran/dialog/DialogMushaf;->access$000(Ling/galgaev/quran/dialog/DialogMushaf;)Ljava/util/List;

    move-result-object p4

    iget-object p5, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p5, p5, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    aget-object p5, p5, p3

    invoke-interface {p4, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 442
    :cond_1
    iget-object p4, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-static {p4}, Ling/galgaev/quran/dialog/DialogMushaf;->access$000(Ling/galgaev/quran/dialog/DialogMushaf;)Ljava/util/List;

    move-result-object p4

    iget-object p5, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p5, p5, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    aget-object p5, p5, p3

    invoke-interface {p4, p5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_2

    .line 443
    iget-object p4, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-static {p4}, Ling/galgaev/quran/dialog/DialogMushaf;->access$000(Ling/galgaev/quran/dialog/DialogMushaf;)Ljava/util/List;

    move-result-object p4

    iget-object p5, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p5, p5, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    aget-object p5, p5, p3

    invoke-interface {p4, p5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 447
    :cond_3
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 449
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->isLocalTextData(Ljava/lang/String;)Z

    move-result p3

    const-string p4, "Text_On_arr"

    if-eqz p3, :cond_4

    .line 450
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->access$000(Ling/galgaev/quran/dialog/DialogMushaf;)Ljava/util/List;

    move-result-object p1

    const-string p3, ";"

    invoke-static {p3, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    .line 451
    invoke-interface {p2, p4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    .line 453
    :cond_4
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf$1;->this$0:Ling/galgaev/quran/dialog/DialogMushaf;

    iget-object p3, p2, Ling/galgaev/quran/dialog/DialogMushaf;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p5

    invoke-static {p2, p4, p1, p3, p5}, Ling/galgaev/quran/dialog/DialogMushaf;->access$100(Ling/galgaev/quran/dialog/DialogMushaf;Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    :goto_2
    return-void
.end method
