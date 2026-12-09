.class public final Ls0/f;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final I:Ls0/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ls0/f;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/l;-><init>(I)V

    sput-object v0, Ls0/f;->I:Ls0/f;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lo1/j;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lo1/v;->c(Lo1/j;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
