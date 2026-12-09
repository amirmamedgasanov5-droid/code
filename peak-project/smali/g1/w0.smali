.class public final Lg1/w0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg1/t0;


# instance fields
.field public I:Le1/M;

.field public final J:Lg1/Q;


# direct methods
.method public constructor <init>(Le1/M;Lg1/Q;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/w0;->I:Le1/M;

    iput-object p2, p0, Lg1/w0;->J:Lg1/Q;

    return-void
.end method


# virtual methods
.method public final r0()Z
    .locals 1

    iget-object v0, p0, Lg1/w0;->J:Lg1/Q;

    invoke-virtual {v0}, Lg1/Q;->Y0()Le1/v;

    move-result-object v0

    invoke-interface {v0}, Le1/v;->T()Z

    move-result v0

    return v0
.end method
