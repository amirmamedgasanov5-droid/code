.class public final LO0/H;
.super LO0/q;
.source "SourceFile"


# instance fields
.field public final e:LO0/j;


# direct methods
.method public constructor <init>(LO0/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LO0/H;->e:LO0/j;

    return-void
.end method


# virtual methods
.method public final w()LN0/c;
    .locals 1

    iget-object v0, p0, LO0/H;->e:LO0/j;

    invoke-virtual {v0}, LO0/j;->c()LN0/c;

    move-result-object v0

    return-object v0
.end method
