.class public final LH1/u;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LH1/u;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LH1/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LH1/u;->a:LH1/u;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    return-void
.end method
