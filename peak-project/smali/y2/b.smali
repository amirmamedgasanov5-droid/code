.class public final Ly2/b;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/g;


# static fields
.field public static final I:Ly2/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ly2/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/l;-><init>(I)V

    sput-object v0, Ly2/b;->I:Ly2/b;

    return-void
.end method


# virtual methods
.method public final bridge synthetic c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LQ/l;

    check-cast p2, Lx2/k;

    check-cast p3, Lv0/r;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
