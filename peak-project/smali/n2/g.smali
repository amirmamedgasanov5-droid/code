.class public final Ln2/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic I:Ln2/j;


# direct methods
.method public constructor <init>(Ln2/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/g;->I:Ln2/j;

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object p1, p0, Ln2/g;->I:Ln2/j;

    iget-object v0, p1, Ln2/j;->J0:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ln2/j;->onCancel(Landroid/content/DialogInterface;)V

    :cond_0
    return-void
.end method
