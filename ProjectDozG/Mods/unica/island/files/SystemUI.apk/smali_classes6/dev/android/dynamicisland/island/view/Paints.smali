.class final Ldev/android/dynamicisland/island/view/Paints;
.super Ljava/lang/Object;
.source "Paints.java"


# instance fields
.field final bigTime:Landroid/text/TextPaint;

.field final body:Landroid/text/TextPaint;

.field final button:Landroid/text/TextPaint;

.field final card:Landroid/graphics/Paint;

.field final cardStroke:Landroid/graphics/Paint;

.field private final display:Landroid/util/DisplayMetrics;

.field final fill:Landroid/graphics/Paint;

.field private fontKey:Ljava/lang/Object;

.field private mediaArtist:Landroid/text/TextPaint;

.field private mediaTitle:Landroid/text/TextPaint;

.field final outline:Landroid/graphics/Paint;

.field final shape:Landroid/graphics/Paint;

.field final small:Landroid/text/TextPaint;

.field final stroke:Landroid/graphics/Paint;

.field final title:Landroid/text/TextPaint;

.field final trail:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/util/DisplayMetrics;F)V
    .registers 5

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->outline:Landroid/graphics/Paint;

    .line 16
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->card:Landroid/graphics/Paint;

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->cardStroke:Landroid/graphics/Paint;

    .line 18
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->fill:Landroid/graphics/Paint;

    .line 19
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->stroke:Landroid/graphics/Paint;

    .line 21
    invoke-static {}, Ldev/android/dynamicisland/island/view/Paints;->text()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    .line 22
    invoke-static {}, Ldev/android/dynamicisland/island/view/Paints;->text()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->small:Landroid/text/TextPaint;

    .line 23
    invoke-static {}, Ldev/android/dynamicisland/island/view/Paints;->text()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->title:Landroid/text/TextPaint;

    .line 24
    invoke-static {}, Ldev/android/dynamicisland/island/view/Paints;->text()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->body:Landroid/text/TextPaint;

    .line 25
    invoke-static {}, Ldev/android/dynamicisland/island/view/Paints;->text()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->bigTime:Landroid/text/TextPaint;

    .line 26
    invoke-static {}, Ldev/android/dynamicisland/island/view/Paints;->text()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->button:Landroid/text/TextPaint;

    .line 34
    iput-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->display:Landroid/util/DisplayMetrics;

    .line 35
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->shape:Landroid/graphics/Paint;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->outline:Landroid/graphics/Paint;

    const v0, 0x47ffffff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 37
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->cardStroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 38
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->cardStroke:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 39
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->stroke:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->stroke:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 42
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Paints;->applyFonts()V

    .line 43
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    const/high16 p2, 0x41680000    # 14.5f

    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/view/Paints;->sp(F)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 44
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    const-string v0, "tnum"

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 45
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->small:Landroid/text/TextPaint;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/view/Paints;->sp(F)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 46
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->small:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 47
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->title:Landroid/text/TextPaint;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/view/Paints;->sp(F)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 48
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->title:Landroid/text/TextPaint;

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 49
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->body:Landroid/text/TextPaint;

    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/view/Paints;->sp(F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 50
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->body:Landroid/text/TextPaint;

    const p2, -0x26000001

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 51
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->bigTime:Landroid/text/TextPaint;

    const/high16 p2, 0x41f00000    # 30.0f

    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/view/Paints;->sp(F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 52
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->bigTime:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 53
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->bigTime:Landroid/text/TextPaint;

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 54
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->button:Landroid/text/TextPaint;

    const/high16 p2, 0x41600000    # 14.0f

    invoke-direct {p0, p2}, Ldev/android/dynamicisland/island/view/Paints;->sp(F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 55
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/Paints;->button:Landroid/text/TextPaint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 56
    return-void
.end method

.method private applyFonts()V
    .registers 6

    .line 98
    invoke-static {}, Ldev/android/dynamicisland/island/graphics/Fonts;->key()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->fontKey:Ljava/lang/Object;

    .line 99
    const/16 v0, 0x190

    invoke-static {v0}, Ldev/android/dynamicisland/island/graphics/Fonts;->of(I)Landroid/graphics/Typeface;

    move-result-object v0

    .line 100
    const/16 v1, 0x258

    invoke-static {v1}, Ldev/android/dynamicisland/island/graphics/Fonts;->of(I)Landroid/graphics/Typeface;

    move-result-object v1

    .line 101
    const/16 v2, 0x1f4

    invoke-static {v2}, Ldev/android/dynamicisland/island/graphics/Fonts;->of(I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 102
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 103
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Paints;->small:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 104
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Paints;->title:Landroid/text/TextPaint;

    const/16 v4, 0x2bc

    invoke-static {v4}, Ldev/android/dynamicisland/island/graphics/Fonts;->of(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 105
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Paints;->body:Landroid/text/TextPaint;

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 106
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Paints;->bigTime:Landroid/text/TextPaint;

    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 107
    iget-object v3, p0, Ldev/android/dynamicisland/island/view/Paints;->button:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 108
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaTitle:Landroid/text/TextPaint;

    if-eqz v2, :cond_45

    .line 109
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaTitle:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 111
    :cond_45
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaArtist:Landroid/text/TextPaint;

    if-eqz v1, :cond_4e

    .line 112
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaArtist:Landroid/text/TextPaint;

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 114
    :cond_4e
    return-void
.end method

.method private sp(F)F
    .registers 4

    .line 63
    const/4 v0, 0x2

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/Paints;->display:Landroid/util/DisplayMetrics;

    invoke-static {v0, p1, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private static text()Landroid/text/TextPaint;
    .registers 2

    .line 59
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method followSystemFont()Z
    .registers 3

    .line 90
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->fontKey:Ljava/lang/Object;

    invoke-static {}, Ldev/android/dynamicisland/island/graphics/Fonts;->key()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 91
    const/4 v0, 0x0

    return v0

    .line 93
    :cond_e
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/Paints;->applyFonts()V

    .line 94
    const/4 v0, 0x1

    return v0
.end method

.method mediaArtist()Landroid/text/TextPaint;
    .registers 3

    .line 76
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaArtist:Landroid/text/TextPaint;

    if-nez v0, :cond_20

    .line 77
    invoke-static {}, Ldev/android/dynamicisland/island/view/Paints;->text()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaArtist:Landroid/text/TextPaint;

    .line 78
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaArtist:Landroid/text/TextPaint;

    const/16 v1, 0x190

    invoke-static {v1}, Ldev/android/dynamicisland/island/graphics/Fonts;->of(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 79
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaArtist:Landroid/text/TextPaint;

    const/high16 v1, 0x41680000    # 14.5f

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/view/Paints;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 81
    :cond_20
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaArtist:Landroid/text/TextPaint;

    return-object v0
.end method

.method mediaTitle()Landroid/text/TextPaint;
    .registers 3

    .line 67
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaTitle:Landroid/text/TextPaint;

    if-nez v0, :cond_20

    .line 68
    invoke-static {}, Ldev/android/dynamicisland/island/view/Paints;->text()Landroid/text/TextPaint;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaTitle:Landroid/text/TextPaint;

    .line 69
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaTitle:Landroid/text/TextPaint;

    const/16 v1, 0x258

    invoke-static {v1}, Ldev/android/dynamicisland/island/graphics/Fonts;->of(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 70
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaTitle:Landroid/text/TextPaint;

    const/high16 v1, 0x41880000    # 17.0f

    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/view/Paints;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 72
    :cond_20
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/Paints;->mediaTitle:Landroid/text/TextPaint;

    return-object v0
.end method
