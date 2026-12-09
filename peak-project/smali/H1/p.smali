.class public final LH1/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# instance fields
.field public final synthetic a:LH1/J;

.field public final synthetic b:LD1/m;


# direct methods
.method public constructor <init>(LH1/J;LD1/m;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LH1/p;->a:LH1/J;

    iput-object p2, p0, LH1/p;->b:LD1/m;

    return-void
.end method


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 0

    iget-object p2, p0, LH1/p;->a:LH1/J;

    iget-object p3, p0, LH1/p;->b:LD1/m;

    invoke-virtual {p2, p3}, LH1/J;->setParentLayoutDirection(LD1/m;)V

    sget-object p2, LH1/f;->L:LH1/f;

    sget-object p3, Ly4/t;->I:Ly4/t;

    const/4 p4, 0x0

    invoke-interface {p1, p4, p4, p3, p2}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
