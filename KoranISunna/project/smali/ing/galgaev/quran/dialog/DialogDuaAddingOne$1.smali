.class Ling/galgaev/quran/dialog/DialogDuaAddingOne$1;
.super Ljava/lang/Object;
.source "DialogDuaAddingOne.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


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


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;Ling/galgaev/quran/objects/ModelDua;)V
    .locals 0

    .line 176
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$1;->this$0:Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$1;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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

    .line 179
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne$1;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    invoke-virtual {p1, p3}, Ling/galgaev/quran/objects/ModelDua;->setPriority(I)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
