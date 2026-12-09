.class public final LO3/R0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ3/d;


# static fields
.field public static final a:LO3/R0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LO3/R0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LO3/R0;->a:LO3/R0;

    new-instance v0, LO3/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LO3/a;-><init>(I)V

    const-class v1, LO3/e;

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
