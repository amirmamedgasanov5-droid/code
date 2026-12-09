.class public final LO3/R4;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static j:LO3/b5;

.field public static final k:LO3/g5;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:LO3/P4;

.field public final d:Li4/j;

.field public final e:LT3/j;

.field public final f:LT3/j;

.field public final g:Ljava/lang/String;

.field public final h:I

.field public final i:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "optional-module-barcode"

    const-string v1, "com.google.android.gms.vision.barcode"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LO3/g5;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, LO3/g5;-><init>(I[Ljava/lang/Object;)V

    sput-object v1, LO3/R4;->k:LO3/g5;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Li4/j;LO3/P4;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, LO3/R4;->i:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LO3/R4;->a:Ljava/lang/String;

    invoke-static {p1}, Li4/c;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LO3/R4;->b:Ljava/lang/String;

    iput-object p2, p0, LO3/R4;->d:Li4/j;

    iput-object p3, p0, LO3/R4;->c:LO3/P4;

    invoke-static {}, LO3/W4;->c()V

    const-string p3, "vision-common"

    iput-object p3, p0, LO3/R4;->g:Ljava/lang/String;

    invoke-static {}, Li4/f;->a()Li4/f;

    move-result-object v0

    new-instance v1, LB/b;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0}, LB/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Li4/f;->b(Ljava/util/concurrent/Callable;)LT3/j;

    move-result-object v0

    iput-object v0, p0, LO3/R4;->e:LT3/j;

    invoke-static {}, Li4/f;->a()Li4/f;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LN3/q;

    const/4 v2, 0x1

    invoke-direct {v1, p2, v2}, LN3/q;-><init>(Li4/j;I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Li4/f;->b(Ljava/util/concurrent/Callable;)LT3/j;

    move-result-object p2

    iput-object p2, p0, LO3/R4;->f:LT3/j;

    sget-object p2, LO3/R4;->k:LO3/g5;

    invoke-virtual {p2, p3}, LO3/g5;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2, p3}, LO3/g5;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, LE3/f;->d(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    iput p1, p0, LO3/R4;->h:I

    return-void
.end method
