.class Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$5;
.super Ljava/lang/Object;
.source "KrepostAddDuaAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->removeDuaDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;)V
    .locals 0

    .line 276
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$5;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 279
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
