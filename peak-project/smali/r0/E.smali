.class public final Lr0/E;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lr0/E;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lr0/E;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr0/E;->a:Lr0/E;

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/RippleDrawable;I)V
    .locals 0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/RippleDrawable;->setRadius(I)V

    return-void
.end method
