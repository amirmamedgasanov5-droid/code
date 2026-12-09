.class public final LP3/e8;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LP3/e8;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:Ljava/lang/String;

.field public final J:Landroid/graphics/Rect;

.field public final K:Ljava/util/ArrayList;

.field public final L:Ljava/lang/String;

.field public final M:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LP3/j1;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, LP3/j1;-><init>(I)V

    sput-object v0, LP3/e8;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/ArrayList;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/e8;->I:Ljava/lang/String;

    iput-object p2, p0, LP3/e8;->J:Landroid/graphics/Rect;

    iput-object p3, p0, LP3/e8;->K:Ljava/util/ArrayList;

    iput-object p4, p0, LP3/e8;->L:Ljava/lang/String;

    iput-object p5, p0, LP3/e8;->M:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, LP3/e8;->I:Ljava/lang/String;

    invoke-static {p1, v1, v2}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v1, 0x2

    iget-object v2, p0, LP3/e8;->J:Landroid/graphics/Rect;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 p2, 0x3

    iget-object v1, p0, LP3/e8;->K:Ljava/util/ArrayList;

    invoke-static {p1, p2, v1}, LP3/T4;->f(Landroid/os/Parcel;ILjava/util/List;)V

    const/4 p2, 0x4

    iget-object v1, p0, LP3/e8;->L:Ljava/lang/String;

    invoke-static {p1, p2, v1}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 p2, 0x5

    iget-object v1, p0, LP3/e8;->M:Ljava/util/ArrayList;

    invoke-static {p1, p2, v1}, LP3/T4;->f(Landroid/os/Parcel;ILjava/util/List;)V

    invoke-static {p1, v0}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
