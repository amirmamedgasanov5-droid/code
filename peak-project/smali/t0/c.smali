.class public abstract Lt0/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F

.field public static final b:LH0/q;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0xa

    int-to-float v0, v0

    sput v0, Lt0/c;->a:F

    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v2, Lt0/a;->I:Lt0/a;

    invoke-static {v1, v2}, Landroidx/compose/ui/layout/a;->a(LH0/q;LK4/f;)LH0/q;

    move-result-object v1

    sget-object v2, Lt0/b;->I:Lt0/b;

    new-instance v3, Landroidx/compose/ui/semantics/AppendedSemanticsElement;

    const/4 v4, 0x1

    invoke-direct {v3, v2, v4}, Landroidx/compose/ui/semantics/AppendedSemanticsElement;-><init>(LK4/c;Z)V

    invoke-interface {v1, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v0

    sput-object v0, Lt0/c;->b:LH0/q;

    return-void
.end method
