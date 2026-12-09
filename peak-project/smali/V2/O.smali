.class public abstract LV2/O;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:Ljava/util/List;

.field public static final c:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/O;->a:J

    new-instance v2, LV2/U0;

    const-string v0, "+ add set copies the previous set, so repeating is one tap."

    const-string v1, "hold the two timers at the top until they fill to finish the workout."

    const-string v3, "tap + on the bar and pick an exercise. the workout timer starts with the first one."

    const-string v4, "put a finger on the weight or the reps and drag up or down. the number rolls with your finger."

    const-string v5, "tap a number to type it on the keypad instead."

    filled-new-array {v3, v4, v5, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "diary"

    invoke-direct {v2, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    new-instance v3, LV2/U0;

    const-string v0, "swipe it to the right again to make it a working set."

    const-string v1, "delete the last set of an exercise and the exercise goes with it."

    const-string v4, "swipe a set to the left and tap delete. undo shows up right after."

    const-string v5, "swipe a set to the right to make it a warm up. it gets a white W and does not count anywhere: not in records, awards, charts or goals."

    filled-new-array {v4, v5, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "sets"

    invoke-direct {v3, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    new-instance v4, LV2/U0;

    const-string v0, "relative pr: you got lighter, so the same bar is a better lift for your size."

    const-string v1, "only the last set shows a badge. add a new set and older badges fade out."

    const-string v5, "new pr: a heavier weight than ever before, or a better estimated max (weight x reps, epley formula)."

    const-string v6, "bodyweight 1x, 1.5x, 2x: the first time you lift that multiple of your own weight. set your weight in profile."

    filled-new-array {v5, v6, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "records"

    invoke-direct {v4, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    new-instance v5, LV2/U0;

    const-string v0, "workouts: tap one to see every set you did. use the x next to a set to remove only that set, or delete the whole workout."

    const-string v1, "swipe left or right anywhere on the screen to move between home, progress and profile."

    const-string v6, "exercises: one line per exercise, tap it for the chart. pts is the estimated max divided by two."

    const-string v7, "muscles: sets and volume per muscle, from all your finished workouts."

    filled-new-array {v6, v7, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "progress"

    invoke-direct {v5, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    new-instance v6, LV2/U0;

    const-string v0, "tap a goal to change it or remove it."

    const-string v1, "personal records on home come from finished workouts only."

    const-string v7, "on home tap add goal and pick an exercise, a start and a target weight."

    const-string v8, "the bar follows your best set for that exercise, no manual updates."

    filled-new-array {v7, v8, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "goals"

    invoke-direct {v6, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    new-instance v7, LV2/U0;

    const-string v0, "how ranks work shows all eleven ranks with the xp they start at."

    const-string v1, "only finished workouts count. discarding a workout gives nothing."

    const-string v8, "tap your avatar in profile. you see your rank, xp and the three closest awards."

    const-string v9, "every award gives xp when you reach its target. see all lists them with progress."

    filled-new-array {v8, v9, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "awards and ranks"

    invoke-direct {v7, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    new-instance v8, LV2/U0;

    const-string v0, "check the number. if it is off, tap manual and type it."

    const-string v1, "the photo is never saved. it is read on the phone and thrown away."

    const-string v9, "profile, weight. point the camera at your scale and tap the digits on the screen."

    const-string v10, "keep the scale display lit: it turns off after a few seconds, so the app reads several frames."

    filled-new-array {v9, v10, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "weigh in"

    invoke-direct {v8, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    new-instance v9, LV2/U0;

    const-string v0, "the chip near the exercise name shows the target until you beat it."

    const-string v1, "do not like him? profile, settings, rival: off."

    const-string v10, "a pixel guy stands at the bottom of the diary and does your exercise next to you."

    const-string v11, "once a week he challenges you: beat his weight x reps on an exercise you have history with."

    filled-new-array {v10, v11, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "rival"

    invoke-direct {v9, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    new-instance v10, LV2/U0;

    const-string v0, "everything is stored in kg, so you can switch any time without losing precision."

    const-string v1, "set weights, records, goals, charts and the rival use the unit you picked."

    const-string v11, "profile, units. pick kg or lb. the check mark shows what is on."

    filled-new-array {v11, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "units"

    invoke-direct {v10, v1, v0}, LV2/U0;-><init>(Ljava/lang/String;Ljava/util/List;)V

    filled-new-array/range {v2 .. v10}, [LV2/U0;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LV2/O;->b:Ljava/util/List;

    new-instance v1, LV2/G;

    const-string v0, "who we are"

    const-string v2, "peak is a workout log for Android. this policy explains what the app does with your data. the short version: your training belongs to your account, not to the phone."

    invoke-direct {v1, v0, v2}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, LV2/G;

    const-string v0, "what is stored"

    const-string v3, "your workouts, sets, goals, records and body weight are saved to your account on a Supabase server (region: West EU, Paris), protected so that only you can read them. the phone keeps a temporary copy so the app works without internet. when you sign out, the phone copy is erased after everything is saved to your account. app settings such as units stay on the device."

    invoke-direct {v2, v0, v3}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, LV2/G;

    const-string v0, "sign in"

    const-string v4, "you sign in with Google. the app receives your name and email address and uses them to create your account and show your profile. they are not shared and not used for ads. only an identifier and your email are kept on the server together with your training data."

    invoke-direct {v3, v0, v4}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, LV2/G;

    const-string v0, "camera"

    const-string v5, "the camera is used only on the weigh in screen to read the digits of your scale. the picture is processed on your phone by an on-device text recognizer. it is not saved, not uploaded and not shared. you can deny the permission and type your weight instead."

    invoke-direct {v4, v0, v5}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, LV2/G;

    const-string v0, "what we do not do"

    const-string v6, "no advertising, no tracking, no analytics, no selling or sharing of your data with third parties. data goes only to your own account on our server, in the background, while you are signed in."

    invoke-direct {v5, v0, v6}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, LV2/G;

    const-string v0, "your control"

    const-string v7, "sign out erases your training data from the phone once it is saved to the account. to delete the account and all its data from the server, open profile, more, privacy policy and tap delete account at the bottom of this page: everything is erased right away. uninstalling the app removes the phone copy only."

    invoke-direct {v6, v0, v7}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v7, LV2/G;

    const-string v0, "support"

    const-string v8, "if you write to support, your message, name, email, app version and phone model are saved on our server so we can answer you. they are deleted together with the account."

    invoke-direct {v7, v0, v8}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v8, LV2/G;

    const-string v0, "children"

    const-string v9, "the app is not directed at children under 13 and does not knowingly collect their data."

    invoke-direct {v8, v0, v9}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, LV2/G;

    const-string v0, "changes"

    const-string v10, "if this policy changes, the new version is shown here and the date below is updated. last updated: October 2026."

    invoke-direct {v9, v0, v10}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v10, LV2/G;

    const-string v0, "contact"

    const-string v11, "questions about privacy: amirmamedgasanov5@gmail.com, or write to support in the app."

    invoke-direct {v10, v0, v11}, LV2/G;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array/range {v1 .. v10}, [LV2/G;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LV2/O;->c:Ljava/util/List;

    return-void
.end method

.method public static final a(LK4/a;Lv0/r;I)V
    .locals 4

    const-string v0, "onClose"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x75f73432

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p2, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p2

    goto :goto_1

    :cond_1
    move v0, p2

    :goto_1
    and-int/lit8 v2, v0, 0x3

    if-eq v2, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_3

    new-instance v1, Lv0/d0;

    const/4 v2, -0x1

    invoke-direct {v1, v2}, Lv0/d0;-><init>(I)V

    invoke-virtual {p1, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v1, Lv0/d0;

    new-instance v2, LE0/a;

    const/4 v3, 0x5

    invoke-direct {v2, v3, v1}, LE0/a;-><init>(ILjava/lang/Object;)V

    const v1, 0x499304fb

    invoke-static {v1, v2, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    shl-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int/lit16 v0, v0, 0x186

    const-string v2, "how to"

    invoke-static {v2, p0, v1, p1, v0}, LV2/O;->b(Ljava/lang/String;LK4/a;LD0/g;Lv0/r;I)V

    goto :goto_3

    :cond_4
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_5

    new-instance v0, LR2/u;

    const/4 v1, 0x3

    invoke-direct {v0, p0, p2, v1}, LR2/u;-><init>(LK4/a;II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_5
    return-void
.end method

.method public static final b(Ljava/lang/String;LK4/a;LD0/g;Lv0/r;I)V
    .locals 17

    move-object/from16 v6, p1

    move-object/from16 v7, p3

    move/from16 v8, p4

    const-string v0, "onClose"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x61dd315

    invoke-virtual {v7, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v8, 0x6

    move-object/from16 v9, p0

    if-nez v0, :cond_1

    invoke-virtual {v7, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v8

    goto :goto_1

    :cond_1
    move v0, v8

    :goto_1
    and-int/lit8 v1, v8, 0x30

    const/16 v2, 0x20

    if-nez v1, :cond_3

    invoke-virtual {v7, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v8, 0x180

    move-object/from16 v10, p2

    if-nez v1, :cond_5

    invoke-virtual {v7, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v4, 0x92

    const/4 v11, 0x0

    if-eq v1, v4, :cond_6

    const/4 v1, 0x1

    goto :goto_4

    :cond_6
    move v1, v11

    :goto_4
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {v7, v4, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v1, v4, :cond_7

    invoke-static/range {p3 .. p3}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v1

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v1, LU4/w;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_8

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5}, LR/d;->a(F)LR/c;

    move-result-object v5

    invoke-virtual {v7, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v5, LR/c;

    sget-object v12, Lx4/n;->a:Lx4/n;

    invoke-virtual {v7, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v13, :cond_9

    if-ne v14, v4, :cond_a

    :cond_9
    new-instance v14, LV2/M;

    const/4 v13, 0x0

    invoke-direct {v14, v5, v13}, LV2/M;-><init>(LR/c;LB4/d;)V

    invoke-virtual {v7, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v14, LK4/e;

    invoke-static {v14, v12, v7}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v13, LH0/n;->a:LH0/n;

    sget-wide v14, LO2/a;->a:J

    sget-object v3, LO0/q;->a:LO0/L;

    invoke-static {v13, v14, v15, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    invoke-virtual {v7, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v13, :cond_b

    if-ne v14, v4, :cond_c

    :cond_b
    new-instance v14, LL2/s;

    const/16 v13, 0x8

    invoke-direct {v14, v5, v13}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v7, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v14, LK4/c;

    invoke-static {v3, v14}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    invoke-virtual {v7, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    invoke-virtual {v7, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v13, v14

    and-int/lit8 v0, v0, 0x70

    if-ne v0, v2, :cond_d

    const/16 v16, 0x1

    goto :goto_5

    :cond_d
    move/from16 v16, v11

    :goto_5
    or-int v0, v13, v16

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_e

    if-ne v2, v4, :cond_f

    :cond_e
    new-instance v2, LV2/e;

    const/4 v0, 0x2

    invoke-direct {v2, v1, v5, v6, v0}, LV2/e;-><init>(LU4/w;LR/c;LK4/a;I)V

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v2, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v3, v12, v2}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v12

    new-instance v13, LR2/h;

    move-object v0, v13

    move-object v2, v5

    move-object/from16 v3, p1

    move-object/from16 v4, p0

    move-object/from16 v5, p2

    invoke-direct/range {v0 .. v5}, LR2/h;-><init>(LU4/w;LR/c;LK4/a;Ljava/lang/String;LD0/g;)V

    const v0, 0x23a1cae9

    invoke-static {v0, v13, v7}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v1, 0x30

    invoke-static {v12, v0, v7, v1, v11}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_6

    :cond_10
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_6
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_11

    new-instance v11, LD0/d;

    const/4 v5, 0x5

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;LD0/g;II)V

    iput-object v11, v7, Lv0/p0;->d:LK4/e;

    :cond_11
    return-void
.end method

.method public static final c(LK4/a;LK4/a;Lv0/r;I)V
    .locals 3

    const-string v0, "onClose"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x6ebbae1b

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, LE0/a;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p1}, LE0/a;-><init>(ILjava/lang/Object;)V

    const v2, 0x6bff9964    # 6.180009E26f

    invoke-static {v2, v1, p2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    shl-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int/lit16 v0, v0, 0x186

    const-string v2, "privacy policy"

    invoke-static {v2, p0, v1, p2, v0}, LV2/O;->b(Ljava/lang/String;LK4/a;LD0/g;Lv0/r;I)V

    goto :goto_4

    :cond_5
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_6

    new-instance v0, LV2/I;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p3, v1}, LV2/I;-><init>(LK4/a;LK4/a;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method
