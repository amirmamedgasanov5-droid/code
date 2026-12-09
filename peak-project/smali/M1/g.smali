.class public final LM1/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LM1/d;


# instance fields
.field public final a:LR1/e;

.field public final b:LR1/e;

.field public final c:I

.field public final d:I

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(LR1/e;LR1/e;IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM1/g;->a:LR1/e;

    iput-object p2, p0, LM1/g;->b:LR1/e;

    iput p3, p0, LM1/g;->d:I

    iput p4, p0, LM1/g;->c:I

    iput-object p5, p0, LM1/g;->e:Ljava/lang/String;

    return-void
.end method
