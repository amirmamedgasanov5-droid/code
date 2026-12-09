.class public final Lcom/mta/tehreer/internal/Raw;
.super Ljava/lang/Object;
.source "Raw.java"


# static fields
.field public static final INT16_SIZE:I = 0x2

.field public static final INT32_SIZE:I = 0x4

.field public static final INT8_SIZE:I = 0x1

.field public static final POINTER_SIZE:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    .line 29
    invoke-static {}, Lcom/mta/tehreer/internal/Raw;->sizeOfIntPtr()I

    move-result v0

    sput v0, Lcom/mta/tehreer/internal/Raw;->POINTER_SIZE:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native copyInt32Buffer(J[FIIF)V
.end method

.method public static native copyInt8Buffer(J[BII)V
.end method

.method public static native copyUInt16Buffer(J[III)V
.end method

.method public static native copyUInt8Buffer(J[III)V
.end method

.method public static native copyUIntPtrBuffer(J[III)V
.end method

.method public static native getInt16Value(J)S
.end method

.method public static native getInt32Value(J)I
.end method

.method public static native getInt8Value(J)B
.end method

.method public static native getIntPtrValue(J)J
.end method

.method private static native sizeOfIntPtr()I
.end method
