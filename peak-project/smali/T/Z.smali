.class public final synthetic LT/Z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LT0/a;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:LH0/q;

.field public final synthetic L:LH0/d;

.field public final synthetic M:Le1/S;

.field public final synthetic N:F

.field public final synthetic O:LO0/n;

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(LT0/a;Ljava/lang/String;LH0/q;LH0/d;Le1/S;FLO0/n;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT/Z;->I:LT0/a;

    iput-object p2, p0, LT/Z;->J:Ljava/lang/String;

    iput-object p3, p0, LT/Z;->K:LH0/q;

    iput-object p4, p0, LT/Z;->L:LH0/d;

    iput-object p5, p0, LT/Z;->M:Le1/S;

    iput p6, p0, LT/Z;->N:F

    iput-object p7, p0, LT/Z;->O:LO0/n;

    iput p8, p0, LT/Z;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LT/Z;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget v5, p0, LT/Z;->N:F

    iget-object v6, p0, LT/Z;->O:LO0/n;

    iget-object v0, p0, LT/Z;->I:LT0/a;

    iget-object v1, p0, LT/Z;->J:Ljava/lang/String;

    iget-object v2, p0, LT/Z;->K:LH0/q;

    iget-object v3, p0, LT/Z;->L:LH0/d;

    iget-object v4, p0, LT/Z;->M:Le1/S;

    invoke-static/range {v0 .. v8}, LO3/L3;->a(LT0/a;Ljava/lang/String;LH0/q;LH0/d;Le1/S;FLO0/n;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
