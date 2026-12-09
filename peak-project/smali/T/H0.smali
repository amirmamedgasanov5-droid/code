.class public final LT/H0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/Q0;


# static fields
.field public static final i:Lo0/p;


# instance fields
.field public final a:Lv0/d0;

.field public final b:Lv0/d0;

.field public final c:LW/i;

.field public final d:Lv0/d0;

.field public e:F

.field public final f:LV/r;

.field public final g:Lv0/E;

.field public final h:Lv0/E;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LB4/b;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    new-instance v1, LR/F0;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    new-instance v2, Lo0/p;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v2, LT/H0;->i:Lo0/p;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv0/d0;

    invoke-direct {v0, p1}, Lv0/d0;-><init>(I)V

    iput-object v0, p0, LT/H0;->a:Lv0/d0;

    new-instance p1, Lv0/d0;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lv0/d0;-><init>(I)V

    iput-object p1, p0, LT/H0;->b:Lv0/d0;

    new-instance p1, LW/i;

    invoke-direct {p1}, LW/i;-><init>()V

    iput-object p1, p0, LT/H0;->c:LW/i;

    new-instance p1, Lv0/d0;

    const v0, 0x7fffffff

    invoke-direct {p1, v0}, Lv0/d0;-><init>(I)V

    iput-object p1, p0, LT/H0;->d:Lv0/d0;

    new-instance p1, LE0/e;

    const/16 v0, 0x8

    invoke-direct {p1, v0, p0}, LE0/e;-><init>(ILjava/lang/Object;)V

    new-instance v0, LV/r;

    invoke-direct {v0, p1}, LV/r;-><init>(LK4/c;)V

    iput-object v0, p0, LT/H0;->f:LV/r;

    new-instance p1, LT/G0;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, LT/G0;-><init>(LT/H0;I)V

    invoke-static {p1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    iput-object p1, p0, LT/H0;->g:Lv0/E;

    new-instance p1, LT/G0;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, LT/G0;-><init>(LT/H0;I)V

    invoke-static {p1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object p1

    iput-object p1, p0, LT/H0;->h:Lv0/E;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-object v0, p0, LT/H0;->g:Lv0/E;

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final b(F)F
    .locals 1

    iget-object v0, p0, LT/H0;->f:LV/r;

    invoke-virtual {v0, p1}, LV/r;->b(F)F

    move-result p1

    return p1
.end method

.method public final c()Z
    .locals 1

    iget-object v0, p0, LT/H0;->h:Lv0/E;

    invoke-virtual {v0}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LT/H0;->f:LV/r;

    invoke-virtual {v0, p1, p2, p3}, LV/r;->d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final e()Z
    .locals 1

    iget-object v0, p0, LT/H0;->f:LV/r;

    invoke-virtual {v0}, LV/r;->e()Z

    move-result v0

    return v0
.end method
