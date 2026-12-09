.class public final Ly2/d;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/f;


# static fields
.field public static final I:Ly2/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ly2/d;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/l;-><init>(I)V

    sput-object v0, Ly2/d;->I:Ly2/d;

    return-void
.end method


# virtual methods
.method public final bridge synthetic d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lx2/k;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
