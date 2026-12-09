.class public final Lv0/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/W0;


# instance fields
.field public final a:Lx4/k;


# direct methods
.method public constructor <init>(LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, LP3/f5;->b(LK4/a;)Lx4/k;

    move-result-object p1

    iput-object p1, p0, Lv0/T;->a:Lx4/k;

    return-void
.end method


# virtual methods
.method public final a(Lv0/l0;)Ljava/lang/Object;
    .locals 0

    iget-object p1, p0, Lv0/T;->a:Lx4/k;

    invoke-virtual {p1}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
