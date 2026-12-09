.class Ling/galgaev/quran/Q_Naizust$7;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust;->coloringListItem(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_Naizust;

.field final synthetic val$posElement:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_Naizust;I)V
    .locals 0

    .line 1299
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$7;->this$0:Ling/galgaev/quran/Q_Naizust;

    iput p2, p0, Ling/galgaev/quran/Q_Naizust$7;->val$posElement:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1303
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$7;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    new-instance v1, Ling/galgaev/quran/Q_Naizust$7$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_Naizust$7$1;-><init>(Ling/galgaev/quran/Q_Naizust$7;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
