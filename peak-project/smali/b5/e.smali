.class public final Lb5/e;
.super Lb5/h;
.source "SourceFile"


# static fields
.field public static final L:Lb5/e;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lb5/e;

    sget v2, Lb5/k;->c:I

    sget v3, Lb5/k;->d:I

    sget-wide v4, Lb5/k;->e:J

    sget-object v6, Lb5/k;->a:Ljava/lang/String;

    invoke-direct {v0}, LU4/s;-><init>()V

    new-instance v7, Lb5/c;

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lb5/c;-><init>(IIJLjava/lang/String;)V

    iput-object v7, v0, Lb5/h;->K:Lb5/c;

    sput-object v0, Lb5/e;->L:Lb5/e;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Dispatchers.Default cannot be closed"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "Dispatchers.Default"

    return-object v0
.end method
