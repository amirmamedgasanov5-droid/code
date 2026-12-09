.class Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$1;
.super Ljava/lang/Object;
.source "oamadiEXMPL.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;)V
    .locals 0

    .line 114
    iput-object p1, p0, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$1;->this$1:Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 116
    check-cast p1, Landroid/widget/CheckBox;

    .line 117
    invoke-virtual {p1}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/pref_cb;

    .line 118
    iget-object v1, p0, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter$1;->this$1:Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;

    iget-object v1, v1, Ling/galgaev/quran/activity/oamadiEXMPL$MyCustomAdapter;->this$0:Ling/galgaev/quran/activity/oamadiEXMPL;

    invoke-virtual {v1}, Ling/galgaev/quran/activity/oamadiEXMPL;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Clicked on Checkbox: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    invoke-virtual {p1}, Landroid/widget/CheckBox;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 118
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 121
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 122
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/objects/pref_cb;->setSelected(Z)V

    return-void
.end method
