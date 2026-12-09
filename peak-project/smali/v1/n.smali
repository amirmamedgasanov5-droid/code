.class public abstract Lv1/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final I:Lv1/k;

.field public static final J:Lv1/A;

.field public static final K:Lv1/A;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lv1/k;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv1/n;->I:Lv1/k;

    new-instance v0, Lv1/A;

    const-string v1, "sans-serif"

    const-string v2, "FontFamily.SansSerif"

    invoke-direct {v0, v1, v2}, Lv1/A;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lv1/n;->J:Lv1/A;

    new-instance v0, Lv1/A;

    const-string v1, "monospace"

    const-string v2, "FontFamily.Monospace"

    invoke-direct {v0, v1, v2}, Lv1/A;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lv1/n;->K:Lv1/A;

    return-void
.end method
