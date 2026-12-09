.class public final Lb0/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/d;


# instance fields
.field public final synthetic a:Lb0/n;

.field public final synthetic b:Lkotlin/jvm/internal/u;

.field public final synthetic c:I


# direct methods
.method public constructor <init>(Lb0/n;Lkotlin/jvm/internal/u;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb0/m;->a:Lb0/n;

    iput-object p2, p0, Lb0/m;->b:Lkotlin/jvm/internal/u;

    iput p3, p0, Lb0/m;->c:I

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 3

    iget-object v0, p0, Lb0/m;->b:Lkotlin/jvm/internal/u;

    iget-object v0, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v0, Lb0/k;

    iget-object v1, p0, Lb0/m;->a:Lb0/n;

    iget v2, p0, Lb0/m;->c:I

    invoke-virtual {v1, v0, v2}, Lb0/n;->k1(Lb0/k;I)Z

    move-result v0

    return v0
.end method
