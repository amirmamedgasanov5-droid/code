.class public final LS1/b;
.super LC/f;
.source "SourceFile"


# instance fields
.field public final K:LS1/a;


# direct methods
.method public constructor <init>(Lapp/repeatit/MainActivity;)V
    .locals 1

    const/16 v0, 0xa

    invoke-direct {p0, v0, p1}, LC/f;-><init>(ILjava/lang/Object;)V

    new-instance v0, LS1/a;

    invoke-direct {v0, p0, p1}, LS1/a;-><init>(LS1/b;Lapp/repeatit/MainActivity;)V

    iput-object v0, p0, LS1/b;->K:LS1/a;

    return-void
.end method


# virtual methods
.method public final q()V
    .locals 3

    iget-object v0, p0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lapp/repeatit/MainActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const-string v2, "activity.theme"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0, v1, v2}, LC/f;->w(Landroid/content/res/Resources$Theme;Landroid/util/TypedValue;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, LS1/b;->K:LS1/a;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    return-void
.end method
