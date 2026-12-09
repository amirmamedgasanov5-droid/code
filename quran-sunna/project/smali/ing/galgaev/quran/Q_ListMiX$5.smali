.class Ling/galgaev/quran/Q_ListMiX$5;
.super Landroidx/appcompat/app/ActionBarDrawerToggle;
.source "Q_ListMiX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_ListMiX;->bokovayaPanel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V
    .locals 6

    .line 1187
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$5;->this$0:Ling/galgaev/quran/Q_ListMiX;

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Landroidx/appcompat/app/ActionBarDrawerToggle;-><init>(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V

    return-void
.end method


# virtual methods
.method public onDrawerClosed(Landroid/view/View;)V
    .locals 0

    .line 1196
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$5;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$2000(Ling/galgaev/quran/Q_ListMiX;)V

    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
    .locals 0

    return-void
.end method
