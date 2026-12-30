.class public final Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;
.super Ljava/lang/Object;
.source "ProjectDozGAboutBackgroundUtils.java"


# static fields
.field private static final FILE_NAME:Ljava/lang/String; = "projectdozg_about_background"

.field private static final MAX_BITMAP_DIMENSION:I = 0x800

.field private static final MAX_DIMENSION:I = 0x2000

.field private static final MAX_FILE_BYTES:I = 0x1400000

.field private static final TEMP_FILE_NAME:Ljava/lang/String; = "projectdozg_about_background.tmp"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method public static clearCustomBackground(Landroid/content/Context;)Z
    .locals 1

    .line 114
    invoke-static {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->getCustomBackgroundFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 115
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    .line 116
    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .locals 0

    .line 147
    if-nez p0, :cond_0

    .line 148
    return-void

    .line 151
    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    goto :goto_0

    .line 152
    :catchall_0
    move-exception p0

    .line 154
    :goto_0
    return-void
.end method

.method public static decodeCustomBackground(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 5

    .line 122
    invoke-static {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->getCustomBackgroundFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 123
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    .line 127
    :cond_0
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 128
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 129
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 130
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v3, :cond_4

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v3, :cond_1

    goto :goto_2

    .line 133
    :cond_1
    nop

    .line 134
    :goto_0
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v3, v2

    const/16 v4, 0x800

    if-gt v3, v4, :cond_3

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v3, v2

    if-le v3, v4, :cond_2

    goto :goto_1

    .line 138
    :cond_2
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 139
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 140
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 136
    :cond_3
    :goto_1
    mul-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 131
    :cond_4
    :goto_2
    return-object v0

    .line 141
    :catchall_0
    move-exception p0

    .line 142
    return-object v0

    .line 124
    :cond_5
    :goto_3
    return-object v0
.end method

.method public static getCustomBackgroundFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 24
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 25
    return-object v0

    .line 27
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    .line 28
    if-nez p0, :cond_1

    .line 29
    return-object v0

    .line 31
    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v1, "projectdozg_about_background"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static hasCustomBackground(Landroid/content/Context;)Z
    .locals 4

    .line 35
    invoke-static {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->getCustomBackgroundFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 36
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static importCustomBackground(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 9

    .line 40
    const/4 v0, 0x0

    if-eqz p0, :cond_15

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 43
    :cond_0
    invoke-static {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->getCustomBackgroundFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 44
    if-nez v1, :cond_1

    .line 45
    return v0

    .line 47
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 48
    if-nez v2, :cond_2

    .line 49
    return v0

    .line 51
    :cond_2
    new-instance v3, Ljava/io/File;

    const-string v4, "projectdozg_about_background.tmp"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 52
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 53
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 56
    :cond_3
    nop

    .line 57
    nop

    .line 59
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 60
    if-nez p0, :cond_5

    .line 61
    nop

    .line 105
    invoke-static {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 106
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 107
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 108
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 61
    :cond_4
    return v0

    .line 63
    :cond_5
    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 64
    const/16 v4, 0x2000

    :try_start_2
    new-array v5, v4, [B

    .line 65
    move v6, v0

    .line 67
    :goto_0
    invoke-virtual {p0, v5}, Ljava/io/InputStream;->read([B)I

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v8, -0x1

    if-eq v7, v8, :cond_9

    .line 68
    if-nez v7, :cond_6

    .line 69
    goto :goto_0

    .line 71
    :cond_6
    add-int/2addr v6, v7

    .line 72
    const/high16 v8, 0x1400000

    if-le v6, v8, :cond_8

    .line 73
    nop

    .line 105
    invoke-static {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 106
    invoke-static {p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 107
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 108
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 73
    :cond_7
    return v0

    .line 75
    :cond_8
    :try_start_3
    invoke-virtual {p1, v5, v0, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 77
    :cond_9
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 78
    invoke-static {p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 79
    nop

    .line 80
    :try_start_4
    invoke-static {p0}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 81
    nop

    .line 83
    :try_start_5
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 84
    const/4 p1, 0x1

    iput-boolean p1, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 85
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 86
    iget v5, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v5, :cond_12

    iget v5, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v5, :cond_a

    goto :goto_2

    .line 89
    :cond_a
    iget v5, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-gt v5, v4, :cond_10

    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le p0, v4, :cond_b

    goto :goto_1

    .line 93
    :cond_b
    invoke-virtual {v3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_e

    .line 94
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_c

    .line 95
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 97
    :cond_c
    invoke-virtual {v3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-nez p0, :cond_e

    .line 98
    nop

    .line 105
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 106
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 107
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_d

    .line 108
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 98
    :cond_d
    return v0

    .line 101
    :cond_e
    nop

    .line 105
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 106
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 107
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_f

    .line 108
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 101
    :cond_f
    return p1

    .line 90
    :cond_10
    :goto_1
    nop

    .line 105
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 106
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 107
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_11

    .line 108
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 90
    :cond_11
    return v0

    .line 87
    :cond_12
    :goto_2
    nop

    .line 105
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 106
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 107
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_13

    .line 108
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 87
    :cond_13
    return v0

    .line 102
    :catchall_0
    move-exception v1

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object p1, v2

    :goto_3
    move-object v2, p0

    goto :goto_4

    :catchall_2
    move-exception p0

    move-object p1, v2

    .line 103
    :goto_4
    nop

    .line 105
    invoke-static {v2}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 106
    invoke-static {p1}, Lcom/samsung/android/settings/deviceinfo/aboutphone/ProjectDozGAboutBackgroundUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 107
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_14

    .line 108
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 103
    :cond_14
    return v0

    .line 41
    :cond_15
    :goto_5
    return v0
.end method
