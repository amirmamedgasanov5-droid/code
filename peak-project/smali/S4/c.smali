.class public final LS4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR4/g;


# instance fields
.field public final a:Ljava/lang/CharSequence;

.field public final b:I

.field public final c:I

.field public final d:LS4/r;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;IILS4/r;)V
    .locals 1

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS4/c;->a:Ljava/lang/CharSequence;

    iput p2, p0, LS4/c;->b:I

    iput p3, p0, LS4/c;->c:I

    iput-object p4, p0, LS4/c;->d:LS4/r;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, LS4/b;

    invoke-direct {v0, p0}, LS4/b;-><init>(LS4/c;)V

    return-object v0
.end method
