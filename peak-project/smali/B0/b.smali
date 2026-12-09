.class public final LB0/b;
.super Ly4/h;
.source "SourceFile"

# interfaces
.implements Ly0/b;


# static fields
.field public static final L:LB0/b;


# instance fields
.field public final I:Ljava/lang/Object;

.field public final J:Ljava/lang/Object;

.field public final K:LA0/c;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LB0/b;

    sget-object v1, LC0/b;->a:LC0/b;

    sget-object v2, LA0/c;->K:LA0/c;

    invoke-direct {v0, v1, v1, v2}, LB0/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;LA0/c;)V

    sput-object v0, LB0/b;->L:LB0/b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;LA0/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LB0/b;->I:Ljava/lang/Object;

    iput-object p2, p0, LB0/b;->J:Ljava/lang/Object;

    iput-object p3, p0, LB0/b;->K:LA0/c;

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 1

    iget-object v0, p0, LB0/b;->K:LA0/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, v0, LA0/c;->J:I

    return v0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, LB0/b;->K:LA0/c;

    invoke-virtual {v0, p1}, LA0/c;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 3

    new-instance v0, LB0/c;

    iget-object v1, p0, LB0/b;->K:LA0/c;

    iget-object v2, p0, LB0/b;->I:Ljava/lang/Object;

    invoke-direct {v0, v2, v1}, LB0/c;-><init>(Ljava/lang/Object;Ljava/util/Map;)V

    return-object v0
.end method
