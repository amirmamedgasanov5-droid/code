.class public final synthetic Lo0/t;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final I:Lo0/t;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v6, Lo0/t;

    const-string v4, "<init>(Landroid/view/View;)V"

    const/4 v5, 0x0

    const/4 v1, 0x1

    const-class v2, Lo0/p;

    const-string v3, "<init>"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v6, Lo0/t;->I:Lo0/t;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroid/view/View;

    new-instance v0, Lo0/p;

    invoke-direct {v0, p1}, Lo0/p;-><init>(Landroid/view/View;)V

    return-object v0
.end method
