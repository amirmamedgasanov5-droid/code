.class public final Ls4/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr4/a;


# instance fields
.field public final a:Ls4/b;

.field public final b:Ls4/b;

.field public final c:Ls4/b;

.field public final d:Z


# direct methods
.method public constructor <init>(Ls4/b;Ls4/b;Ls4/b;)V
    .locals 1

    const-string v0, "backdrop2"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backdrop3"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls4/a;->a:Ls4/b;

    iput-object p2, p0, Ls4/a;->b:Ls4/b;

    iput-object p3, p0, Ls4/a;->c:Ls4/b;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ls4/a;->d:Z

    return-void
.end method


# virtual methods
.method public final a(LQ0/d;LD1/c;Le1/v;LK4/c;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ls4/a;->a:Ls4/b;

    invoke-virtual {v0, p1, p2, p3, p4}, Ls4/b;->a(LQ0/d;LD1/c;Le1/v;LK4/c;)V

    iget-object v0, p0, Ls4/a;->b:Ls4/b;

    invoke-virtual {v0, p1, p2, p3, p4}, Ls4/b;->a(LQ0/d;LD1/c;Le1/v;LK4/c;)V

    iget-object v0, p0, Ls4/a;->c:Ls4/b;

    invoke-virtual {v0, p1, p2, p3, p4}, Ls4/b;->a(LQ0/d;LD1/c;Le1/v;LK4/c;)V

    return-void
.end method

.method public final b()Z
    .locals 1

    iget-boolean v0, p0, Ls4/a;->d:Z

    return v0
.end method
