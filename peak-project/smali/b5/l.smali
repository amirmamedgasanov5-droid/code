.class public final Lb5/l;
.super LU4/s;
.source "SourceFile"


# static fields
.field public static final K:Lb5/l;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lb5/l;

    invoke-direct {v0}, LU4/s;-><init>()V

    sput-object v0, Lb5/l;->K:Lb5/l;

    return-void
.end method


# virtual methods
.method public final y(LB4/i;Ljava/lang/Runnable;)V
    .locals 2

    sget-object p1, Lb5/e;->L:Lb5/e;

    sget-object v0, Lb5/k;->h:LE3/k;

    iget-object p1, p1, Lb5/h;->K:Lb5/c;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1}, Lb5/c;->d(Ljava/lang/Runnable;LE3/k;Z)V

    return-void
.end method

.method public final z(LB4/i;Ljava/lang/Runnable;)V
    .locals 2

    sget-object p1, Lb5/e;->L:Lb5/e;

    sget-object v0, Lb5/k;->h:LE3/k;

    iget-object p1, p1, Lb5/h;->K:Lb5/c;

    const/4 v1, 0x1

    invoke-virtual {p1, p2, v0, v1}, Lb5/c;->d(Ljava/lang/Runnable;LE3/k;Z)V

    return-void
.end method
