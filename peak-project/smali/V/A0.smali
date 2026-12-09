.class public final LV/A0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/G0;


# static fields
.field public static final X:Lj4/a;


# instance fields
.field public W:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lj4/a;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lj4/a;-><init>(I)V

    sput-object v0, LV/A0;->X:Lj4/a;

    return-void
.end method


# virtual methods
.method public final Q()Ljava/lang/Object;
    .locals 1

    sget-object v0, LV/A0;->X:Lj4/a;

    return-object v0
.end method
