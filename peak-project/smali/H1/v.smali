.class public final LH1/v;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LH1/v;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LH1/v;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LH1/v;->a:LH1/v;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/WindowManager$LayoutParams;I)V
    .locals 0

    invoke-virtual {p1, p2}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsSides(I)V

    return-void
.end method

.method public final b(Landroid/view/WindowManager$LayoutParams;I)V
    .locals 0

    invoke-virtual {p1, p2}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    return-void
.end method
