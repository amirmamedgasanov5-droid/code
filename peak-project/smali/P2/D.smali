.class public final synthetic LP2/D;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final I:LP2/D;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v6, LP2/D;

    const-string v4, "formatKg(F)Ljava/lang/String;"

    const/4 v5, 0x1

    const/4 v1, 0x1

    const-class v2, LP2/c;

    const-string v3, "formatKg"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v6, LP2/D;->I:LP2/D;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p1}, LP2/c;->d(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
