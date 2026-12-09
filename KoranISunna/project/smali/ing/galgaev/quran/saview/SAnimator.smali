.class public Ling/galgaev/quran/saview/SAnimator;
.super Ljava/lang/Object;
.source "SAnimator.java"


# instance fields
.field animatorSet:Landroid/animation/AnimatorSet;

.field public caligAr:[Ljava/lang/String;

.field caligArAll:[Ljava/lang/String;

.field ctx:Landroid/content/Context;

.field isPowerSaveMode:Z

.field mTextSwitch:Landroid/widget/TextSwitcher;

.field shakeanimation:Landroid/view/animation/Animation;

.field vErh:Landroid/animation/ObjectAnimator;

.field vLevo:Landroid/animation/ObjectAnimator;

.field vNiz:Landroid/animation/ObjectAnimator;

.field vPravo:Landroid/animation/ObjectAnimator;

.field vStart:Landroid/animation/ObjectAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/TextSwitcher;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 34
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/16 v2, 0x45

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "!"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v6, "%"

    const/4 v7, 0x1

    aput-object v6, v3, v7

    const-string v8, "&"

    const/4 v9, 0x2

    aput-object v8, v3, v9

    const-string v10, "+"

    const/4 v11, 0x3

    aput-object v10, v3, v11

    const-string v12, ","

    const/4 v13, 0x4

    aput-object v12, v3, v13

    const-string v14, "-"

    const/4 v15, 0x5

    aput-object v14, v3, v15

    const/16 v16, 0x6

    const-string v17, "."

    aput-object v17, v3, v16

    const/16 v16, 0x7

    const-string v17, "/"

    aput-object v17, v3, v16

    const/16 v16, 0x8

    const-string v17, "0"

    aput-object v17, v3, v16

    const/16 v16, 0x9

    const-string v17, "1"

    aput-object v17, v3, v16

    const/16 v16, 0xa

    const-string v17, "3"

    aput-object v17, v3, v16

    const/16 v16, 0xb

    const-string v17, "4"

    aput-object v17, v3, v16

    const/16 v16, 0xc

    const-string v17, "5"

    aput-object v17, v3, v16

    const/16 v16, 0xd

    const-string v17, "6"

    aput-object v17, v3, v16

    const/16 v16, 0xe

    const-string v17, "7"

    aput-object v17, v3, v16

    const/16 v16, 0xf

    const-string v17, "8"

    aput-object v17, v3, v16

    const/16 v16, 0x10

    const-string v17, "9"

    aput-object v17, v3, v16

    const/16 v16, 0x11

    const-string v17, ":"

    aput-object v17, v3, v16

    const/16 v16, 0x12

    const-string v17, "<"

    aput-object v17, v3, v16

    const/16 v16, 0x13

    const-string v17, "="

    aput-object v17, v3, v16

    const/16 v16, 0x14

    const-string v17, ">"

    aput-object v17, v3, v16

    const/16 v2, 0x15

    const-string v17, "?"

    aput-object v17, v3, v2

    const/16 v17, 0x16

    const-string v18, "{"

    aput-object v18, v3, v17

    const/16 v17, 0x17

    const-string v18, "}"

    aput-object v18, v3, v17

    const/16 v17, 0x18

    const-string v18, "A"

    aput-object v18, v3, v17

    const/16 v17, 0x19

    const-string v18, "E"

    aput-object v18, v3, v17

    const/16 v17, 0x1a

    const-string v18, "U"

    aput-object v18, v3, v17

    const-string v17, "Y"

    const/16 v18, 0x1b

    aput-object v17, v3, v18

    const/16 v18, 0x1c

    const-string v19, "B"

    aput-object v19, v3, v18

    const/16 v18, 0x1d

    const-string v19, "C"

    aput-object v19, v3, v18

    const/16 v18, 0x1e

    const-string v19, "F"

    aput-object v19, v3, v18

    const/16 v18, 0x1f

    const-string v19, "G"

    aput-object v19, v3, v18

    const/16 v18, 0x20

    const-string v19, "H"

    aput-object v19, v3, v18

    const/16 v18, 0x21

    const-string v19, "J"

    aput-object v19, v3, v18

    const/16 v18, 0x22

    const-string v19, "K"

    aput-object v19, v3, v18

    const/16 v18, 0x23

    const-string v19, "L"

    aput-object v19, v3, v18

    const/16 v18, 0x24

    const-string v19, "M"

    aput-object v19, v3, v18

    const/16 v18, 0x25

    const-string v19, "N"

    aput-object v19, v3, v18

    const/16 v18, 0x26

    const-string v19, "P"

    aput-object v19, v3, v18

    const/16 v18, 0x27

    const-string v19, "Q"

    aput-object v19, v3, v18

    const/16 v18, 0x28

    const-string v19, "R"

    aput-object v19, v3, v18

    const/16 v18, 0x29

    const-string v19, "S"

    aput-object v19, v3, v18

    const/16 v18, 0x2a

    const-string v19, "T"

    aput-object v19, v3, v18

    const/16 v18, 0x2b

    const-string v19, "V"

    aput-object v19, v3, v18

    const/16 v18, 0x2c

    const-string v19, "W"

    aput-object v19, v3, v18

    const/16 v18, 0x2d

    const-string v19, "X"

    aput-object v19, v3, v18

    const/16 v18, 0x2e

    aput-object v17, v3, v18

    const/16 v18, 0x2f

    const-string v19, "Z"

    aput-object v19, v3, v18

    const/16 v18, 0x30

    const-string v19, "a"

    aput-object v19, v3, v18

    const/16 v18, 0x31

    const-string v19, "e"

    aput-object v19, v3, v18

    const/16 v18, 0x32

    const-string v19, "i"

    aput-object v19, v3, v18

    const/16 v18, 0x33

    const-string v19, "o"

    aput-object v19, v3, v18

    const/16 v18, 0x34

    const-string v19, "b"

    aput-object v19, v3, v18

    const/16 v18, 0x35

    const-string v19, "c"

    aput-object v19, v3, v18

    const/16 v18, 0x36

    const-string v19, "d"

    aput-object v19, v3, v18

    const/16 v18, 0x37

    const-string v19, "g"

    aput-object v19, v3, v18

    const/16 v18, 0x38

    const-string v19, "h"

    aput-object v19, v3, v18

    const/16 v18, 0x39

    const-string v19, "j"

    aput-object v19, v3, v18

    const/16 v18, 0x3a

    const-string v19, "k"

    aput-object v19, v3, v18

    const/16 v18, 0x3b

    const-string v19, "m"

    aput-object v19, v3, v18

    const/16 v18, 0x3c

    const-string v19, "n"

    aput-object v19, v3, v18

    const/16 v18, 0x3d

    const-string v19, "p"

    aput-object v19, v3, v18

    const/16 v18, 0x3e

    const-string v19, "q"

    aput-object v19, v3, v18

    const/16 v18, 0x3f

    const-string v19, "r"

    aput-object v19, v3, v18

    const/16 v18, 0x40

    const-string v19, "s"

    aput-object v19, v3, v18

    const/16 v18, 0x41

    const-string v19, "t"

    aput-object v19, v3, v18

    const/16 v18, 0x42

    const-string v19, "w"

    aput-object v19, v3, v18

    const/16 v18, 0x43

    const-string v19, "x"

    aput-object v19, v3, v18

    const/16 v18, 0x44

    const-string v19, "z"

    aput-object v19, v3, v18

    .line 242
    iput-object v3, v0, Ling/galgaev/quran/saview/SAnimator;->caligAr:[Ljava/lang/String;

    const/16 v3, 0x58

    new-array v3, v3, [Ljava/lang/String;

    aput-object v4, v3, v5

    const-string v4, "\""

    aput-object v4, v3, v7

    const-string v4, "#"

    aput-object v4, v3, v9

    const-string v4, "$"

    aput-object v4, v3, v11

    aput-object v6, v3, v13

    aput-object v8, v3, v15

    const/4 v4, 0x6

    const-string v5, "\'"

    aput-object v5, v3, v4

    const/4 v4, 0x7

    const-string v5, "("

    aput-object v5, v3, v4

    const/16 v4, 0x8

    const-string v5, ")"

    aput-object v5, v3, v4

    const/16 v4, 0x9

    const-string v5, "*"

    aput-object v5, v3, v4

    const/16 v4, 0xa

    aput-object v10, v3, v4

    const/16 v4, 0xb

    aput-object v12, v3, v4

    const/16 v4, 0xc

    aput-object v14, v3, v4

    const/16 v4, 0xd

    const-string v5, "."

    aput-object v5, v3, v4

    const/16 v4, 0xe

    const-string v5, "/"

    aput-object v5, v3, v4

    const/16 v4, 0xf

    const-string v5, "0"

    aput-object v5, v3, v4

    const/16 v4, 0x10

    const-string v5, "1"

    aput-object v5, v3, v4

    const/16 v4, 0x11

    const-string v5, "2"

    aput-object v5, v3, v4

    const/16 v4, 0x12

    const-string v5, "3"

    aput-object v5, v3, v4

    const/16 v4, 0x13

    const-string v5, "4"

    aput-object v5, v3, v4

    const/16 v4, 0x14

    const-string v5, "5"

    aput-object v5, v3, v4

    const-string v4, "6"

    aput-object v4, v3, v2

    const/16 v4, 0x16

    const-string v5, "7"

    aput-object v5, v3, v4

    const/16 v4, 0x17

    const-string v5, "8"

    aput-object v5, v3, v4

    const/16 v4, 0x18

    const-string v5, "9"

    aput-object v5, v3, v4

    const/16 v4, 0x19

    const-string v5, ":"

    aput-object v5, v3, v4

    const/16 v4, 0x1a

    const-string v5, ";"

    aput-object v5, v3, v4

    const/16 v4, 0x1b

    const-string v5, "<"

    aput-object v5, v3, v4

    const/16 v4, 0x1c

    const-string v5, "="

    aput-object v5, v3, v4

    const/16 v4, 0x1d

    const-string v5, ">"

    aput-object v5, v3, v4

    const/16 v4, 0x1e

    const-string v5, "?"

    aput-object v5, v3, v4

    const/16 v4, 0x1f

    const-string v5, "@"

    aput-object v5, v3, v4

    const/16 v4, 0x20

    const-string v5, "{"

    aput-object v5, v3, v4

    const/16 v4, 0x21

    const-string v5, "}"

    aput-object v5, v3, v4

    const/16 v4, 0x22

    const-string v5, "A"

    aput-object v5, v3, v4

    const/16 v4, 0x23

    const-string v5, "E"

    aput-object v5, v3, v4

    const/16 v4, 0x24

    const-string v5, "I"

    aput-object v5, v3, v4

    const/16 v4, 0x25

    const-string v5, "O"

    aput-object v5, v3, v4

    const/16 v4, 0x26

    const-string v5, "U"

    aput-object v5, v3, v4

    const/16 v4, 0x27

    aput-object v17, v3, v4

    const/16 v4, 0x28

    const-string v5, "B"

    aput-object v5, v3, v4

    const/16 v4, 0x29

    const-string v5, "C"

    aput-object v5, v3, v4

    const/16 v4, 0x2a

    const-string v5, "D"

    aput-object v5, v3, v4

    const/16 v4, 0x2b

    const-string v5, "F"

    aput-object v5, v3, v4

    const/16 v4, 0x2c

    const-string v5, "G"

    aput-object v5, v3, v4

    const/16 v4, 0x2d

    const-string v5, "H"

    aput-object v5, v3, v4

    const/16 v4, 0x2e

    const-string v5, "J"

    aput-object v5, v3, v4

    const/16 v4, 0x2f

    const-string v5, "K"

    aput-object v5, v3, v4

    const/16 v4, 0x30

    const-string v5, "L"

    aput-object v5, v3, v4

    const/16 v4, 0x31

    const-string v5, "M"

    aput-object v5, v3, v4

    const/16 v4, 0x32

    const-string v5, "N"

    aput-object v5, v3, v4

    const/16 v4, 0x33

    const-string v5, "P"

    aput-object v5, v3, v4

    const/16 v4, 0x34

    const-string v5, "Q"

    aput-object v5, v3, v4

    const/16 v4, 0x35

    const-string v5, "R"

    aput-object v5, v3, v4

    const/16 v4, 0x36

    const-string v5, "S"

    aput-object v5, v3, v4

    const/16 v4, 0x37

    const-string v5, "T"

    aput-object v5, v3, v4

    const/16 v4, 0x38

    const-string v5, "V"

    aput-object v5, v3, v4

    const/16 v4, 0x39

    const-string v5, "W"

    aput-object v5, v3, v4

    const/16 v4, 0x3a

    const-string v5, "X"

    aput-object v5, v3, v4

    const/16 v4, 0x3b

    aput-object v17, v3, v4

    const/16 v4, 0x3c

    const-string v5, "Z"

    aput-object v5, v3, v4

    const/16 v4, 0x3d

    const-string v5, "a"

    aput-object v5, v3, v4

    const/16 v4, 0x3e

    const-string v5, "e"

    aput-object v5, v3, v4

    const/16 v4, 0x3f

    const-string v5, "i"

    aput-object v5, v3, v4

    const/16 v4, 0x40

    const-string v5, "o"

    aput-object v5, v3, v4

    const/16 v4, 0x41

    const-string v5, "u"

    aput-object v5, v3, v4

    const/16 v4, 0x42

    const-string v5, "y"

    aput-object v5, v3, v4

    const/16 v4, 0x43

    const-string v5, "b"

    aput-object v5, v3, v4

    const/16 v4, 0x44

    const-string v5, "c"

    aput-object v5, v3, v4

    const-string v4, "d"

    const/16 v5, 0x45

    aput-object v4, v3, v5

    const/16 v4, 0x46

    const-string v5, "f"

    aput-object v5, v3, v4

    const/16 v4, 0x47

    const-string v5, "g"

    aput-object v5, v3, v4

    const/16 v4, 0x48

    const-string v5, "h"

    aput-object v5, v3, v4

    const/16 v4, 0x49

    const-string v5, "j"

    aput-object v5, v3, v4

    const/16 v4, 0x4a

    const-string v5, "k"

    aput-object v5, v3, v4

    const/16 v4, 0x4b

    const-string v5, "l"

    aput-object v5, v3, v4

    const/16 v4, 0x4c

    const-string v5, "m"

    aput-object v5, v3, v4

    const/16 v4, 0x4d

    const-string v5, "n"

    aput-object v5, v3, v4

    const/16 v4, 0x4e

    const-string v5, "p"

    aput-object v5, v3, v4

    const/16 v4, 0x4f

    const-string v5, "q"

    aput-object v5, v3, v4

    const/16 v4, 0x50

    const-string v5, "r"

    aput-object v5, v3, v4

    const/16 v4, 0x51

    const-string v5, "s"

    aput-object v5, v3, v4

    const/16 v4, 0x52

    const-string v5, "t"

    aput-object v5, v3, v4

    const/16 v4, 0x53

    const-string v5, "v"

    aput-object v5, v3, v4

    const/16 v4, 0x54

    const-string v5, "w"

    aput-object v5, v3, v4

    const/16 v4, 0x55

    const-string v5, "x"

    aput-object v5, v3, v4

    const/16 v4, 0x56

    const-string v5, "y"

    aput-object v5, v3, v4

    const/16 v4, 0x57

    const-string v5, "z"

    aput-object v5, v3, v4

    .line 250
    iput-object v3, v0, Ling/galgaev/quran/saview/SAnimator;->caligArAll:[Ljava/lang/String;

    .line 35
    iput-object v1, v0, Ling/galgaev/quran/saview/SAnimator;->ctx:Landroid/content/Context;

    move-object/from16 v3, p2

    .line 36
    iput-object v3, v0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    const-string v3, "power"

    .line 39
    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 40
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v2, :cond_0

    invoke-virtual {v1}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 42
    iput-boolean v7, v0, Ling/galgaev/quran/saview/SAnimator;->isPowerSaveMode:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public caligraphyDemo()V
    .locals 8

    .line 169
    iget-boolean v0, p0, Ling/galgaev/quran/saview/SAnimator;->isPowerSaveMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 172
    :cond_0
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 173
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 175
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v3, 0x2

    new-array v4, v3, [F

    fill-array-data v4, :array_0

    const-string v5, "rotationY"

    invoke-static {v2, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    .line 176
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    const-wide/16 v6, 0x1388

    invoke-virtual {v2, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 177
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 178
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->start()V

    .line 180
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v4, v3, [F

    fill-array-data v4, :array_1

    invoke-static {v2, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    .line 181
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 184
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v4, v3, [F

    fill-array-data v4, :array_2

    invoke-static {v2, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    .line 185
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    const-wide/16 v4, 0xfa0

    invoke-virtual {v2, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 186
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 188
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    new-instance v4, Ling/galgaev/quran/saview/SAnimator$6;

    invoke-direct {v4, p0}, Ling/galgaev/quran/saview/SAnimator$6;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v2, v4}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 195
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    .line 196
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    new-instance v4, Ling/galgaev/quran/saview/SAnimator$7;

    invoke-direct {v4, p0}, Ling/galgaev/quran/saview/SAnimator$7;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v2, v4}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 203
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    new-instance v4, Ling/galgaev/quran/saview/SAnimator$8;

    invoke-direct {v4, p0}, Ling/galgaev/quran/saview/SAnimator$8;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v2, v4}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 217
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v4, v3, [F

    fill-array-data v4, :array_3

    const-string v5, "rotationX"

    invoke-static {v2, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    .line 218
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    const-wide/16 v6, 0x6590

    invoke-virtual {v2, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 219
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 220
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 222
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v2, v3, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v5, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    .line 223
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    const-wide/16 v2, 0x59d8

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 224
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 226
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    new-instance v1, Ling/galgaev/quran/saview/SAnimator$9;

    invoke-direct {v1, p0}, Ling/galgaev/quran/saview/SAnimator$9;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 233
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    new-instance v1, Ling/galgaev/quran/saview/SAnimator$10;

    invoke-direct {v1, p0}, Ling/galgaev/quran/saview/SAnimator$10;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    :array_0
    .array-data 4
        0x0
        -0x3e380000    # -25.0f
    .end array-data

    :array_1
    .array-data 4
        -0x3e380000    # -25.0f
        0x41c80000    # 25.0f
    .end array-data

    :array_2
    .array-data 4
        0x41c80000    # 25.0f
        0x0
    .end array-data

    :array_3
    .array-data 4
        -0x3f600000    # -5.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_4
    .array-data 4
        0x41a00000    # 20.0f
        -0x3f600000    # -5.0f
    .end array-data
.end method

.method public removeAnimListeners()V
    .locals 6

    .line 57
    iget-boolean v0, p0, Ling/galgaev/quran/saview/SAnimator;->isPowerSaveMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 62
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    .line 63
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    .line 64
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    .line 65
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    .line 66
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    .line 68
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->end()V

    .line 69
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->end()V

    .line 70
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->end()V

    .line 71
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->end()V

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->end()V

    .line 74
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 75
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 76
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 77
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 78
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 80
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v1, 0x1

    new-array v2, v1, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v3, v2, v4

    const-string v5, "rotationY"

    invoke-static {v0, v5, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 81
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v1, v1, [F

    aput v3, v1, v4

    const-string v2, "rotationX"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public stopSuraAnimation()V
    .locals 8

    .line 88
    iget-boolean v0, p0, Ling/galgaev/quran/saview/SAnimator;->isPowerSaveMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 92
    :cond_0
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 93
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 95
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    const/4 v3, 0x2

    new-array v4, v3, [F

    fill-array-data v4, :array_0

    const-string v5, "rotationY"

    invoke-static {v2, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    .line 96
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    const-wide/16 v6, 0x1388

    invoke-virtual {v2, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 97
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 98
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->start()V

    .line 101
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vStart:Landroid/animation/ObjectAnimator;

    new-instance v4, Ling/galgaev/quran/saview/SAnimator$1;

    invoke-direct {v4, p0}, Ling/galgaev/quran/saview/SAnimator$1;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v2, v4}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 109
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v4, v3, [F

    fill-array-data v4, :array_1

    invoke-static {v2, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    .line 110
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    const-wide/16 v6, 0x2710

    invoke-virtual {v2, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 111
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 113
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v4, v3, [F

    fill-array-data v4, :array_2

    invoke-static {v2, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    .line 114
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    const-wide/16 v4, 0x2328

    invoke-virtual {v2, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 115
    iget-object v2, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    invoke-virtual {v2, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 117
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vPravo:Landroid/animation/ObjectAnimator;

    new-instance v2, Ling/galgaev/quran/saview/SAnimator$2;

    invoke-direct {v2, p0}, Ling/galgaev/quran/saview/SAnimator$2;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 123
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vLevo:Landroid/animation/ObjectAnimator;

    new-instance v2, Ling/galgaev/quran/saview/SAnimator$3;

    invoke-direct {v2, p0}, Ling/galgaev/quran/saview/SAnimator$3;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 131
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v2, v3, [F

    fill-array-data v2, :array_3

    const-string v4, "rotationX"

    invoke-static {v1, v4, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    .line 132
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    const-wide/16 v5, 0x6590

    invoke-virtual {v1, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 133
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    invoke-virtual {v1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 134
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    .line 136
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->mTextSwitch:Landroid/widget/TextSwitcher;

    new-array v2, v3, [F

    fill-array-data v2, :array_4

    invoke-static {v1, v4, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    .line 137
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    const-wide/16 v2, 0x59d8

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 138
    iget-object v1, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    invoke-virtual {v1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 140
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vErh:Landroid/animation/ObjectAnimator;

    new-instance v1, Ling/galgaev/quran/saview/SAnimator$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/saview/SAnimator$4;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 147
    iget-object v0, p0, Ling/galgaev/quran/saview/SAnimator;->vNiz:Landroid/animation/ObjectAnimator;

    new-instance v1, Ling/galgaev/quran/saview/SAnimator$5;

    invoke-direct {v1, p0}, Ling/galgaev/quran/saview/SAnimator$5;-><init>(Ling/galgaev/quran/saview/SAnimator;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    :array_0
    .array-data 4
        0x0
        -0x3e600000    # -20.0f
    .end array-data

    :array_1
    .array-data 4
        -0x3e600000    # -20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_2
    .array-data 4
        0x41700000    # 15.0f
        -0x3e600000    # -20.0f
    .end array-data

    :array_3
    .array-data 4
        -0x3f600000    # -5.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_4
    .array-data 4
        0x41a00000    # 20.0f
        -0x3f600000    # -5.0f
    .end array-data
.end method
