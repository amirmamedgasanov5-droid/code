.class public final LN2/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lv0/g0;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LD1/l;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, LD1/l;-><init>(J)V

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LN2/a;->a:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    iget-object v0, p0, LN2/a;->a:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/l;

    iget-wide v0, v0, LD1/l;->a:J

    return-wide v0
.end method
