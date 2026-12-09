.class public final LY/M;
.super LY/H;
.source "SourceFile"


# static fields
.field public static final M:LY/M;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LY/M;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput v1, v0, LY/H;->I:I

    iput v1, v0, LY/H;->J:I

    iput-object v2, v0, LY/H;->K:Ljava/lang/Object;

    iput-object v2, v0, LY/H;->L:Ljava/lang/Object;

    sput-object v0, LY/M;->M:LY/M;

    return-void
.end method
