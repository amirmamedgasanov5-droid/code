.class public final Lf0/Q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final g:Lf0/Q;


# instance fields
.field public final a:LK4/c;

.field public final b:LK4/c;

.field public final c:LK4/c;

.field public final d:LK4/c;

.field public final e:LK4/c;

.field public final f:LK4/c;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v7, Lf0/Q;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lf0/Q;-><init>(LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;)V

    sput-object v7, Lf0/Q;->g:Lf0/Q;

    return-void
.end method

.method public constructor <init>(LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/Q;->a:LK4/c;

    iput-object p2, p0, Lf0/Q;->b:LK4/c;

    iput-object p3, p0, Lf0/Q;->c:LK4/c;

    iput-object p4, p0, Lf0/Q;->d:LK4/c;

    iput-object p5, p0, Lf0/Q;->e:LK4/c;

    iput-object p6, p0, Lf0/Q;->f:LK4/c;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lf0/Q;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lf0/Q;

    iget-object v1, p1, Lf0/Q;->a:LK4/c;

    iget-object v3, p0, Lf0/Q;->a:LK4/c;

    if-ne v3, v1, :cond_2

    iget-object v1, p0, Lf0/Q;->b:LK4/c;

    iget-object v3, p1, Lf0/Q;->b:LK4/c;

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lf0/Q;->c:LK4/c;

    iget-object v3, p1, Lf0/Q;->c:LK4/c;

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lf0/Q;->d:LK4/c;

    iget-object v3, p1, Lf0/Q;->d:LK4/c;

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lf0/Q;->e:LK4/c;

    iget-object v3, p1, Lf0/Q;->e:LK4/c;

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lf0/Q;->f:LK4/c;

    iget-object p1, p1, Lf0/Q;->f:LK4/c;

    if-ne v1, p1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0
.end method

.method public final hashCode()I
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lf0/Q;->a:LK4/c;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lf0/Q;->b:LK4/c;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lf0/Q;->c:LK4/c;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_2

    :cond_2
    move v2, v0

    :goto_2
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lf0/Q;->d:LK4/c;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_3

    :cond_3
    move v2, v0

    :goto_3
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lf0/Q;->e:LK4/c;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_4

    :cond_4
    move v2, v0

    :goto_4
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lf0/Q;->f:LK4/c;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :cond_5
    add-int/2addr v1, v0

    return v1
.end method
