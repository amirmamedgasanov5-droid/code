.class public final Lv1/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv1/L;
.implements Lv0/T0;


# instance fields
.field public final I:Lv1/g;


# direct methods
.method public constructor <init>(Lv1/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/J;->I:Lv1/g;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-object v0, p0, Lv1/J;->I:Lv1/g;

    iget-boolean v0, v0, Lv1/g;->O:Z

    return v0
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lv1/J;->I:Lv1/g;

    invoke-virtual {v0}, Lv1/g;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
