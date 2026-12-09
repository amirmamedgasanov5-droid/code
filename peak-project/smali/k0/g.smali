.class public final Lk0/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lm0/f;


# instance fields
.field public final a:Landroid/view/View;

.field public final b:LK4/c;

.field public final c:LK4/a;

.field public final d:LT/q0;

.field public final e:LF0/z;

.field public final f:Lk0/a;

.field public final g:Lk0/a;

.field public h:Landroid/view/ActionMode;

.field public i:LH/i;


# direct methods
.method public constructor <init>(Landroid/view/View;LK4/c;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk0/g;->a:Landroid/view/View;

    iput-object p2, p0, Lk0/g;->b:LK4/c;

    iput-object p3, p0, Lk0/g;->c:LK4/a;

    new-instance p1, LT/q0;

    invoke-direct {p1}, LT/q0;-><init>()V

    iput-object p1, p0, Lk0/g;->d:LT/q0;

    new-instance p1, LF0/z;

    new-instance p2, Lk0/a;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lk0/a;-><init>(Lk0/g;I)V

    invoke-direct {p1, p2}, LF0/z;-><init>(LK4/c;)V

    iput-object p1, p0, Lk0/g;->e:LF0/z;

    new-instance p1, Lk0/a;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lk0/a;-><init>(Lk0/g;I)V

    iput-object p1, p0, Lk0/g;->f:Lk0/a;

    new-instance p1, Lk0/a;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lk0/a;-><init>(Lk0/g;I)V

    iput-object p1, p0, Lk0/g;->g:Lk0/a;

    return-void
.end method


# virtual methods
.method public final a(Lm0/e;LD4/j;)Ljava/lang/Object;
    .locals 4

    new-instance v0, Lk0/f;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v1, v2}, Lk0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;LB4/d;I)V

    sget-object p1, LT/l0;->I:LT/l0;

    iget-object v2, p0, Lk0/g;->d:LT/q0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, LT/o0;

    invoke-direct {v3, p1, v2, v0, v1}, LT/o0;-><init>(LT/l0;LT/q0;LK4/c;LB4/d;)V

    invoke-static {v3, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
