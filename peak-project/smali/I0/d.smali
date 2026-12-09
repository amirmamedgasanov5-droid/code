.class public final LI0/d;
.super LI0/j;
.source "SourceFile"


# instance fields
.field public final a:Lh4/c;

.field public final b:Lo1/q;

.field public final c:Lh1/v;

.field public final d:Lp1/a;

.field public final e:Ljava/lang/String;

.field public final f:Landroid/graphics/Rect;

.field public final g:Landroid/view/autofill/AutofillId;

.field public final h:LO/z;

.field public i:Z


# direct methods
.method public constructor <init>(Lh4/c;Lo1/q;Lh1/v;Lp1/a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI0/d;->a:Lh4/c;

    iput-object p2, p0, LI0/d;->b:Lo1/q;

    iput-object p3, p0, LI0/d;->c:Lh1/v;

    iput-object p4, p0, LI0/d;->d:Lp1/a;

    iput-object p5, p0, LI0/d;->e:Ljava/lang/String;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, LI0/d;->f:Landroid/graphics/Rect;

    const/4 p1, 0x1

    invoke-virtual {p3, p1}, Landroid/view/View;->setImportantForAutofill(I)V

    invoke-virtual {p3}, Landroid/view/View;->getAutofillId()Landroid/view/autofill/AutofillId;

    move-result-object p1

    if-eqz p1, :cond_0

    iput-object p1, p0, LI0/d;->g:Landroid/view/autofill/AutofillId;

    new-instance p1, LO/z;

    invoke-direct {p1}, LO/z;-><init>()V

    iput-object p1, p0, LI0/d;->h:LO/z;

    return-void

    :cond_0
    const-string p1, "Required value was null."

    invoke-static {p1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p1

    throw p1
.end method
