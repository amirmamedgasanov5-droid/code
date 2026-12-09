.class public final LA/h;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:LA/g;

.field public static final c:LA/g;

.field public static final d:LA/g;


# instance fields
.field public final a:Ll2/f;


# direct methods
.method static constructor <clinit>()V
    .locals 155

    new-instance v0, LA/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LA/g;-><init>(I)V

    sput-object v0, LA/h;->b:LA/g;

    new-instance v0, LA/g;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LA/g;-><init>(I)V

    sput-object v0, LA/h;->c:LA/g;

    new-instance v0, LA/g;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LA/g;-><init>(I)V

    sput-object v0, LA/h;->d:LA/g;

    const-string v153, "NewSubfileType"

    const-string v154, "SubfileType"

    const-string v2, "ImageWidth"

    const-string v3, "ImageLength"

    const-string v4, "BitsPerSample"

    const-string v5, "Compression"

    const-string v6, "PhotometricInterpretation"

    const-string v7, "Orientation"

    const-string v8, "SamplesPerPixel"

    const-string v9, "PlanarConfiguration"

    const-string v10, "YCbCrSubSampling"

    const-string v11, "YCbCrPositioning"

    const-string v12, "XResolution"

    const-string v13, "YResolution"

    const-string v14, "ResolutionUnit"

    const-string v15, "StripOffsets"

    const-string v16, "RowsPerStrip"

    const-string v17, "StripByteCounts"

    const-string v18, "JPEGInterchangeFormat"

    const-string v19, "JPEGInterchangeFormatLength"

    const-string v20, "TransferFunction"

    const-string v21, "WhitePoint"

    const-string v22, "PrimaryChromaticities"

    const-string v23, "YCbCrCoefficients"

    const-string v24, "ReferenceBlackWhite"

    const-string v25, "DateTime"

    const-string v26, "ImageDescription"

    const-string v27, "Make"

    const-string v28, "Model"

    const-string v29, "Software"

    const-string v30, "Artist"

    const-string v31, "Copyright"

    const-string v32, "ExifVersion"

    const-string v33, "FlashpixVersion"

    const-string v34, "ColorSpace"

    const-string v35, "Gamma"

    const-string v36, "PixelXDimension"

    const-string v37, "PixelYDimension"

    const-string v38, "ComponentsConfiguration"

    const-string v39, "CompressedBitsPerPixel"

    const-string v40, "MakerNote"

    const-string v41, "UserComment"

    const-string v42, "RelatedSoundFile"

    const-string v43, "DateTimeOriginal"

    const-string v44, "DateTimeDigitized"

    const-string v45, "OffsetTime"

    const-string v46, "OffsetTimeOriginal"

    const-string v47, "OffsetTimeDigitized"

    const-string v48, "SubSecTime"

    const-string v49, "SubSecTimeOriginal"

    const-string v50, "SubSecTimeDigitized"

    const-string v51, "ExposureTime"

    const-string v52, "FNumber"

    const-string v53, "ExposureProgram"

    const-string v54, "SpectralSensitivity"

    const-string v55, "PhotographicSensitivity"

    const-string v56, "OECF"

    const-string v57, "SensitivityType"

    const-string v58, "StandardOutputSensitivity"

    const-string v59, "RecommendedExposureIndex"

    const-string v60, "ISOSpeed"

    const-string v61, "ISOSpeedLatitudeyyy"

    const-string v62, "ISOSpeedLatitudezzz"

    const-string v63, "ShutterSpeedValue"

    const-string v64, "ApertureValue"

    const-string v65, "BrightnessValue"

    const-string v66, "ExposureBiasValue"

    const-string v67, "MaxApertureValue"

    const-string v68, "SubjectDistance"

    const-string v69, "MeteringMode"

    const-string v70, "LightSource"

    const-string v71, "Flash"

    const-string v72, "SubjectArea"

    const-string v73, "FocalLength"

    const-string v74, "FlashEnergy"

    const-string v75, "SpatialFrequencyResponse"

    const-string v76, "FocalPlaneXResolution"

    const-string v77, "FocalPlaneYResolution"

    const-string v78, "FocalPlaneResolutionUnit"

    const-string v79, "SubjectLocation"

    const-string v80, "ExposureIndex"

    const-string v81, "SensingMethod"

    const-string v82, "FileSource"

    const-string v83, "SceneType"

    const-string v84, "CFAPattern"

    const-string v85, "CustomRendered"

    const-string v86, "ExposureMode"

    const-string v87, "WhiteBalance"

    const-string v88, "DigitalZoomRatio"

    const-string v89, "FocalLengthIn35mmFilm"

    const-string v90, "SceneCaptureType"

    const-string v91, "GainControl"

    const-string v92, "Contrast"

    const-string v93, "Saturation"

    const-string v94, "Sharpness"

    const-string v95, "DeviceSettingDescription"

    const-string v96, "SubjectDistanceRange"

    const-string v97, "ImageUniqueID"

    const-string v98, "CameraOwnerName"

    const-string v99, "BodySerialNumber"

    const-string v100, "LensSpecification"

    const-string v101, "LensMake"

    const-string v102, "LensModel"

    const-string v103, "LensSerialNumber"

    const-string v104, "GPSVersionID"

    const-string v105, "GPSLatitudeRef"

    const-string v106, "GPSLatitude"

    const-string v107, "GPSLongitudeRef"

    const-string v108, "GPSLongitude"

    const-string v109, "GPSAltitudeRef"

    const-string v110, "GPSAltitude"

    const-string v111, "GPSTimeStamp"

    const-string v112, "GPSSatellites"

    const-string v113, "GPSStatus"

    const-string v114, "GPSMeasureMode"

    const-string v115, "GPSDOP"

    const-string v116, "GPSSpeedRef"

    const-string v117, "GPSSpeed"

    const-string v118, "GPSTrackRef"

    const-string v119, "GPSTrack"

    const-string v120, "GPSImgDirectionRef"

    const-string v121, "GPSImgDirection"

    const-string v122, "GPSMapDatum"

    const-string v123, "GPSDestLatitudeRef"

    const-string v124, "GPSDestLatitude"

    const-string v125, "GPSDestLongitudeRef"

    const-string v126, "GPSDestLongitude"

    const-string v127, "GPSDestBearingRef"

    const-string v128, "GPSDestBearing"

    const-string v129, "GPSDestDistanceRef"

    const-string v130, "GPSDestDistance"

    const-string v131, "GPSProcessingMethod"

    const-string v132, "GPSAreaInformation"

    const-string v133, "GPSDateStamp"

    const-string v134, "GPSDifferential"

    const-string v135, "GPSHPositioningError"

    const-string v136, "InteroperabilityIndex"

    const-string v137, "ThumbnailImageLength"

    const-string v138, "ThumbnailImageWidth"

    const-string v139, "ThumbnailOrientation"

    const-string v140, "DNGVersion"

    const-string v141, "DefaultCropSize"

    const-string v142, "ThumbnailImage"

    const-string v143, "PreviewImageStart"

    const-string v144, "PreviewImageLength"

    const-string v145, "AspectFrame"

    const-string v146, "SensorBottomBorder"

    const-string v147, "SensorLeftBorder"

    const-string v148, "SensorRightBorder"

    const-string v149, "SensorTopBorder"

    const-string v150, "ISO"

    const-string v151, "JpgFromRaw"

    const-string v152, "Xmp"

    filled-new-array/range {v2 .. v154}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    const-string v7, "JPEGInterchangeFormatLength"

    const-string v8, "ThumbnailImageLength"

    const-string v1, "ImageWidth"

    const-string v2, "ImageLength"

    const-string v3, "PixelXDimension"

    const-string v4, "PixelYDimension"

    const-string v5, "Compression"

    const-string v6, "JPEGInterchangeFormat"

    const-string v9, "ThumbnailImageWidth"

    const-string v10, "ThumbnailOrientation"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ll2/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LA/h;->a:Ll2/f;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 5

    iget-object v0, p0, LA/h;->a:Ll2/f;

    const-string v1, "Orientation"

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ll2/f;->f(ILjava/lang/String;)I

    move-result v0

    const/16 v1, 0xb4

    const/16 v3, 0x5a

    const/16 v4, 0x10e

    packed-switch v0, :pswitch_data_0

    return v2

    :pswitch_0
    return v4

    :pswitch_1
    return v3

    :pswitch_2
    return v4

    :pswitch_3
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final toString()Ljava/lang/String;
    .locals 27

    const/4 v0, 0x2

    const/4 v2, 0x0

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    move-object/from16 v4, p0

    iget-object v5, v4, LA/h;->a:Ll2/f;

    const-string v6, "ImageWidth"

    invoke-virtual {v5, v2, v6}, Ll2/f;->f(ILjava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v6, "ImageLength"

    invoke-virtual {v5, v2, v6}, Ll2/f;->f(ILjava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, LA/h;->a()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v6, "Orientation"

    invoke-virtual {v5, v2, v6}, Ll2/f;->f(ILjava/lang/String;)I

    move-result v10

    const/4 v11, 0x4

    if-eq v10, v11, :cond_0

    const/4 v11, 0x5

    if-eq v10, v11, :cond_0

    const/4 v11, 0x7

    if-eq v10, v11, :cond_0

    move v10, v2

    goto :goto_0

    :cond_0
    const/4 v10, 0x1

    :goto_0
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v5, v2, v6}, Ll2/f;->f(ILjava/lang/String;)I

    move-result v6

    if-eq v6, v0, :cond_1

    move v6, v2

    goto :goto_1

    :cond_1
    const/4 v6, 0x1

    :goto_1
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    const-string v6, "GPSProcessingMethod"

    invoke-virtual {v5, v6}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v12, "GPSLatitude"

    invoke-virtual {v5, v12}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "GPSLatitudeRef"

    invoke-virtual {v5, v13}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "GPSLongitude"

    invoke-virtual {v5, v14}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "GPSLongitudeRef"

    invoke-virtual {v5, v15}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x0

    if-eqz v12, :cond_2

    if-eqz v13, :cond_2

    if-eqz v14, :cond_2

    if-eqz v15, :cond_2

    :try_start_0
    invoke-static {v12, v13}, Ll2/f;->c(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v17

    invoke-static {v14, v15}, Ll2/f;->c(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v19

    new-array v1, v0, [D

    aput-wide v17, v1, v2

    const/16 v17, 0x1

    aput-wide v19, v1, v17
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "latValue="

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", latRef="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", lngValue="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", lngRef="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Latitude/longitude values are not parsable. "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ExifInterface"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    move-object/from16 v1, v16

    :goto_2
    const-string v0, "GPSAltitude"

    invoke-virtual {v5, v0}, Ll2/f;->g(Ljava/lang/String;)Ll2/c;

    move-result-object v0

    const-wide/high16 v12, -0x4010000000000000L    # -1.0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    :try_start_1
    iget-object v14, v5, Ll2/f;->g:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v14}, Ll2/c;->e(Ljava/nio/ByteOrder;)D

    move-result-wide v12
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_3
    const-string v0, "GPSAltitudeRef"

    const/4 v14, -0x1

    invoke-virtual {v5, v14, v0}, Ll2/f;->f(ILjava/lang/String;)I

    move-result v0

    const-wide/16 v18, 0x0

    cmpl-double v15, v12, v18

    if-ltz v15, :cond_5

    if-ltz v0, :cond_5

    const/4 v15, 0x1

    if-ne v0, v15, :cond_4

    move v0, v14

    goto :goto_4

    :cond_4
    const/4 v0, 0x1

    :goto_4
    int-to-double v14, v0

    mul-double/2addr v12, v14

    goto :goto_5

    :cond_5
    move-wide/from16 v12, v18

    :goto_5
    const-string v0, "GPSSpeed"

    invoke-virtual {v5, v0}, Ll2/f;->g(Ljava/lang/String;)Ll2/c;

    move-result-object v0

    if-nez v0, :cond_6

    :catch_2
    move-wide/from16 v14, v18

    goto :goto_6

    :cond_6
    :try_start_2
    iget-object v14, v5, Ll2/f;->g:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v14}, Ll2/c;->e(Ljava/nio/ByteOrder;)D

    move-result-wide v14
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    :goto_6
    const-string v0, "GPSSpeedRef"

    invoke-virtual {v5, v0}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "K"

    if-nez v0, :cond_7

    move-object v0, v2

    :cond_7
    const-string v4, "GPSDateStamp"

    invoke-virtual {v5, v4}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v22, v3

    const-string v3, "GPSTimeStamp"

    invoke-virtual {v5, v3}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v23, LA/h;->d:LA/g;

    const-wide/16 v24, -0x1

    if-nez v4, :cond_8

    if-nez v3, :cond_8

    :catch_3
    move-object/from16 v26, v11

    :catch_4
    :goto_7
    move-wide/from16 v3, v24

    goto :goto_9

    :cond_8
    if-nez v3, :cond_9

    :try_start_3
    sget-object v3, LA/h;->b:LA/g;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/text/SimpleDateFormat;

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    :goto_8
    move-object/from16 v26, v11

    goto :goto_9

    :cond_9
    if-nez v4, :cond_a

    sget-object v4, LA/h;->c:LA/g;

    invoke-virtual {v4}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/text/SimpleDateFormat;

    invoke-virtual {v4, v3}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3
    :try_end_3
    .catch Ljava/text/ParseException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_8

    :cond_a
    move-object/from16 v26, v11

    const-string v11, " "

    invoke-static {v4, v11, v3}, LA/f;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_b

    goto :goto_7

    :cond_b
    :try_start_4
    invoke-virtual/range {v23 .. v23}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/text/SimpleDateFormat;

    invoke-virtual {v4, v3}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3
    :try_end_4
    .catch Ljava/text/ParseException; {:try_start_4 .. :try_end_4} :catch_4

    :goto_9
    if-nez v1, :cond_c

    move-object/from16 v21, v10

    move-object/from16 v12, v16

    move-object v10, v7

    move-object/from16 v16, v9

    goto/16 :goto_e

    :cond_c
    if-nez v6, :cond_d

    const-string v6, "h"

    :cond_d
    new-instance v11, Landroid/location/Location;

    invoke-direct {v11, v6}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    move-object/from16 v16, v9

    move-object/from16 v21, v10

    const/4 v6, 0x0

    aget-wide v9, v1, v6

    invoke-virtual {v11, v9, v10}, Landroid/location/Location;->setLatitude(D)V

    move-object v10, v7

    const/4 v9, 0x1

    aget-wide v6, v1, v9

    invoke-virtual {v11, v6, v7}, Landroid/location/Location;->setLongitude(D)V

    cmpl-double v1, v12, v18

    if-eqz v1, :cond_e

    invoke-virtual {v11, v12, v13}, Landroid/location/Location;->setAltitude(D)V

    :cond_e
    cmpl-double v1, v14, v18

    if-eqz v1, :cond_15

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/16 v6, 0x4b

    if-eq v1, v6, :cond_11

    const/16 v2, 0x4d

    if-eq v1, v2, :cond_10

    const/16 v2, 0x4e

    if-eq v1, v2, :cond_f

    goto :goto_a

    :cond_f
    const-string v1, "N"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_b

    :cond_10
    const-string v1, "M"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x0

    goto :goto_b

    :cond_11
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x2

    goto :goto_b

    :cond_12
    :goto_a
    const/4 v0, -0x1

    :goto_b
    const-wide v1, 0x4001e540cc78e9f7L    # 2.23694

    if-eqz v0, :cond_13

    const/4 v6, 0x1

    if-eq v0, v6, :cond_14

    const-wide v6, 0x3fe3e2456f75d9a1L    # 0.621371

    :goto_c
    mul-double/2addr v14, v6

    :cond_13
    div-double/2addr v14, v1

    goto :goto_d

    :cond_14
    const-wide v6, 0x3ff269984a0e410bL    # 1.15078

    goto :goto_c

    :goto_d
    double-to-float v0, v14

    invoke-virtual {v11, v0}, Landroid/location/Location;->setSpeed(F)V

    :cond_15
    cmp-long v0, v3, v24

    if-eqz v0, :cond_16

    invoke-virtual {v11, v3, v4}, Landroid/location/Location;->setTime(J)V

    :cond_16
    move-object v12, v11

    :goto_e
    const-string v0, "DateTimeOriginal"

    invoke-virtual {v5, v0}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    :catch_5
    move-wide/from16 v0, v24

    goto :goto_f

    :cond_17
    :try_start_5
    invoke-virtual/range {v23 .. v23}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/SimpleDateFormat;

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_5
    .catch Ljava/text/ParseException; {:try_start_5 .. :try_end_5} :catch_5

    :goto_f
    cmp-long v2, v0, v24

    if-nez v2, :cond_18

    goto :goto_11

    :cond_18
    const-string v2, "SubSecTimeOriginal"

    invoke-virtual {v5, v2}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1a

    :try_start_6
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    :goto_10
    const-wide/16 v6, 0x3e8

    cmp-long v4, v2, v6

    if-lez v4, :cond_19

    const-wide/16 v6, 0xa

    div-long/2addr v2, v6
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_10

    :cond_19
    add-long/2addr v0, v2

    :catch_6
    :cond_1a
    move-wide/from16 v24, v0

    :goto_11
    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const-string v0, "ImageDescription"

    invoke-virtual {v5, v0}, Ll2/f;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object v7, v10

    move-object/from16 v9, v16

    move-object/from16 v10, v21

    move-object/from16 v11, v26

    filled-new-array/range {v7 .. v14}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Exif{width=%s, height=%s, rotation=%d, isFlippedVertically=%s, isFlippedHorizontally=%s, location=%s, timestamp=%s, description=%s}"

    move-object/from16 v2, v22

    invoke-static {v2, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
