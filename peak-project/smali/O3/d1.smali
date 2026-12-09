.class public final LO3/d1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:LO3/d1;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LO3/d1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LO3/d1;->a:LO3/d1;

    new-instance v0, LO3/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LO3/a;-><init>(I)V

    const-class v1, LO3/e;

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v2, 0x3

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v2, 0x4

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v2, 0x5

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v2, 0x7

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/16 v2, 0x8

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/16 v2, 0x9

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    const/16 v2, 0xa

    invoke-static {v0, v2}, LA/f;->f(Ljava/util/HashMap;I)LO3/a;

    move-result-object v0

    invoke-static {v1, v0}, LA/f;->p(Ljava/lang/Class;LO3/a;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {v0}, LA/f;->z(Ljava/util/HashMap;)V

    return-void
.end method


# virtual methods
.method public final synthetic a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p1}, LA/f;->i(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    move-result-object p1

    throw p1
.end method
