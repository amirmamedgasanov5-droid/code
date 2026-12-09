.class public final LT/y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LT/w0;


# static fields
.field public static final a:LT/y0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LT/y0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LT/y0;->a:LT/y0;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;ZJFFZLD1/c;F)LT/v0;
    .locals 0

    new-instance p2, LT/x0;

    new-instance p3, Landroid/widget/Magnifier;

    invoke-direct {p3, p1}, Landroid/widget/Magnifier;-><init>(Landroid/view/View;)V

    invoke-direct {p2, p3}, LT/x0;-><init>(Landroid/widget/Magnifier;)V

    return-object p2
.end method

.method public final b()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
