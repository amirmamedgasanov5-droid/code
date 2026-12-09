.class Ling/galgaev/quran/activity/KrepostAddDua_Activity$1;
.super Ljava/lang/Object;
.source "KrepostAddDua_Activity.java"

# interfaces
.implements Landroidx/appcompat/widget/SearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/KrepostAddDua_Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)V
    .locals 0

    .line 59
    iput-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity$1;->this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 0

    .line 68
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    const/4 p1, 0x0

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
