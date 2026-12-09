.class public final Lu/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Landroid/util/Size;

.field public static final c:LA/d;


# instance fields
.field public final a:Lt/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/Size;

    const/16 v1, 0x140

    const/16 v2, 0xf0

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    sput-object v0, Lu/c;->b:Landroid/util/Size;

    new-instance v0, LA/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LA/d;-><init>(Z)V

    sput-object v0, Lu/c;->c:LA/d;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lt/k;->a:Lq/p;

    const-class v1, Lt/B;

    invoke-virtual {v0, v1}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v0

    check-cast v0, Lt/B;

    iput-object v0, p0, Lu/c;->a:Lt/B;

    return-void
.end method
