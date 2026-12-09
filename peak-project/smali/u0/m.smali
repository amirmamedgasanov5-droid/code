.class public abstract Lu0/m;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lr1/N;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    new-instance v13, LC1/i;

    sget v0, LC1/f;->b:F

    const/4 v1, 0x0

    invoke-direct {v13, v1, v0}, LC1/i;-><init>(IF)V

    sget-object v0, Lr1/N;->d:Lr1/N;

    sget-object v12, Lt0/d;->a:Lr1/w;

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const v14, 0xe7ffff

    invoke-static/range {v0 .. v14}, Lr1/N;->a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;

    move-result-object v0

    sput-object v0, Lu0/m;->a:Lr1/N;

    return-void
.end method
