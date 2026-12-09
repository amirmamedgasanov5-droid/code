.class public final enum LI3/r;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/r;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum J:LI3/r;

.field public static final enum K:LI3/r;

.field public static final enum L:LI3/r;

.field public static final enum M:LI3/r;

.field public static final enum N:LI3/r;

.field public static final enum O:LI3/r;

.field public static final enum P:LI3/r;

.field public static final enum Q:LI3/r;

.field public static final enum R:LI3/r;

.field public static final enum S:LI3/r;

.field public static final enum T:LI3/r;

.field public static final enum U:LI3/r;

.field public static final synthetic V:[LI3/r;


# instance fields
.field public final I:I


# direct methods
.method static constructor <clinit>()V
    .locals 15

    new-instance v0, LI3/r;

    const-string v1, "NOT_SUPPORTED_ERR"

    const/4 v2, 0x0

    const/16 v3, 0x9

    invoke-direct {v0, v2, v3, v1}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v0, LI3/r;->J:LI3/r;

    new-instance v1, LI3/r;

    const-string v2, "INVALID_STATE_ERR"

    const/4 v4, 0x1

    const/16 v5, 0xb

    invoke-direct {v1, v4, v5, v2}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v1, LI3/r;->K:LI3/r;

    new-instance v2, LI3/r;

    const/16 v4, 0x12

    const-string v6, "SECURITY_ERR"

    const/4 v7, 0x2

    invoke-direct {v2, v7, v4, v6}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v2, LI3/r;->L:LI3/r;

    new-instance v4, LI3/r;

    const/16 v6, 0x13

    const-string v7, "NETWORK_ERR"

    const/4 v8, 0x3

    invoke-direct {v4, v8, v6, v7}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v4, LI3/r;->M:LI3/r;

    new-instance v6, LI3/r;

    const/16 v7, 0x14

    const-string v8, "ABORT_ERR"

    const/4 v9, 0x4

    invoke-direct {v6, v9, v7, v8}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v6, LI3/r;->N:LI3/r;

    new-instance v7, LI3/r;

    const/16 v8, 0x17

    const-string v9, "TIMEOUT_ERR"

    const/4 v10, 0x5

    invoke-direct {v7, v10, v8, v9}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v7, LI3/r;->O:LI3/r;

    new-instance v8, LI3/r;

    const/16 v9, 0x1b

    const-string v10, "ENCODING_ERR"

    const/4 v11, 0x6

    invoke-direct {v8, v11, v9, v10}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v8, LI3/r;->P:LI3/r;

    new-instance v9, LI3/r;

    const/16 v10, 0x1c

    const-string v11, "UNKNOWN_ERR"

    const/4 v12, 0x7

    invoke-direct {v9, v12, v10, v11}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v9, LI3/r;->Q:LI3/r;

    new-instance v10, LI3/r;

    const/16 v11, 0x1d

    const-string v12, "CONSTRAINT_ERR"

    const/16 v13, 0x8

    invoke-direct {v10, v13, v11, v12}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v10, LI3/r;->R:LI3/r;

    new-instance v11, LI3/r;

    const-string v12, "DATA_ERR"

    const/16 v13, 0x1e

    invoke-direct {v11, v3, v13, v12}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v11, LI3/r;->S:LI3/r;

    new-instance v12, LI3/r;

    const/16 v3, 0x23

    const-string v13, "NOT_ALLOWED_ERR"

    const/16 v14, 0xa

    invoke-direct {v12, v14, v3, v13}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v12, LI3/r;->T:LI3/r;

    new-instance v13, LI3/r;

    const-string v3, "ATTESTATION_NOT_PRIVATE_ERR"

    const/16 v14, 0x24

    invoke-direct {v13, v5, v14, v3}, LI3/r;-><init>(IILjava/lang/String;)V

    sput-object v13, LI3/r;->U:LI3/r;

    move-object v3, v4

    move-object v4, v6

    move-object v5, v7

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    move-object v9, v11

    move-object v10, v12

    move-object v11, v13

    filled-new-array/range {v0 .. v11}, [LI3/r;

    move-result-object v0

    sput-object v0, LI3/r;->V:[LI3/r;

    new-instance v0, LI3/X;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, LI3/X;-><init>(I)V

    sput-object v0, LI3/r;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, LI3/r;->I:I

    return-void
.end method

.method public static a(I)LI3/r;
    .locals 5

    invoke-static {}, LI3/r;->values()[LI3/r;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget v4, v3, LI3/r;->I:I

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, LI3/q;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "Error code "

    const-string v2, " is not supported"

    invoke-static {v1, p0, v2}, Lq/q;->b(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)LI3/r;
    .locals 1

    const-class v0, LI3/r;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, LI3/r;

    return-object p0
.end method

.method public static values()[LI3/r;
    .locals 1

    sget-object v0, LI3/r;->V:[LI3/r;

    invoke-virtual {v0}, [LI3/r;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LI3/r;

    return-object v0
.end method


# virtual methods
.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    iget p2, p0, LI3/r;->I:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
