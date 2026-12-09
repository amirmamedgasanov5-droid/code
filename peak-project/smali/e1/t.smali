.class public final Le1/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/M;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/util/Map;

.field public final synthetic d:LK4/c;


# direct methods
.method public constructor <init>(IILjava/util/Map;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Le1/t;->a:I

    iput p2, p0, Le1/t;->b:I

    iput-object p3, p0, Le1/t;->c:Ljava/util/Map;

    iput-object p4, p0, Le1/t;->d:LK4/c;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Le1/t;->a:I

    return v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Le1/t;->b:I

    return v0
.end method

.method public final c()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Le1/t;->c:Ljava/util/Map;

    return-object v0
.end method

.method public final d()V
    .locals 0

    return-void
.end method

.method public final e()LK4/c;
    .locals 1

    iget-object v0, p0, Le1/t;->d:LK4/c;

    return-object v0
.end method
