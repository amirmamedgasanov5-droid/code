.class public final enum LI3/K;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/K;",
            ">;"
        }
    .end annotation
.end field

.field public static final synthetic J:[LI3/K;


# instance fields
.field public final I:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, LI3/K;

    const/4 v1, 0x0

    const-string v2, "required"

    const-string v3, "USER_VERIFICATION_REQUIRED"

    invoke-direct {v0, v3, v1, v2}, LI3/K;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    new-instance v1, LI3/K;

    const/4 v2, 0x1

    const-string v3, "preferred"

    const-string v4, "USER_VERIFICATION_PREFERRED"

    invoke-direct {v1, v4, v2, v3}, LI3/K;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    new-instance v2, LI3/K;

    const/4 v3, 0x2

    const-string v4, "discouraged"

    const-string v5, "USER_VERIFICATION_DISCOURAGED"

    invoke-direct {v2, v5, v3, v4}, LI3/K;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    filled-new-array {v0, v1, v2}, [LI3/K;

    move-result-object v0

    sput-object v0, LI3/K;->J:[LI3/K;

    new-instance v0, LG2/a;

    const/16 v1, 0x17

    invoke-direct {v0, v1}, LG2/a;-><init>(I)V

    sput-object v0, LI3/K;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, LI3/K;->I:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)LI3/K;
    .locals 5

    invoke-static {}, LI3/K;->values()[LI3/K;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, v3, LI3/K;->I:Ljava/lang/String;

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, LI3/U;

    const-string v1, "User verification requirement "

    const-string v2, " not supported"

    invoke-static {v1, p0, v2}, LA/f;->B(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static values()[LI3/K;
    .locals 1

    sget-object v0, LI3/K;->J:[LI3/K;

    invoke-virtual {v0}, [LI3/K;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LI3/K;

    return-object v0
.end method


# virtual methods
.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, LI3/K;->I:Ljava/lang/String;

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    iget-object p2, p0, LI3/K;->I:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
