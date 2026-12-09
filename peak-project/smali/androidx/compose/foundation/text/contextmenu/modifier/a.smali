.class public abstract Landroidx/compose/foundation/text/contextmenu/modifier/a;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;LX2/f;)LH0/q;
    .locals 1

    new-instance v0, Landroidx/compose/foundation/text/contextmenu/modifier/AddTextContextMenuDataComponentsWithContextElement;

    invoke-direct {v0, p1}, Landroidx/compose/foundation/text/contextmenu/modifier/AddTextContextMenuDataComponentsWithContextElement;-><init>(LX2/f;)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lq0/O;)LH0/q;
    .locals 1

    new-instance v0, Landroidx/compose/foundation/text/contextmenu/modifier/TextContextMenuGestureElement;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/text/contextmenu/modifier/TextContextMenuGestureElement;-><init>(Lq0/O;)V

    return-object v0
.end method

.method public static final c(LH0/q;LC/f;Lq0/O;Lq0/P;Lf0/n;)LH0/q;
    .locals 1

    new-instance v0, Landroidx/compose/foundation/text/contextmenu/modifier/TextContextMenuToolbarHandlerElement;

    invoke-direct {v0, p1, p2, p3, p4}, Landroidx/compose/foundation/text/contextmenu/modifier/TextContextMenuToolbarHandlerElement;-><init>(LC/f;Lq0/O;Lq0/P;Lf0/n;)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method
