.class public abstract Landroidx/compose/foundation/text/handwriting/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lg1/o;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x28

    int-to-float v0, v0

    const/16 v1, 0xa

    int-to-float v1, v1

    new-instance v2, Lg1/o;

    invoke-direct {v2, v1, v0, v1, v0}, Lg1/o;-><init>(FFFF)V

    sput-object v2, Landroidx/compose/foundation/text/handwriting/a;->a:Lg1/o;

    return-void
.end method

.method public static final a(ZZLK4/a;)LH0/q;
    .locals 1

    sget-object v0, LH0/n;->a:LH0/n;

    if-eqz p0, :cond_1

    sget-boolean p0, Ln0/c;->a:Z

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    new-instance v0, Landroidx/compose/ui/input/pointer/StylusHoverIconModifierElement;

    sget-object p0, Landroidx/compose/foundation/text/handwriting/a;->a:Lg1/o;

    invoke-direct {v0, p0}, Landroidx/compose/ui/input/pointer/StylusHoverIconModifierElement;-><init>(Lg1/o;)V

    :cond_0
    new-instance p0, Landroidx/compose/foundation/text/handwriting/StylusHandwritingElement;

    invoke-direct {p0, p2}, Landroidx/compose/foundation/text/handwriting/StylusHandwritingElement;-><init>(LK4/a;)V

    invoke-interface {v0, p0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    :cond_1
    return-object v0
.end method
