.class public final LR/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LR/E0;

.field public final b:Ljava/lang/Object;

.field public final c:J

.field public final d:LK4/a;

.field public final e:Lv0/g0;

.field public f:LR/r;

.field public g:J

.field public h:J

.field public final i:Lv0/g0;


# direct methods
.method public constructor <init>(Ljava/lang/Object;LR/E0;LR/r;JLjava/lang/Object;JLK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LR/k;->a:LR/E0;

    iput-object p6, p0, LR/k;->b:Ljava/lang/Object;

    iput-wide p7, p0, LR/k;->c:J

    iput-object p9, p0, LR/k;->d:LK4/a;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/k;->e:Lv0/g0;

    invoke-static {p3}, LR/d;->g(LR/r;)LR/r;

    move-result-object p1

    iput-object p1, p0, LR/k;->f:LR/r;

    iput-wide p4, p0, LR/k;->g:J

    const-wide/high16 p1, -0x8000000000000000L

    iput-wide p1, p0, LR/k;->h:J

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/k;->i:Lv0/g0;

    return-void
.end method
