.class Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$1;
.super Ljava/lang/Object;
.source "QuranLeftPaneListMiXAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;)V
    .locals 0

    .line 186
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 188
    check-cast p1, Landroid/widget/CheckBox;

    .line 191
    invoke-virtual {p1}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Panel_Obj;

    .line 194
    invoke-virtual {v0}, Ling/galgaev/quran/objects/Panel_Obj;->getPrefName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PerevodVisibilityChb"

    .line 197
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "ArabVisibilityChb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    const-string v2, "TransVisibilityChb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 198
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    invoke-static {v1, v0, v2}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->access$000(Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;Ljava/lang/String;Z)V

    :cond_0
    const-string v1, "Audio_Quran"

    .line 200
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

    .line 201
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-static {v1, v0, p1}, Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;->access$100(Ling/galgaev/quran/adapters/QuranLeftPaneListMiXAdapter;Ljava/lang/String;Z)V

    :cond_1
    return-void
.end method
