.class public abstract LO2/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv1/q;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    sget-object v0, Lv1/y;->M:Lv1/y;

    const v1, 0x7f080003

    invoke-static {v1, v0}, LP3/N4;->a(ILv1/y;)Lv1/F;

    move-result-object v0

    sget-object v1, Lv1/y;->N:Lv1/y;

    const v2, 0x7f080002

    invoke-static {v2, v1}, LP3/N4;->a(ILv1/y;)Lv1/F;

    move-result-object v1

    sget-object v2, Lv1/y;->O:Lv1/y;

    const/high16 v3, 0x7f080000

    invoke-static {v3, v2}, LP3/N4;->a(ILv1/y;)Lv1/F;

    move-result-object v2

    sget-object v3, Lv1/y;->P:Lv1/y;

    const v4, 0x7f080001

    invoke-static {v4, v3}, LP3/N4;->a(ILv1/y;)Lv1/F;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Lv1/F;

    move-result-object v0

    new-instance v1, Lv1/q;

    invoke-static {v0}, Ly4/k;->a([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Lv1/q;-><init>(Ljava/util/List;)V

    sput-object v1, LO2/c;->a:Lv1/q;

    return-void
.end method

.method public static final a(JLv1/y;)Lr1/N;
    .locals 17

    const/4 v0, 0x0

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v8

    new-instance v0, Lr1/N;

    const/4 v15, 0x0

    const v16, 0xffff59

    const-wide/16 v2, 0x0

    sget-object v7, LO2/c;->a:Lv1/q;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    move-object v1, v0

    move-wide/from16 v4, p0

    move-object/from16 v6, p2

    invoke-direct/range {v1 .. v16}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    return-object v0
.end method

.method public static final b(JLv1/y;J)Lr1/N;
    .locals 17

    new-instance v14, LC1/i;

    sget v0, LC1/f;->b:F

    const/4 v1, 0x0

    invoke-direct {v14, v1, v0}, LC1/i;-><init>(IF)V

    new-instance v13, Lr1/w;

    invoke-direct {v13}, Lr1/w;-><init>()V

    new-instance v16, Lr1/N;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v1, 0x0

    sget-object v6, LO2/c;->a:Lv1/q;

    const v15, 0xe5ff59

    move-object/from16 v0, v16

    move-wide/from16 v3, p0

    move-object/from16 v5, p2

    move-wide/from16 v7, p3

    move-wide/from16 v11, p0

    invoke-direct/range {v0 .. v15}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    return-object v16
.end method

.method public static synthetic c(JLv1/y;)Lr1/N;
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v0

    invoke-static {p0, p1, p2, v0, v1}, LO2/c;->b(JLv1/y;J)Lr1/N;

    move-result-object p0

    return-object p0
.end method
