.class Ling/galgaev/quran/Q_ListMiX$DrawerItemClickListener;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_ListMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DrawerItemClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;


# direct methods
.method private constructor <init>(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 1283
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$DrawerItemClickListener;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ling/galgaev/quran/Q_ListMiX;Ling/galgaev/quran/Q_ListMiX$1;)V
    .locals 0

    .line 1283
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_ListMiX$DrawerItemClickListener;-><init>(Ling/galgaev/quran/Q_ListMiX;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 1287
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$DrawerItemClickListener;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1, p2, p3}, Ling/galgaev/quran/Q_ListMiX;->access$2200(Ling/galgaev/quran/Q_ListMiX;Landroid/view/View;I)V

    return-void
.end method
