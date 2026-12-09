.class public final LH0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LB4/h;


# static fields
.field public static final I:LH0/h;

.field public static final J:LH0/h;

.field public static final K:LH0/h;

.field public static final L:LH0/h;

.field public static final M:LH0/h;

.field public static final N:LH0/h;

.field public static final O:LH0/h;

.field public static final P:LH0/h;

.field public static final Q:LH0/h;

.field public static final R:LH0/g;

.field public static final S:LH0/g;

.field public static final T:LH0/g;

.field public static final U:LH0/f;

.field public static final V:LH0/f;

.field public static final W:LH0/f;

.field public static final synthetic X:LH0/c;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 4

    new-instance v0, LH0/h;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-direct {v0, v1, v1}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->I:LH0/h;

    new-instance v0, LH0/h;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->J:LH0/h;

    new-instance v0, LH0/h;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v1}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->K:LH0/h;

    new-instance v0, LH0/h;

    invoke-direct {v0, v1, v2}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->L:LH0/h;

    new-instance v0, LH0/h;

    invoke-direct {v0, v2, v2}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->M:LH0/h;

    new-instance v0, LH0/h;

    invoke-direct {v0, v3, v2}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->N:LH0/h;

    new-instance v0, LH0/h;

    invoke-direct {v0, v1, v3}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->O:LH0/h;

    new-instance v0, LH0/h;

    invoke-direct {v0, v2, v3}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->P:LH0/h;

    new-instance v0, LH0/h;

    invoke-direct {v0, v3, v3}, LH0/h;-><init>(FF)V

    sput-object v0, LH0/c;->Q:LH0/h;

    new-instance v0, LH0/g;

    invoke-direct {v0, v1}, LH0/g;-><init>(F)V

    sput-object v0, LH0/c;->R:LH0/g;

    new-instance v0, LH0/g;

    invoke-direct {v0, v2}, LH0/g;-><init>(F)V

    sput-object v0, LH0/c;->S:LH0/g;

    new-instance v0, LH0/g;

    invoke-direct {v0, v3}, LH0/g;-><init>(F)V

    sput-object v0, LH0/c;->T:LH0/g;

    new-instance v0, LH0/f;

    invoke-direct {v0, v1}, LH0/f;-><init>(F)V

    sput-object v0, LH0/c;->U:LH0/f;

    new-instance v0, LH0/f;

    invoke-direct {v0, v2}, LH0/f;-><init>(F)V

    sput-object v0, LH0/c;->V:LH0/f;

    new-instance v0, LH0/f;

    invoke-direct {v0, v3}, LH0/f;-><init>(F)V

    sput-object v0, LH0/c;->W:LH0/f;

    new-instance v0, LH0/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LH0/c;->X:LH0/c;

    return-void
.end method
