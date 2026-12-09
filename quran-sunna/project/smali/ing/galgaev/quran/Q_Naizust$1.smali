.class Ling/galgaev/quran/Q_Naizust$1;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_Naizust;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_Naizust;)V
    .locals 0

    .line 185
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$1;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 189
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$1;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_Naizust;->hideCustAppBar()V

    return-void
.end method
