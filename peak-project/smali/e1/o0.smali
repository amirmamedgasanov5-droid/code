.class public final Le1/o0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lv0/g0;

.field public final b:Lv0/g0;

.field public final c:Lv0/c0;

.field public final d:Lv0/e0;

.field public final e:Lv0/c0;

.field public final f:Le1/o;

.field public final g:Le1/o;

.field public h:J

.field public i:J

.field public j:J

.field public k:J


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, Le1/o0;->a:Lv0/g0;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, Le1/o0;->b:Lv0/g0;

    new-instance v0, Lv0/c0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lv0/c0;-><init>(F)V

    iput-object v0, p0, Le1/o0;->c:Lv0/c0;

    new-instance v0, Lv0/e0;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lv0/e0;-><init>(J)V

    iput-object v0, p0, Le1/o0;->d:Lv0/e0;

    new-instance v0, Lv0/c0;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, Lv0/c0;-><init>(F)V

    iput-object v0, p0, Le1/o0;->e:Lv0/c0;

    const-string v0, " source"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Le1/o;

    invoke-direct {v1, v0}, Le1/o;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Le1/o0;->f:Le1/o;

    const-string v0, " target"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Le1/o;

    invoke-direct {v0, p1}, Le1/o;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Le1/o0;->g:Le1/o;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Le1/o0;->h:J

    iput-wide v0, p0, Le1/o0;->i:J

    iput-wide v0, p0, Le1/o0;->j:J

    iput-wide v0, p0, Le1/o0;->k:J

    return-void
.end method
