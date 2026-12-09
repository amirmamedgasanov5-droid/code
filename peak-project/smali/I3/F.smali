.class public final enum LI3/F;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/F;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum J:LI3/F;

.field public static final synthetic K:[LI3/F;


# instance fields
.field public final I:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, LI3/F;

    const/4 v1, 0x0

    const-string v2, "discouraged"

    const-string v3, "RESIDENT_KEY_DISCOURAGED"

    invoke-direct {v0, v3, v1, v2}, LI3/F;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    new-instance v1, LI3/F;

    const/4 v2, 0x1

    const-string v3, "preferred"

    const-string v4, "RESIDENT_KEY_PREFERRED"

    invoke-direct {v1, v4, v2, v3}, LI3/F;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    new-instance v2, LI3/F;

    const/4 v3, 0x2

    const-string v4, "required"

    const-string v5, "RESIDENT_KEY_REQUIRED"

    invoke-direct {v2, v5, v3, v4}, LI3/F;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, LI3/F;->J:LI3/F;

    filled-new-array {v0, v1, v2}, [LI3/F;

    move-result-object v0

    sput-object v0, LI3/F;->K:[LI3/F;

    new-instance v0, LG2/a;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, LG2/a;-><init>(I)V

    sput-object v0, LI3/F;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, LI3/F;->I:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)LI3/F;
    .locals 5

    invoke-static {}, LI3/F;->values()[LI3/F;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, v3, LI3/F;->I:Ljava/lang/String;

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, LI3/E;

    const-string v1, "Resident key requirement "

    const-string v2, " not supported"

    invoke-static {v1, p0, v2}, LA/f;->B(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)LI3/F;
    .locals 1

    const-class v0, LI3/F;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LI3/F;

    return-object p0
.end method

.method public static values()[LI3/F;
    .locals 1

    sget-object v0, LI3/F;->K:[LI3/F;

    invoke-virtual {v0}, [LI3/F;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LI3/F;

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

    iget-object v0, p0, LI3/F;->I:Ljava/lang/String;

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    iget-object p2, p0, LI3/F;->I:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
