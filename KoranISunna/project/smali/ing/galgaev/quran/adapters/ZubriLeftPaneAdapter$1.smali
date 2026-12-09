.class Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$1;
.super Ljava/lang/Object;
.source "ZubriLeftPaneAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;)V
    .locals 0

    .line 185
    iput-object p1, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$1;->this$0:Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 187
    check-cast p1, Landroid/widget/CheckBox;

    .line 190
    invoke-virtual {p1}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Panel_Obj;

    .line 193
    invoke-virtual {v0}, Ling/galgaev/quran/objects/Panel_Obj;->getPrefName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PerevodVisibilityChb"

    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "TransVisibilityChb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    const-string v2, "ArabVisibilityChb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 197
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$1;->this$0:Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    invoke-static {v1, v0, v2}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->access$000(Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;Ljava/lang/String;Z)V

    :cond_0
    const-string v1, "Audio_Quran"

    .line 199
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "Audio_Translate"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    const-string v2, "Audio_Tafsir"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    if-eqz v1, :cond_1

    .line 200
    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter$1;->this$0:Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-static {v1, v0, p1}, Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;->access$100(Ling/galgaev/quran/adapters/ZubriLeftPaneAdapter;Ljava/lang/String;Z)V

    :cond_1
    return-void
.end method
