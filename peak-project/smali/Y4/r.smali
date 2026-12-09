.class public final LY4/r;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# static fields
.field public static final I:LY4/r;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LY4/r;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/l;-><init>(I)V

    sput-object v0, LY4/r;->I:LY4/r;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, LB4/g;

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
