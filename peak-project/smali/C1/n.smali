.class public final LC1/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC1/o;


# static fields
.field public static final a:LC1/n;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LC1/n;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LC1/n;->a:LC1/n;

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    sget v0, LO0/u;->h:I

    sget-wide v0, LO0/u;->g:J

    return-wide v0
.end method

.method public final c()F
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    return v0
.end method

.method public final d()LO0/q;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
