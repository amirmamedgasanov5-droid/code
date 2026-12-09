.class public final LV/s;
.super LV/w;
.source "SourceFile"


# static fields
.field public static final a:LV/s;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LV/s;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LV/s;->a:LV/s;

    return-void
.end method
