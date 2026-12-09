.class public final Lh1/G;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lh1/G;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lh1/G;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lh1/G;->a:Lh1/G;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .locals 0

    invoke-static {p1}, LJ0/b;->y(Landroid/view/View;)V

    return-void
.end method

.method public final b(Landroid/view/View;)V
    .locals 1

    sget-object v0, Lh1/F;->a:Lh1/F;

    sget-object v0, Lh1/F;->a:Lh1/F;

    sget-object v0, Lh1/F;->a:Lh1/F;

    invoke-static {p1, v0}, LJ0/b;->A(Landroid/view/View;Landroid/view/translation/ViewTranslationCallback;)V

    return-void
.end method
