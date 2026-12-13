.class public final Ldev/android/dynamicisland/island/view/IslandView;
.super Landroid/view/View;
.source "IslandView.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# static fields
.field public static final BLOB_STOPS:I = 0xd

.field private static final DEFAULT_FRAME_DT:F = 0.008333334f

.field public static final FLIP_MS:J = 0x154L

.field public static final FX_COLOR_MS:J = 0x1f4L

.field public static final FX_EASE_MS:J = 0x258L

.field public static final GLOW_LANE:[F

.field public static final GLOW_PEAK:[F

.field public static final GLOW_RATE:[F

.field public static final GLOW_RX:[F

.field public static final GLOW_RY:[F

.field public static final HINT_FROM_LEFT:I = 0x2

.field public static final HINT_NONE:I = 0x0

.field public static final HINT_TO_LEFT:I = 0x1

.field private static final MAX_FAILED_FRAMES:I = 0x3

.field private static final MAX_LAYOUT_CHARS:I = 0x258

.field static final MIN_VISIBLE_ALPHA:F = 0.003f

.field static final MIN_VISIBLE_SIZE:F = 0.5f

.field public static final PAUSED_GLOW:F = 0.72f

.field public static final PAUSED_SPEED:F = 0.15f

.field static final ROLL_MS:J = 0x208L

.field public static final ROW_STAGGER_MS:J = 0x1eL

.field static final SCORE:Ljava/util/regex/Pattern;

.field private static final SHADE_COLLAPSE_AT:F = 0.04f

.field private static final SHADE_SHRINK:F = 0.25f

.field public static final TWO_PI:F = 6.2831855f

.field private static final frameTimeNanos:Ljava/lang/reflect/Method;


# instance fields
.field public final barClip:Landroid/graphics/Path;

.field public final bigTimePaint:Landroid/text/TextPaint;

.field private final bodies:Ldev/android/dynamicisland/island/view/BodyFactory;

.field public final bodyPaint:Landroid/text/TextPaint;

.field bubbleR:F

.field public final buttonPaint:Landroid/text/TextPaint;

.field private final buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

.field private final choreographer:Landroid/view/Choreographer;

.field private final clock:Ldev/android/dynamicisland/island/view/DigitClock;

.field private final director:Ldev/android/dynamicisland/island/view/Director;

.field private failedFrames:I

.field public final fillPaint:Landroid/graphics/Paint;

.field public final flipCamera:Landroid/graphics/Camera;

.field public final flipMatrix:Landroid/graphics/Matrix;

.field private final footprint:Ldev/android/dynamicisland/island/view/Footprint;

.field private frameScheduled:Z

.field holeD:F

.field final holeGap:F

.field private final host:Ldev/android/dynamicisland/island/view/IslandHost;

.field private final icons:Ldev/android/dynamicisland/island/view/IconPainter;

.field final innerGap:F

.field private lastFrameNanos:J

.field leadSize:F

.field private markerD:F

.field private final markerPaint:Landroid/graphics/Paint;

.field private markerX:F

.field private markerY:F

.field maxPillW:F

.field private final mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

.field private final metrics:Ldev/android/dynamicisland/island/view/Metrics;

.field minPillW:F

.field final padding:F

.field private final paints:Ldev/android/dynamicisland/island/view/Paints;

.field private final pillPainter:Ldev/android/dynamicisland/island/view/PillPainter;

.field private final pillRect:Landroid/graphics/RectF;

.field private final remote:Ldev/android/dynamicisland/island/view/RemoteCards;

.field private final scene:Ldev/android/dynamicisland/island/view/Scene;

.field public seekBody:Ldev/android/dynamicisland/island/view/card/MediaBody;

.field public seekFraction:F

.field private final shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

.field private final shapes:Ldev/android/dynamicisland/island/view/Shapes;

.field public sliderBody:Ldev/android/dynamicisland/island/view/card/SliderBody;

.field public sliderFraction:F

.field public sliderSettleFrom:F

.field public sliderSettleKey:Ljava/lang/String;

.field public sliderSettleStart:J

.field public sliderSettleTo:F

.field public final smallPaint:Landroid/text/TextPaint;

.field private final springs:Ldev/android/dynamicisland/island/view/Springs;

.field private final stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

.field private final ticker:Ldev/android/dynamicisland/island/view/SecondTicker;

.field public final titlePaint:Landroid/text/TextPaint;

.field public final tmpRect:Landroid/graphics/RectF;

.field private final touch:Ldev/android/dynamicisland/island/view/TouchController;

.field public final trailPaint:Landroid/text/TextPaint;

.field private final waveform:Ldev/android/dynamicisland/island/view/Waveform;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 69
    const/4 v0, 0x3

    new-array v1, v0, [F

    fill-array-data v1, :array_34

    sput-object v1, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_LANE:[F

    .line 70
    new-array v1, v0, [F

    fill-array-data v1, :array_3e

    sput-object v1, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_RX:[F

    .line 71
    new-array v1, v0, [F

    fill-array-data v1, :array_48

    sput-object v1, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_RY:[F

    .line 72
    new-array v1, v0, [F

    fill-array-data v1, :array_52

    sput-object v1, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_PEAK:[F

    .line 73
    new-array v0, v0, [F

    fill-array-data v0, :array_5c

    sput-object v0, Ldev/android/dynamicisland/island/view/IslandView;->GLOW_RATE:[F

    .line 76
    const-string v0, "(\\S+?)\\s*[-\u2013\u2014:]\\s*(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/view/IslandView;->SCORE:Ljava/util/regex/Pattern;

    .line 88
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->findFrameTimeNanos()Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/view/IslandView;->frameTimeNanos:Ljava/lang/reflect/Method;

    return-void

    nop

    :array_34
    .array-data 4
        0x3e23d70a    # 0.16f
        0x3f051eb8    # 0.52f
        0x3f5c28f6    # 0.86f
    .end array-data

    :array_3e
    .array-data 4
        0x3f000000    # 0.5f
        0x3ed70a3d    # 0.42f
        0x3f000000    # 0.5f
    .end array-data

    :array_48
    .array-data 4
        0x3eeb851f    # 0.46f
        0x3eae147b    # 0.34f
        0x3ee147ae    # 0.44f
    .end array-data

    :array_52
    .array-data 4
        0x3f733333    # 0.95f
        0x3f0ccccd    # 0.55f
        0x3f666666    # 0.9f
    .end array-data

    :array_5c
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f4ccccd    # 0.8f
        0x3f266666    # 0.65f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ldev/android/dynamicisland/island/view/IslandHost;)V
    .registers 16

    .line 157
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 98
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    .line 99
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->barClip:Landroid/graphics/Path;

    .line 100
    new-instance v0, Landroid/graphics/Camera;

    invoke-direct {v0}, Landroid/graphics/Camera;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->flipCamera:Landroid/graphics/Camera;

    .line 101
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->flipMatrix:Landroid/graphics/Matrix;

    .line 122
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    .line 125
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerPaint:Landroid/graphics/Paint;

    .line 129
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->choreographer:Landroid/view/Choreographer;

    .line 131
    new-instance v0, Ldev/android/dynamicisland/island/view/Springs;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/view/Springs;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    .line 132
    new-instance v0, Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    invoke-direct {v0, v2}, Ldev/android/dynamicisland/island/view/Scene;-><init>(Ldev/android/dynamicisland/island/view/Springs;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    .line 138
    new-instance v0, Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-direct {v0}, Ldev/android/dynamicisland/island/view/ButtonPress;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    .line 149
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->pillRect:Landroid/graphics/RectF;

    .line 158
    if-eqz p2, :cond_53

    move-object v0, p2

    goto :goto_55

    :cond_53
    sget-object v0, Ldev/android/dynamicisland/island/view/IslandHost;->NONE:Ldev/android/dynamicisland/island/view/IslandHost;

    :goto_55
    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    .line 159
    new-instance v0, Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v0, v2}, Ldev/android/dynamicisland/island/view/Metrics;-><init>(F)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    .line 160
    new-instance v0, Ldev/android/dynamicisland/island/view/Paints;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->outlineW:F

    invoke-direct {v0, v2, v3}, Ldev/android/dynamicisland/island/view/Paints;-><init>(Landroid/util/DisplayMetrics;F)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    .line 161
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->trail:Landroid/text/TextPaint;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->trailPaint:Landroid/text/TextPaint;

    .line 162
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->small:Landroid/text/TextPaint;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->smallPaint:Landroid/text/TextPaint;

    .line 163
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->title:Landroid/text/TextPaint;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->titlePaint:Landroid/text/TextPaint;

    .line 164
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->body:Landroid/text/TextPaint;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->bodyPaint:Landroid/text/TextPaint;

    .line 165
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->bigTime:Landroid/text/TextPaint;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->bigTimePaint:Landroid/text/TextPaint;

    .line 166
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->button:Landroid/text/TextPaint;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttonPaint:Landroid/text/TextPaint;

    .line 167
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Paints;->fill:Landroid/graphics/Paint;

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->fillPaint:Landroid/graphics/Paint;

    .line 168
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->bubbleR:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->bubbleR:F

    .line 169
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->holeGap:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->holeGap:F

    .line 170
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->innerGap:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->innerGap:F

    .line 171
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->leadSize:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    .line 172
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->minPillW:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->minPillW:F

    .line 173
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->padding:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->padding:F

    .line 175
    new-instance v0, Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-direct {v0, v2, v3}, Ldev/android/dynamicisland/island/view/Shapes;-><init>(Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Scene;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    .line 176
    new-instance v0, Ldev/android/dynamicisland/island/view/MediaFxCache;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/view/MediaFxCache;-><init>(Ldev/android/dynamicisland/island/view/IslandView;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    .line 177
    new-instance v0, Ldev/android/dynamicisland/island/view/Waveform;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-direct {v0, v2}, Ldev/android/dynamicisland/island/view/Waveform;-><init>(Ldev/android/dynamicisland/island/view/Metrics;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->waveform:Ldev/android/dynamicisland/island/view/Waveform;

    .line 178
    new-instance v0, Ldev/android/dynamicisland/island/view/DigitClock;

    invoke-direct {v0, p0}, Ldev/android/dynamicisland/island/view/DigitClock;-><init>(Ldev/android/dynamicisland/island/view/IslandView;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->clock:Ldev/android/dynamicisland/island/view/DigitClock;

    .line 179
    new-instance v2, Ldev/android/dynamicisland/island/view/IconPainter;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->waveform:Ldev/android/dynamicisland/island/view/Waveform;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->clock:Ldev/android/dynamicisland/island/view/DigitClock;

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    iget-object v8, p0, Ldev/android/dynamicisland/island/view/IslandView;->tmpRect:Landroid/graphics/RectF;

    iget-object v9, p0, Ldev/android/dynamicisland/island/view/IslandView;->barClip:Landroid/graphics/Path;

    invoke-direct/range {v2 .. v9}, Ldev/android/dynamicisland/island/view/IconPainter;-><init>(Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Paints;Ldev/android/dynamicisland/island/view/Waveform;Ldev/android/dynamicisland/island/view/DigitClock;Ldev/android/dynamicisland/island/view/MediaFxCache;Landroid/graphics/RectF;Landroid/graphics/Path;)V

    iput-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->icons:Ldev/android/dynamicisland/island/view/IconPainter;

    .line 180
    new-instance v0, Ldev/android/dynamicisland/island/view/RemoteCards;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-direct {v0, p0, v2, v3}, Ldev/android/dynamicisland/island/view/RemoteCards;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/Scene;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->remote:Ldev/android/dynamicisland/island/view/RemoteCards;

    .line 181
    new-instance v0, Ldev/android/dynamicisland/island/view/BodyFactory;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->remote:Ldev/android/dynamicisland/island/view/RemoteCards;

    invoke-direct {v0, p0, v2}, Ldev/android/dynamicisland/island/view/BodyFactory;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/RemoteCards;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->bodies:Ldev/android/dynamicisland/island/view/BodyFactory;

    .line 182
    new-instance v0, Ldev/android/dynamicisland/island/view/StackPainter;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-direct {v0, v2, v3, v4, v5}, Ldev/android/dynamicisland/island/view/StackPainter;-><init>(Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Paints;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    .line 183
    new-instance v0, Ldev/android/dynamicisland/island/view/CardBridge;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Ldev/android/dynamicisland/island/view/CardBridge;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Paints;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/StackPainter;)V

    .line 184
    new-instance v6, Ldev/android/dynamicisland/island/view/PillPainter;

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v8, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    iget-object v9, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v10, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v11, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    move-object v12, v0

    invoke-direct/range {v6 .. v12}, Ldev/android/dynamicisland/island/view/PillPainter;-><init>(Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Paints;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/StackPainter;Ldev/android/dynamicisland/island/view/CardBridge;)V

    iput-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->pillPainter:Ldev/android/dynamicisland/island/view/PillPainter;

    .line 185
    new-instance v0, Ldev/android/dynamicisland/island/view/Director;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->bodies:Ldev/android/dynamicisland/island/view/BodyFactory;

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    invoke-direct/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/Director;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/BodyFactory;Ldev/android/dynamicisland/island/view/MediaFxCache;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    .line 186
    new-instance v0, Ldev/android/dynamicisland/island/view/TouchController;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-direct/range {v0 .. v7}, Ldev/android/dynamicisland/island/view/TouchController;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;Ldev/android/dynamicisland/island/view/Director;Ldev/android/dynamicisland/island/view/ButtonPress;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->touch:Ldev/android/dynamicisland/island/view/TouchController;

    .line 187
    new-instance v0, Ldev/android/dynamicisland/island/view/SecondTicker;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    invoke-direct {v0, p0, v2, v3}, Ldev/android/dynamicisland/island/view/SecondTicker;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/StackPainter;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->ticker:Ldev/android/dynamicisland/island/view/SecondTicker;

    .line 188
    new-instance v0, Ldev/android/dynamicisland/island/view/Footprint;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-direct/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/Footprint;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/IslandHost;Ldev/android/dynamicisland/island/view/Metrics;Ldev/android/dynamicisland/island/view/Scene;Ldev/android/dynamicisland/island/view/Shapes;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->footprint:Ldev/android/dynamicisland/island/view/Footprint;

    .line 189
    new-instance v0, Ldev/android/dynamicisland/island/view/ShadeCards;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    invoke-direct {v0, p0, v2}, Ldev/android/dynamicisland/island/view/ShadeCards;-><init>(Ldev/android/dynamicisland/island/view/IslandView;Ldev/android/dynamicisland/island/view/StackPainter;)V

    iput-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    .line 190
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ldev/android/dynamicisland/island/view/IslandView;->setWillNotDraw(Z)V

    .line 191
    return-void
.end method

.method private afterMetricsChanged()V
    .registers 3

    .line 278
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->holeD:F

    .line 279
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->maxPillW:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->maxPillW:F

    .line 281
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->minPillW:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->minPillW:F

    .line 282
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->leadSize:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->leadSize:F

    .line 283
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->bubbleR:F

    iput v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->bubbleR:F

    .line 284
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_35

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    if-eqz v0, :cond_35

    .line 285
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->refreshMain()V

    .line 286
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    goto :goto_40

    .line 287
    :cond_35
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_40

    .line 288
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->collapse()V

    .line 290
    :cond_40
    :goto_40
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->secondary:Ldev/android/dynamicisland/island/model/IslandItem;

    if-eqz v0, :cond_4b

    .line 291
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->refreshBubble()V

    .line 293
    :cond_4b
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 294
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 295
    return-void
.end method

.method private allLeaving()Z
    .registers 3

    .line 604
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/Card;

    .line 605
    iget-boolean v1, v1, Ldev/android/dynamicisland/island/view/Card;->leaving:Z

    if-nez v1, :cond_1a

    .line 606
    const/4 v0, 0x0

    return v0

    .line 608
    :cond_1a
    goto :goto_8

    .line 609
    :cond_1b
    const/4 v0, 0x1

    return v0
.end method

.method public static blobFalloff(F)F
    .registers 1

    .line 872
    invoke-static {p0}, Ldev/android/dynamicisland/island/graphics/Easing;->blobFalloff(F)F

    move-result p0

    return p0
.end method

.method public static clamp01(F)F
    .registers 1

    .line 876
    invoke-static {p0}, Ldev/android/dynamicisland/island/graphics/Easing;->clamp01(F)F

    move-result p0

    return p0
.end method

.method private drawHoleMarker(Landroid/graphics/Canvas;)V
    .registers 16

    .line 309
    iget v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_8

    .line 310
    return-void

    .line 312
    :cond_8
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 313
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 314
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerPaint:Landroid/graphics/Paint;

    const v2, -0xc16e01

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 315
    iget v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    iget v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerY:F

    iget v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerD:F

    div-float/2addr v3, v1

    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 316
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v2}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 317
    iget v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerD:F

    div-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {p0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    .line 318
    iget v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    sub-float v3, v1, v0

    iget v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerY:F

    iget v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    add-float v5, v1, v0

    iget v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerY:F

    iget-object v7, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 319
    iget v9, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    iget p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerY:F

    sub-float v10, p1, v0

    iget v11, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    iget p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerY:F

    add-float v12, p1, v0

    iget-object v13, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerPaint:Landroid/graphics/Paint;

    move-object v8, v2

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 320
    return-void
.end method

.method public static drawLayout(Landroid/graphics/Canvas;Landroid/text/StaticLayout;FF)V
    .registers 5

    .line 829
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 830
    invoke-virtual {p0, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 831
    invoke-virtual {p1, p0}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 832
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 833
    return-void
.end method

.method public static easeInOut(F)F
    .registers 1

    .line 864
    invoke-static {p0}, Ldev/android/dynamicisland/island/graphics/Easing;->easeInOut(F)F

    move-result p0

    return p0
.end method

.method private static findFrameTimeNanos()Ljava/lang/reflect/Method;
    .registers 3

    .line 901
    :try_start_0
    const-class v0, Landroid/view/Choreographer;

    const-string v1, "getFrameTimeNanos"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-object v0

    .line 902
    :catchall_c
    move-exception v0

    .line 903
    const/4 v0, 0x0

    return-object v0
.end method

.method static formatTime(J)Ljava/lang/String;
    .registers 2

    .line 860
    invoke-static {p0, p1}, Ldev/android/dynamicisland/island/view/TimeFormat;->clock(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatTimeCentis(J)Ljava/lang/String;
    .registers 2

    .line 852
    invoke-static {p0, p1}, Ldev/android/dynamicisland/island/view/TimeFormat;->withHundredths(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatTimePadded(J)Ljava/lang/String;
    .registers 2

    .line 856
    invoke-static {p0, p1}, Ldev/android/dynamicisland/island/view/TimeFormat;->padded(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static frameNanos()J
    .registers 3

    .line 890
    :try_start_0
    sget-object v0, Ldev/android/dynamicisland/island/view/IslandView;->frameTimeNanos:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_22

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_22

    .line 891
    sget-object v0, Ldev/android/dynamicisland/island/view/IslandView;->frameTimeNanos:Ljava/lang/reflect/Method;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_23

    return-wide v0

    .line 895
    :cond_22
    goto :goto_24

    .line 893
    :catchall_23
    move-exception v0

    .line 896
    :goto_24
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method private hasContinuousMotion(F)Z
    .registers 11

    .line 550
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Scene;->visibleAlpha()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    if-gtz v0, :cond_f

    .line 551
    return v1

    .line 553
    :cond_f
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 554
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    .line 555
    nop

    .line 556
    nop

    .line 557
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_44

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v6, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v5, v6, :cond_44

    .line 558
    iget-object v5, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 559
    iget-object v6, v5, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v7, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->WAVEFORM:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v6, v7, :cond_30

    move-object v3, v5

    .line 560
    :cond_30
    iget-boolean v6, v5, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    iget-object v7, v5, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v8, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->PROGRESS_RING:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v7, v8, :cond_41

    iget v5, v5, Ldev/android/dynamicisland/island/model/IslandItem;->progress:F

    const/4 v7, 0x0

    cmpg-float v5, v5, v7

    if-gez v5, :cond_41

    move v5, v4

    goto :goto_42

    :cond_41
    move v5, v1

    :goto_42
    or-int/2addr v5, v6

    goto :goto_45

    .line 562
    :cond_44
    move v5, v1

    :goto_45
    if-eqz v0, :cond_6a

    .line 563
    iget-object v6, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {v6}, Ldev/android/dynamicisland/island/view/IslandView;->runningStopwatch(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result v6

    if-nez v6, :cond_68

    iget-object v6, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-eqz v6, :cond_66

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-virtual {v6, v0}, Ldev/android/dynamicisland/island/view/MediaFxCache;->animating(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result v0

    if-eqz v0, :cond_66

    goto :goto_68

    :cond_66
    move v0, v1

    goto :goto_69

    :cond_68
    :goto_68
    move v0, v4

    :goto_69
    or-int/2addr v5, v0

    .line 565
    :cond_6a
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->clock:Ldev/android/dynamicisland/island/view/DigitClock;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/DigitClock;->rolling()Z

    move-result v0

    or-int/2addr v0, v5

    .line 566
    if-eqz v2, :cond_92

    .line 567
    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 568
    iget-boolean v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    if-nez v5, :cond_90

    invoke-static {v2}, Ldev/android/dynamicisland/island/view/IslandView;->runningStopwatch(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result v5

    if-nez v5, :cond_90

    iget-boolean v5, v2, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-eqz v5, :cond_8e

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    invoke-virtual {v5, v2}, Ldev/android/dynamicisland/island/view/MediaFxCache;->animating(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result v2

    if-eqz v2, :cond_8e

    goto :goto_90

    :cond_8e
    move v2, v1

    goto :goto_91

    :cond_90
    :goto_90
    move v2, v4

    :goto_91
    or-int/2addr v0, v2

    .line 570
    :cond_92
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->sliderSettleKey:Ljava/lang/String;

    if-eqz v2, :cond_a8

    .line 571
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v5

    iget-wide v7, p0, Ldev/android/dynamicisland/island/view/IslandView;->sliderSettleStart:J

    sub-long/2addr v5, v7

    long-to-float v2, v5

    const/high16 v5, 0x43be0000    # 380.0f

    cmpg-float v2, v2, v5

    if-gez v2, :cond_a6

    move v2, v4

    goto :goto_a7

    :cond_a6
    move v2, v1

    :goto_a7
    or-int/2addr v0, v2

    .line 573
    :cond_a8
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, v2, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/android/dynamicisland/island/view/Card;

    .line 574
    iget-object v6, v5, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->pulsingDot:Z

    if-nez v6, :cond_e1

    iget-object v6, v5, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v6, v6, Ldev/android/dynamicisland/island/model/IslandItem;->progressIndeterminate:Z

    if-nez v6, :cond_e1

    iget-object v6, v5, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    invoke-static {v6}, Ldev/android/dynamicisland/island/view/IslandView;->runningStopwatch(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result v6

    if-nez v6, :cond_e1

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v7, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v6, v7, :cond_df

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-boolean v5, v5, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-eqz v5, :cond_df

    goto :goto_e1

    :cond_df
    move v5, v1

    goto :goto_e2

    :cond_e1
    :goto_e1
    move v5, v4

    :goto_e2
    or-int/2addr v0, v5

    .line 576
    goto :goto_b0

    .line 577
    :cond_e4
    if-eqz v3, :cond_f3

    .line 578
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->waveform:Ldev/android/dynamicisland/island/view/Waveform;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v2}, Ldev/android/dynamicisland/island/view/IslandHost;->audio()Ldev/android/dynamicisland/island/feedback/AudioLevels;

    move-result-object v2

    invoke-virtual {v1, p1, v3, v2}, Ldev/android/dynamicisland/island/view/Waveform;->step(FLdev/android/dynamicisland/island/model/IslandItem;Ldev/android/dynamicisland/island/feedback/AudioLevels;)Z

    move-result p1

    or-int/2addr v0, p1

    .line 580
    :cond_f3
    return v0
.end method

.method public static layout(Ljava/lang/CharSequence;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;
    .registers 7

    .line 817
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x258

    if-le v0, v2, :cond_d

    .line 818
    invoke-interface {p0, v1, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    .line 820
    :cond_d
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p0, v1, v0, p1, p2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    sget-object p1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 821
    invoke-virtual {p0, p1}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 822
    invoke-virtual {p0, p3}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 823
    invoke-virtual {p0, p1}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 824
    invoke-virtual {p0, v1}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 825
    invoke-virtual {p0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p0

    .line 820
    return-object p0
.end method

.method public static now()J
    .registers 2

    .line 884
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private paint(Landroid/graphics/Canvas;)V
    .registers 3

    .line 641
    :try_start_0
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/IslandView;->paintIsland(Landroid/graphics/Canvas;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_8

    .line 643
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/IslandView;->drawHoleMarker(Landroid/graphics/Canvas;)V

    .line 644
    nop

    .line 645
    return-void

    .line 643
    :catchall_8
    move-exception v0

    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/IslandView;->drawHoleMarker(Landroid/graphics/Canvas;)V

    .line 644
    throw v0
.end method

.method private paintIsland(Landroid/graphics/Canvas;)V
    .registers 12

    .line 648
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->followFont()V

    .line 649
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    if-nez v0, :cond_a

    .line 650
    return-void

    .line 652
    :cond_a
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->surfaceFade:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v1

    mul-float/2addr v0, v1

    goto :goto_28

    :cond_22
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Scene;->visibleAlpha()F

    move-result v0

    .line 653
    :goto_28
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v2, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v1, v2, :cond_3a

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v1}, Ldev/android/dynamicisland/island/view/IslandHost;->hasMinimized()Z

    move-result v1

    if-eqz v1, :cond_3a

    const/4 v1, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v1, 0x0

    .line 654
    :goto_3b
    const v2, 0x3b449ba6    # 0.003f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_45

    if-nez v1, :cond_45

    .line 655
    return-void

    .line 657
    :cond_45
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Ldev/android/dynamicisland/island/view/Shapes;->main(Landroid/graphics/RectF;)V

    .line 658
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 659
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v2, v2, Ldev/android/dynamicisland/island/view/Scene;->surfaceFade:Z

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_5a

    move v2, v3

    goto :goto_63

    :cond_5a
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget v2, v2, Ldev/android/dynamicisland/island/view/Scene;->shade:F

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v2, v4

    sub-float v2, v3, v2

    .line 660
    :goto_63
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v4, v4, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v5, v5, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    invoke-virtual {p1, v2, v2, v4, v5}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 661
    const v2, 0x3f7eb852    # 0.995f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_8d

    .line 662
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v2, v2, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    int-to-float v7, v2

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->getHeight()I

    move-result v2

    int-to-float v8, v2

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    goto :goto_8e

    .line 661
    :cond_8d
    move-object v4, p1

    .line 664
    :goto_8e
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    invoke-virtual {p1, v4}, Ldev/android/dynamicisland/island/view/StackPainter;->drawGoo(Landroid/graphics/Canvas;)V

    .line 665
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object p1, p1, Ldev/android/dynamicisland/island/view/Springs;->press:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result p1

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->pulse:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    add-float/2addr v0, v3

    mul-float/2addr p1, v0

    .line 666
    invoke-virtual {v4}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 667
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v3, v3, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    invoke-virtual {v4, p1, p1, v2, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 668
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->pillPainter:Ldev/android/dynamicisland/island/view/PillPainter;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->pillRect:Landroid/graphics/RectF;

    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide v5

    invoke-virtual {p1, v4, v2, v5, v6}, Ldev/android/dynamicisland/island/view/PillPainter;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V

    .line 669
    invoke-virtual {v4, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 670
    invoke-virtual {v4, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 671
    return-void
.end method

.method private static runningStopwatch(Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 2

    .line 584
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->chronoMillis:Z

    if-eqz v0, :cond_c

    iget-object p0, p0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v0, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->CHRONOMETER:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne p0, v0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private step(J)V
    .registers 15

    .line 504
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->frameScheduled:Z

    .line 505
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/view/Scene;->frozenByShade()Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_10

    .line 506
    iput-wide v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->lastFrameNanos:J

    .line 507
    return-void

    .line 509
    :cond_10
    iget-wide v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->lastFrameNanos:J

    cmp-long v1, v4, v2

    if-nez v1, :cond_1a

    const v1, 0x3c088889

    goto :goto_23

    :cond_1a
    iget-wide v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->lastFrameNanos:J

    sub-long v4, p1, v4

    long-to-float v1, v4

    const v4, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v1, v4

    .line 510
    :goto_23
    iput-wide p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->lastFrameNanos:J

    .line 511
    invoke-static {}, Ldev/android/dynamicisland/island/view/IslandView;->now()J

    move-result-wide p1

    .line 512
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    invoke-virtual {v4, v1}, Ldev/android/dynamicisland/island/view/Springs;->step(F)Z

    move-result v4

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {v5}, Ldev/android/dynamicisland/island/view/ButtonPress;->animating()Z

    move-result v5

    or-int/2addr v4, v5

    .line 513
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v6, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ne v5, v6, :cond_7c

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v5, v5, Ldev/android/dynamicisland/island/view/Metrics;->holeD:F

    cmpl-float v5, v5, v9

    if-lez v5, :cond_7c

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v5}, Ldev/android/dynamicisland/island/graphics/Spring;->target()F

    move-result v5

    cmpl-float v5, v5, v9

    if-lez v5, :cond_7c

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 514
    invoke-virtual {v5}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v5

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v6}, Ldev/android/dynamicisland/island/view/Metrics;->restWidth()F

    move-result v6

    iget-object v10, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-virtual {v10, v11}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v10

    add-float/2addr v6, v10

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_7c

    .line 515
    iget-object v4, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v4, v4, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    const v5, 0x3df5c28f    # 0.12f

    invoke-virtual {v4, v9, v5, v7}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 516
    move v4, v8

    .line 518
    :cond_7c
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v5, v1, p1, p2}, Ldev/android/dynamicisland/island/view/Director;->stepCards(FJ)Z

    move-result v5

    or-int/2addr v4, v5

    .line 519
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_8b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/android/dynamicisland/island/view/Card;

    .line 520
    iget-object v6, v6, Ldev/android/dynamicisland/island/view/Card;->bridge:Ldev/android/dynamicisland/island/graphics/LiquidBridge;

    invoke-virtual {v6, p1, p2}, Ldev/android/dynamicisland/island/graphics/LiquidBridge;->animating(J)Z

    move-result v6

    or-int/2addr v4, v6

    .line 521
    goto :goto_8b

    .line 522
    :cond_9f
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Springs;->outlineFade:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->legacyAnimation()Z

    move-result v6

    if-eqz v6, :cond_b4

    iget-object v6, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v6, v6, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_bb

    goto :goto_ba

    :cond_b4
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/IslandView;->allLeaving()Z

    move-result v6

    if-eqz v6, :cond_bb

    :goto_ba
    goto :goto_bc

    :cond_bb
    move v7, v9

    :goto_bc
    invoke-virtual {v5, v7}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(F)V

    .line 523
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    const/4 v6, 0x0

    if-eqz v5, :cond_d4

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    invoke-virtual {v5, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->finished(J)Z

    move-result v5

    if-eqz v5, :cond_d4

    .line 524
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iput-object v6, v5, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 526
    :cond_d4
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v5, :cond_e8

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

    invoke-virtual {v5, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->finished(J)Z

    move-result v5

    if-eqz v5, :cond_e8

    .line 527
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iput-object v6, v5, Ldev/android/dynamicisland/island/view/Scene;->bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

    .line 529
    :cond_e8
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->mainOut:Ldev/android/dynamicisland/island/view/Layer;

    if-nez v5, :cond_f7

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->bubbleOut:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v5, :cond_f5

    goto :goto_f7

    :cond_f5
    move v5, v0

    goto :goto_f8

    :cond_f7
    :goto_f7
    move v5, v8

    :goto_f8
    or-int/2addr v4, v5

    .line 530
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v5, :cond_10b

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-virtual {v5, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->settled(J)Z

    move-result v5

    if-nez v5, :cond_10b

    move v5, v8

    goto :goto_10c

    :cond_10b
    move v5, v0

    :goto_10c
    or-int/2addr v4, v5

    .line 531
    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v5, :cond_11e

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v5, v5, Ldev/android/dynamicisland/island/view/Scene;->bubbleIn:Ldev/android/dynamicisland/island/view/Layer;

    invoke-virtual {v5, p1, p2}, Ldev/android/dynamicisland/island/view/Layer;->settled(J)Z

    move-result p1

    if-nez p1, :cond_11e

    move v0, v8

    :cond_11e
    or-int p1, v4, v0

    .line 532
    invoke-direct {p0, v1}, Ldev/android/dynamicisland/island/view/IslandView;->hasContinuousMotion(F)Z

    move-result p2

    or-int/2addr p1, p2

    .line 533
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/view/StackPainter;->placeBlurs()V

    .line 534
    iget-object p2, p0, Ldev/android/dynamicisland/island/view/IslandView;->remote:Ldev/android/dynamicisland/island/view/RemoteCards;

    invoke-virtual {p2}, Ldev/android/dynamicisland/island/view/RemoteCards;->sync()V

    .line 535
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 536
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 537
    if-eqz p1, :cond_149

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->isFullyHidden()Z

    move-result p1

    if-nez p1, :cond_149

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Scene;->frozenByShade()Z

    move-result p1

    if-nez p1, :cond_149

    .line 538
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    goto :goto_14b

    .line 540
    :cond_149
    iput-wide v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->lastFrameNanos:J

    .line 542
    :goto_14b
    return-void
.end method


# virtual methods
.method public absorb()V
    .registers 6

    .line 397
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_9

    .line 398
    return-void

    .line 400
    :cond_9
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    const v1, 0x3ea3d70a    # 0.32f

    const v2, 0x3f147ae1    # 0.58f

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->setParams(FF)Ldev/android/dynamicisland/island/graphics/Spring;

    .line 401
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0, v1, v2}, Ldev/android/dynamicisland/island/graphics/Spring;->setParams(FF)Ldev/android/dynamicisland/island/graphics/Spring;

    .line 402
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Springs;->width:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/graphics/Spring;->target()F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v2

    const v2, 0x419d1463

    mul-float/2addr v1, v2

    const v3, 0x3f051eb8    # 0.52f

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    .line 403
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->height:Ldev/android/dynamicisland/island/graphics/Spring;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v1, v4}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result v1

    mul-float/2addr v1, v2

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->impulse(F)V

    .line 404
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 405
    return-void
.end method

.method autoCollapseTask()Ljava/lang/Runnable;
    .registers 2

    .line 227
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->autoCollapseTask()Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method

.method bodies()Ldev/android/dynamicisland/island/view/BodyFactory;
    .registers 2

    .line 196
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->bodies:Ldev/android/dynamicisland/island/view/BodyFactory;

    return-object v0
.end method

.method buttonAnimating()Z
    .registers 2

    .line 785
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/ButtonPress;->animating()Z

    move-result v0

    return v0
.end method

.method buttons()Ldev/android/dynamicisland/island/view/ButtonPress;
    .registers 2

    .line 200
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    return-object v0
.end method

.method cards()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/view/Card;",
            ">;"
        }
    .end annotation

    .line 222
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    return-object v0
.end method

.method public chronoText(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;
    .registers 2

    .line 848
    invoke-static {p1}, Ldev/android/dynamicisland/island/view/TimeFormat;->chronometer(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public collapse()V
    .registers 2

    .line 434
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->collapse()V

    .line 435
    return-void
.end method

.method computeCard(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V
    .registers 4

    .line 244
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 245
    return-void
.end method

.method computeMain(Landroid/graphics/RectF;)V
    .registers 3

    .line 240
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/Shapes;->main(Landroid/graphics/RectF;)V

    .line 241
    return-void
.end method

.method public cipherOriginal_doFrame(J)V
    .registers 5

    .line 491
    :try_start_0
    invoke-direct {p0, p1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->step(J)V

    .line 492
    const/4 p1, 0x0

    iput p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->failedFrames:I
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_8

    .line 500
    nop

    .line 501
    return-void

    .line 493
    :catchall_8
    move-exception p1

    .line 494
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->lastFrameNanos:J

    .line 495
    const-string p2, "IslandView.doFrame"

    invoke-static {p2, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 496
    iget p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->failedFrames:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->failedFrames:I

    const/4 p2, 0x3

    if-gt p1, p2, :cond_1e

    .line 497
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 499
    :cond_1e
    return-void
.end method

.method public doFrame(J)V
    .locals 1

    :try_start_cipher
    invoke-virtual {p0, p1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->cipherOriginal_doFrame(J)V
    :try_end_cipher
    .catch Ljava/lang/Throwable; {:try_start_cipher .. :try_end_cipher} :catch_cipher

    return-void

    :catch_cipher
    move-exception v0
    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V
    return-void
.end method

.method public dp(F)F
    .registers 3

    .line 880
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/Metrics;->dp(F)F

    move-result p1

    return p1
.end method

.method drawCard(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Card;J)V
    .registers 12

    .line 232
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    .line 233
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v0, p2, v3}, Ldev/android/dynamicisland/island/view/Shapes;->card(Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;)V

    .line 234
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_2a

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_2a

    .line 235
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->shapes:Ldev/android/dynamicisland/island/view/Shapes;

    invoke-virtual {v1, p2}, Ldev/android/dynamicisland/island/view/Shapes;->expansion(Ldev/android/dynamicisland/island/view/Card;)F

    move-result v6

    move-object v1, p1

    move-object v2, p2

    move-wide v4, p3

    invoke-virtual/range {v0 .. v6}, Ldev/android/dynamicisland/island/view/StackPainter;->drawCard(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/view/Card;Landroid/graphics/RectF;JF)V

    .line 237
    :cond_2a
    return-void
.end method

.method public drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V
    .registers 11

    .line 706
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->icons:Ldev/android/dynamicisland/island/view/IconPainter;

    move-object p0, v0

    invoke-virtual/range {p0 .. p9}, Ldev/android/dynamicisland/island/view/IconPainter;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ZIFFFFF)V

    .line 707
    return-void
.end method

.method public drawLeading(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V
    .registers 8

    .line 702
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->icons:Ldev/android/dynamicisland/island/view/IconPainter;

    move-object p0, v0

    invoke-virtual/range {p0 .. p6}, Ldev/android/dynamicisland/island/view/IconPainter;->drawLeading(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V

    .line 703
    return-void
.end method

.method public drawLeadingMono(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V
    .registers 8

    .line 698
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->icons:Ldev/android/dynamicisland/island/view/IconPainter;

    move-object p0, v0

    invoke-virtual/range {p0 .. p6}, Ldev/android/dynamicisland/island/view/IconPainter;->drawLeadingMono(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFF)V

    .line 699
    return-void
.end method

.method public drawRing(Landroid/graphics/Canvas;FFFFIF)V
    .registers 9

    .line 718
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->icons:Ldev/android/dynamicisland/island/view/IconPainter;

    move-object p0, v0

    invoke-virtual/range {p0 .. p7}, Ldev/android/dynamicisland/island/view/IconPainter;->drawRing(Landroid/graphics/Canvas;FFFFIF)V

    .line 719
    return-void
.end method

.method public drawSegmentedBarOn(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFFF)V
    .registers 9

    .line 722
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->icons:Ldev/android/dynamicisland/island/view/IconPainter;

    move-object p0, v0

    invoke-virtual/range {p0 .. p7}, Ldev/android/dynamicisland/island/view/IconPainter;->drawSegmentedBar(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;FFFFF)V

    .line 723
    return-void
.end method

.method public drawShadeCard(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;F)V
    .registers 5

    .line 736
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0, p1, p2, p3}, Ldev/android/dynamicisland/island/view/ShadeCards;->draw(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;F)V

    .line 737
    return-void
.end method

.method public drawTime(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Paint;FFZ)V
    .registers 9

    .line 694
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->clock:Ldev/android/dynamicisland/island/view/DigitClock;

    move-object p0, v0

    invoke-virtual/range {p0 .. p7}, Ldev/android/dynamicisland/island/view/DigitClock;->draw(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Paint;FFZ)V

    .line 695
    return-void
.end method

.method public drawTrailing(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;FFFF)V
    .registers 9

    .line 714
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->icons:Ldev/android/dynamicisland/island/view/IconPainter;

    move-object p0, v0

    invoke-virtual/range {p0 .. p7}, Ldev/android/dynamicisland/island/view/IconPainter;->drawTrailing(Landroid/graphics/Canvas;Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;FFFF)V

    .line 715
    return-void
.end method

.method public fadePillBlobNow()V
    .registers 2

    .line 442
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->fadePillBlobNow()V

    .line 443
    return-void
.end method

.method followFont()V
    .registers 7

    .line 675
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Paints;->followSystemFont()Z

    move-result v0

    if-nez v0, :cond_9

    .line 676
    return-void

    .line 678
    :cond_9
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/ShadeCards;->forget()V

    .line 680
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/view/Card;

    .line 681
    iget-object v2, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    instance-of v2, v2, Ldev/android/dynamicisland/island/view/card/RemoteBody;

    if-eqz v2, :cond_29

    .line 682
    goto :goto_16

    .line 685
    :cond_29
    :try_start_29
    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->bodies:Ldev/android/dynamicisland/island/view/BodyFactory;

    iget-object v3, v1, Ldev/android/dynamicisland/island/view/Card;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    iget-object v4, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;

    iget v4, v4, Ldev/android/dynamicisland/island/view/card/CardBody;->w:F

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Ldev/android/dynamicisland/island/view/BodyFactory;->create(Ldev/android/dynamicisland/island/model/IslandItem;FZ)Ldev/android/dynamicisland/island/view/card/CardBody;

    move-result-object v2

    iput-object v2, v1, Ldev/android/dynamicisland/island/view/Card;->body:Ldev/android/dynamicisland/island/view/card/CardBody;
    :try_end_38
    .catchall {:try_start_29 .. :try_end_38} :catchall_39

    .line 688
    goto :goto_3f

    .line 686
    :catchall_39
    move-exception v1

    .line 687
    const-string v2, "IslandView.relayoutFonts"

    invoke-static {v2, v1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 689
    :goto_3f
    goto :goto_16

    .line 690
    :cond_40
    return-void
.end method

.method public getCoverageBounds(Landroid/graphics/RectF;)V
    .registers 3

    .line 474
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->footprint:Ldev/android/dynamicisland/island/view/Footprint;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/Footprint;->coverage(Landroid/graphics/RectF;)V

    .line 475
    return-void
.end method

.method public getRestingPillBounds(Landroid/graphics/RectF;)V
    .registers 3

    .line 478
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->footprint:Ldev/android/dynamicisland/island/view/Footprint;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/Footprint;->restingPill(Landroid/graphics/RectF;)V

    .line 479
    return-void
.end method

.method public getTouchRegion(Landroid/graphics/Region;)V
    .registers 3

    .line 483
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->footprint:Ldev/android/dynamicisland/island/view/Footprint;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/Footprint;->touchRegion(Landroid/graphics/Region;)V

    .line 484
    return-void
.end method

.method public isExpanded()Z
    .registers 3

    .line 417
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public isFullyHidden()Z
    .registers 6

    .line 449
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_18

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v0}, Ldev/android/dynamicisland/island/view/IslandHost;->hasMinimized()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->suppressed:Z

    if-nez v0, :cond_18

    .line 450
    return v2

    .line 452
    :cond_18
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->HIDDEN:Ldev/android/dynamicisland/island/view/Mode;

    const v3, 0x3a83126f    # 0.001f

    const/4 v4, 0x1

    if-ne v0, v1, :cond_46

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->isAtRest()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->visibility:Ldev/android/dynamicisland/island/graphics/Spring;

    .line 453
    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_46

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_46

    move v0, v4

    goto :goto_47

    :cond_46
    move v0, v2

    .line 454
    :goto_47
    if-eqz v0, :cond_4a

    .line 455
    return v4

    .line 457
    :cond_4a
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->suppressed:Z

    if-eqz v0, :cond_68

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->isAtRest()Z

    move-result v0

    if-eqz v0, :cond_68

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/graphics/Spring;->value()F

    move-result v0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_68

    move v0, v4

    goto :goto_69

    :cond_68
    move v0, v2

    .line 458
    :goto_69
    if-nez v0, :cond_75

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Scene;->shadeAlpha()F

    move-result v0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_76

    :cond_75
    move v2, v4

    :cond_76
    return v2
.end method

.method public isPeekOpen()Z
    .registers 3

    .line 422
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->peekOpen:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public isSuppressedNow()Z
    .registers 2

    .line 357
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->suppressed:Z

    return v0
.end method

.method public mediaArtistPaint()Landroid/text/TextPaint;
    .registers 2

    .line 811
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Paints;->mediaArtist()Landroid/text/TextPaint;

    move-result-object v0

    return-object v0
.end method

.method public mediaFx(Ldev/android/dynamicisland/island/model/IslandItem;)Ldev/android/dynamicisland/island/view/media/MediaFx;
    .registers 3

    .line 726
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/MediaFxCache;->obtain(Ldev/android/dynamicisland/island/model/IslandItem;)Ldev/android/dynamicisland/island/view/media/MediaFx;

    move-result-object p1

    return-object p1
.end method

.method public mediaTitlePaint()Landroid/text/TextPaint;
    .registers 2

    .line 807
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->paints:Ldev/android/dynamicisland/island/view/Paints;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Paints;->mediaTitle()Landroid/text/TextPaint;

    move-result-object v0

    return-object v0
.end method

.method public needsAudio()Z
    .registers 5

    .line 466
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->COMPACT:Ldev/android/dynamicisland/island/view/Mode;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_31

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    if-eqz v0, :cond_31

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Scene;->visibleAlpha()F

    move-result v0

    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1d

    goto :goto_31

    .line 469
    :cond_1d
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mainIn:Ldev/android/dynamicisland/island/view/Layer;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Layer;->content:Ldev/android/dynamicisland/island/view/Content;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Content;->item:Ldev/android/dynamicisland/island/model/IslandItem;

    .line 470
    iget-object v1, v0, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    sget-object v3, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->WAVEFORM:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    if-ne v1, v3, :cond_30

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    if-eqz v0, :cond_30

    const/4 v2, 0x1

    :cond_30
    return v2

    .line 467
    :cond_31
    :goto_31
    return v2
.end method

.method notifyHost()V
    .registers 2

    .line 204
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    invoke-interface {v0}, Ldev/android/dynamicisland/island/view/IslandHost;->onIslandFrame()V

    .line 205
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 614
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 615
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleTick()V

    .line 616
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 617
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 621
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 622
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 623
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->frameScheduled:Z

    .line 624
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->lastFrameNanos:J

    .line 625
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->ticker:Ldev/android/dynamicisland/island/view/SecondTicker;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/SecondTicker;->cancel()V

    .line 626
    return-void
.end method

.method protected cipherOriginal_onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 633
    :try_start_0
    invoke-direct {p0, p1}, Ldev/android/dynamicisland/island/view/IslandView;->paint(Landroid/graphics/Canvas;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 636
    goto :goto_a

    .line 634
    :catchall_4
    move-exception p1

    .line 635
    const-string v0, "IslandView.onDraw"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 637
    :goto_a
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    :try_start_cipher
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/IslandView;->cipherOriginal_onDraw(Landroid/graphics/Canvas;)V
    :try_end_cipher
    .catch Ljava/lang/Throwable; {:try_start_cipher .. :try_end_cipher} :catch_cipher

    return-void

    :catch_cipher
    move-exception v0
    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V
    return-void
.end method

.method public onSecondTick()V
    .registers 2

    .line 588
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->ticker:Ldev/android/dynamicisland/island/view/SecondTicker;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/SecondTicker;->onTick()V

    .line 589
    return-void
.end method

.method public cipherOriginal_onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 797
    :try_start_0
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->touch:Ldev/android/dynamicisland/island/view/TouchController;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/TouchController;->handle(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return p1

    .line 798
    :catchall_7
    move-exception p1

    .line 799
    const-string v0, "IslandView.onTouchEvent"

    invoke-static {v0, p1}, Ldev/android/dynamicisland/xposed/XLog;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 800
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    :try_start_cipher
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/IslandView;->cipherOriginal_onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    :try_end_cipher
    .catch Ljava/lang/Throwable; {:try_start_cipher .. :try_end_cipher} :catch_cipher

    return v0

    :catch_cipher
    move-exception v0
    invoke-static {v0}, Ldev/android/dynamicisland/island/NativeBridge;->fail(Ljava/lang/Throwable;)V
    const/4 v0, 0x0
    return v0
.end method

.method public peek(Ldev/android/dynamicisland/island/model/IslandItem;J)Z
    .registers 5

    .line 409
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Metrics;->screenW:I

    if-eqz v0, :cond_16

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->suppressed:Z

    if-nez v0, :cond_16

    if-nez p1, :cond_f

    goto :goto_16

    .line 412
    :cond_f
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0, p1, p2, p3}, Ldev/android/dynamicisland/island/view/Director;->peek(Ldev/android/dynamicisland/island/model/IslandItem;J)V

    .line 413
    const/4 p1, 0x1

    return p1

    .line 410
    :cond_16
    :goto_16
    const/4 p1, 0x0

    return p1
.end method

.method public performHapticFeedback(I)Z
    .registers 3

    .line 594
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->haptics()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-super {p0, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method public performHapticFeedback(II)Z
    .registers 4

    .line 599
    invoke-static {}, Ldev/android/dynamicisland/settings/ModuleSettings;->haptics()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-super {p0, p1, p2}, Landroid/view/View;->performHapticFeedback(II)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method public pressOf(Ldev/android/dynamicisland/island/view/card/Btn;Ldev/android/dynamicisland/island/model/IslandItem;)F
    .registers 4

    .line 789
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/ButtonPress;->of(Ldev/android/dynamicisland/island/view/card/Btn;Ldev/android/dynamicisland/island/model/IslandItem;)F

    move-result p1

    return p1
.end method

.method public regrowPillNow()V
    .registers 2

    .line 438
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->regrowPillNow()V

    .line 439
    return-void
.end method

.method public remoteViewFor(Ldev/android/dynamicisland/island/model/IslandItem;)Landroid/view/View;
    .registers 3

    .line 259
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->remote:Ldev/android/dynamicisland/island/view/RemoteCards;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/RemoteCards;->viewFor(Ldev/android/dynamicisland/island/model/IslandItem;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public reveal()V
    .registers 3

    .line 361
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->suppressed:Z

    if-eqz v0, :cond_7

    .line 362
    return-void

    .line 364
    :cond_7
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->snapTo(F)V

    .line 365
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->primary:Ldev/android/dynamicisland/island/model/IslandItem;

    if-eqz v0, :cond_23

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-eq v0, v1, :cond_23

    .line 366
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Director;->reveal()V

    .line 368
    :cond_23
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 369
    return-void
.end method

.method scheduleFrame()V
    .registers 2

    .line 212
    iget-boolean v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->frameScheduled:Z

    if-nez v0, :cond_c

    .line 213
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->frameScheduled:Z

    .line 214
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->choreographer:Landroid/view/Choreographer;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 216
    :cond_c
    return-void
.end method

.method scheduleTick()V
    .registers 2

    .line 208
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->ticker:Ldev/android/dynamicisland/island/view/SecondTicker;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/SecondTicker;->schedule()V

    .line 209
    return-void
.end method

.method public setBlurSink(Ldev/android/dynamicisland/island/view/BlurSink;)V
    .registers 4

    .line 250
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iput-object p1, v0, Ldev/android/dynamicisland/island/view/Scene;->blur:Ldev/android/dynamicisland/island/view/BlurSink;

    .line 251
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->stackPainter:Ldev/android/dynamicisland/island/view/StackPainter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ldev/android/dynamicisland/island/view/IslandView$0;

    invoke-direct {v1, v0}, Ldev/android/dynamicisland/island/view/IslandView$0;-><init>(Ldev/android/dynamicisland/island/view/StackPainter;)V

    invoke-interface {p1, v1}, Ldev/android/dynamicisland/island/view/BlurSink;->setPainter(Ldev/android/dynamicisland/island/view/CardPainter;)V

    .line 252
    return-void
.end method

.method public setGeometry(IFFFZ)V
    .registers 12

    .line 271
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Ldev/android/dynamicisland/island/view/Metrics;->update(IFFFZ)Z

    move-result p1

    if-nez p1, :cond_e

    .line 272
    return-void

    .line 274
    :cond_e
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/IslandView;->afterMetricsChanged()V

    .line 275
    return-void
.end method

.method public setHeld(Z)V
    .registers 3

    .line 427
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iput-boolean p1, v0, Ldev/android/dynamicisland/island/view/Scene;->held:Z

    .line 428
    if-eqz p1, :cond_b

    .line 429
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Director;->cancelAutoCollapse()V

    .line 431
    :cond_b
    return-void
.end method

.method public setHoleMarker(FFF)V
    .registers 5

    .line 299
    iget v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_13

    iget v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerY:F

    cmpl-float v0, v0, p2

    if-nez v0, :cond_13

    iget v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerD:F

    cmpl-float v0, v0, p3

    if-nez v0, :cond_13

    .line 300
    return-void

    .line 302
    :cond_13
    iput p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerX:F

    .line 303
    iput p2, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerY:F

    .line 304
    iput p3, p0, Ldev/android/dynamicisland/island/view/IslandView;->markerD:F

    .line 305
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->invalidate()V

    .line 306
    return-void
.end method

.method public setItems(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 323
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ldev/android/dynamicisland/island/view/IslandView;->setItems(Ljava/util/List;I)V

    .line 324
    return-void
.end method

.method public setItems(Ljava/util/List;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;I)V"
        }
    .end annotation

    .line 341
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->director:Ldev/android/dynamicisland/island/view/Director;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/Director;->update(Ljava/util/List;I)V

    .line 342
    return-void
.end method

.method public setItems(Ljava/util/List;ILjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;I",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/model/IslandItem;",
            ">;)V"
        }
    .end annotation

    .line 327
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->minimized:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 328
    if-eqz p3, :cond_10

    .line 329
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->minimized:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 331
    :cond_10
    invoke-virtual {p0, p1, p2}, Ldev/android/dynamicisland/island/view/IslandView;->setItems(Ljava/util/List;I)V

    .line 332
    return-void
.end method

.method public setPillSize(III)V
    .registers 5

    .line 265
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    invoke-virtual {v0, p1, p2, p3}, Ldev/android/dynamicisland/island/view/Metrics;->applySize(III)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 266
    invoke-direct {p0}, Ldev/android/dynamicisland/island/view/IslandView;->afterMetricsChanged()V

    .line 268
    :cond_b
    return-void
.end method

.method public setRemoteLayer(Landroid/view/ViewGroup;)V
    .registers 3

    .line 255
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->remote:Ldev/android/dynamicisland/island/view/RemoteCards;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/RemoteCards;->setLayer(Landroid/view/ViewGroup;)V

    .line 256
    return-void
.end method

.method public setShadeFraction(F)V
    .registers 8

    .line 373
    invoke-static {p1}, Ldev/android/dynamicisland/island/view/IslandView;->clamp01(F)F

    move-result p1

    .line 374
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget v0, v0, Ldev/android/dynamicisland/island/view/Scene;->shade:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3a83126f    # 0.001f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_16

    .line 375
    return-void

    .line 377
    :cond_16
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Scene;->shadePulled()Z

    move-result v0

    .line 378
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iput p1, v1, Ldev/android/dynamicisland/island/view/Scene;->shade:F

    .line 379
    const v1, 0x3d23d70a    # 0.04f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_32

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v1, v1, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v2, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v1, v2, :cond_32

    .line 380
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->collapse()V

    .line 382
    :cond_32
    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v2, p0, Ldev/android/dynamicisland/island/view/IslandView;->host:Ldev/android/dynamicisland/island/view/IslandHost;

    iget-object v3, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v3}, Ldev/android/dynamicisland/island/view/Scene;->shadeAlpha()F

    move-result v3

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr p1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, p1

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget p1, p1, Ldev/android/dynamicisland/island/view/Metrics;->cx:F

    iget-object v5, p0, Ldev/android/dynamicisland/island/view/IslandView;->metrics:Ldev/android/dynamicisland/island/view/Metrics;

    iget v5, v5, Ldev/android/dynamicisland/island/view/Metrics;->cy:F

    invoke-interface {v2, v3, v4, p1, v5}, Ldev/android/dynamicisland/island/view/IslandHost;->onShadeFade(FFFF)Z

    move-result p1

    iput-boolean p1, v1, Ldev/android/dynamicisland/island/view/Scene;->surfaceFade:Z

    .line 383
    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean p1, p1, Ldev/android/dynamicisland/island/view/Scene;->surfaceFade:Z

    if-eqz p1, :cond_60

    if-eqz v0, :cond_63

    iget-object p1, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/view/Scene;->shadePulled()Z

    move-result p1

    if-nez p1, :cond_63

    .line 384
    :cond_60
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 386
    :cond_63
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->notifyHost()V

    .line 387
    return-void
.end method

.method public setSuppressed(Z)V
    .registers 5

    .line 345
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-boolean v0, v0, Ldev/android/dynamicisland/island/view/Scene;->suppressed:Z

    if-ne v0, p1, :cond_7

    .line 346
    return-void

    .line 348
    :cond_7
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iput-boolean p1, v0, Ldev/android/dynamicisland/island/view/Scene;->suppressed:Z

    .line 349
    if-eqz p1, :cond_18

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Scene;->mode:Ldev/android/dynamicisland/island/view/Mode;

    sget-object v1, Ldev/android/dynamicisland/island/view/Mode;->EXPANDED:Ldev/android/dynamicisland/island/view/Mode;

    if-ne v0, v1, :cond_18

    .line 350
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->collapse()V

    .line 352
    :cond_18
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->springs:Ldev/android/dynamicisland/island/view/Springs;

    iget-object v0, v0, Ldev/android/dynamicisland/island/view/Springs;->suppress:Ldev/android/dynamicisland/island/graphics/Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_22

    const/4 v2, 0x0

    goto :goto_23

    :cond_22
    move v2, v1

    :goto_23
    if-eqz p1, :cond_29

    const p1, 0x3e3851ec    # 0.18f

    goto :goto_2c

    :cond_29
    const p1, 0x3ea3d70a    # 0.32f

    :goto_2c
    invoke-virtual {v0, v2, p1, v1}, Ldev/android/dynamicisland/island/graphics/Spring;->animateTo(FFF)V

    .line 353
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/view/IslandView;->scheduleFrame()V

    .line 354
    return-void
.end method

.method public shadeButtonAnimating()Z
    .registers 2

    .line 756
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/ButtonPress;->animating()Z

    move-result v0

    return v0
.end method

.method public shadeButtonDown(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z
    .registers 6

    .line 748
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/view/ShadeCards;->buttonDown(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z

    move-result p1

    return p1
.end method

.method public shadeButtonUp()V
    .registers 2

    .line 752
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/ButtonPress;->release()V

    .line 753
    return-void
.end method

.method public shadeCardHasButton(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z
    .registers 6

    .line 740
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/view/ShadeCards;->hasButtonAt(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z

    move-result p1

    return p1
.end method

.method public shadeCardHeight(Ldev/android/dynamicisland/island/model/IslandItem;F)F
    .registers 4

    .line 732
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/ShadeCards;->heightOf(Ldev/android/dynamicisland/island/model/IslandItem;F)F

    move-result p1

    return p1
.end method

.method public shadeCardTap(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z
    .registers 6

    .line 744
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/view/ShadeCards;->tap(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z

    move-result p1

    return p1
.end method

.method public shadeMediaAnimating(Ldev/android/dynamicisland/island/model/IslandItem;)Z
    .registers 4

    .line 778
    const/4 v0, 0x0

    if-eqz p1, :cond_16

    iget-boolean v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->isMedia:Z

    if-nez v1, :cond_8

    goto :goto_16

    .line 781
    :cond_8
    iget-boolean v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->playing:Z

    if-nez v1, :cond_14

    iget-object v1, p0, Ldev/android/dynamicisland/island/view/IslandView;->mediaFx:Ldev/android/dynamicisland/island/view/MediaFxCache;

    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/view/MediaFxCache;->animating(Ldev/android/dynamicisland/island/model/IslandItem;)Z

    move-result p1

    if-eqz p1, :cond_15

    :cond_14
    const/4 v0, 0x1

    :cond_15
    return v0

    .line 779
    :cond_16
    :goto_16
    return v0
.end method

.method public shadeMediaSeekEnd(Z)V
    .registers 3

    .line 768
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/ShadeCards;->seekEnd(Z)V

    .line 769
    return-void
.end method

.method public shadeMediaSeekMove(F)V
    .registers 3

    .line 764
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0, p1}, Ldev/android/dynamicisland/island/view/ShadeCards;->seekMove(F)V

    .line 765
    return-void
.end method

.method public shadeMediaSeekStart(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z
    .registers 6

    .line 760
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->shadeCards:Ldev/android/dynamicisland/island/view/ShadeCards;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/android/dynamicisland/island/view/ShadeCards;->seekStart(Ldev/android/dynamicisland/island/model/IslandItem;FFF)Z

    move-result p1

    return p1
.end method

.method public shadePulled()Z
    .registers 2

    .line 390
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Scene;->shadePulled()Z

    move-result v0

    return v0
.end method

.method public shadeRolling()Z
    .registers 2

    .line 773
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->clock:Ldev/android/dynamicisland/island/view/DigitClock;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/DigitClock;->rolling()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->buttons:Ldev/android/dynamicisland/island/view/ButtonPress;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/ButtonPress;->animating()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method public trailingString(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;
    .registers 4

    .line 836
    sget-object v0, Ldev/android/dynamicisland/island/view/IslandView$1;->$SwitchMap$dev$android$dynamicisland$island$model$IslandItem$Trailing:[I

    iget-object v1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailing:Ldev/android/dynamicisland/island/model/IslandItem$Trailing;

    invoke-virtual {v1}, Ldev/android/dynamicisland/island/model/IslandItem$Trailing;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_20

    .line 842
    return-object v1

    .line 840
    :pswitch_f
    invoke-virtual {p0, p1}, Ldev/android/dynamicisland/island/view/IslandView;->chronoText(Ldev/android/dynamicisland/island/model/IslandItem;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 838
    :pswitch_14
    iget-object v0, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    if-nez v0, :cond_19

    goto :goto_1f

    :cond_19
    iget-object p1, p1, Ldev/android/dynamicisland/island/model/IslandItem;->trailingText:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1f
    return-object v1

    :pswitch_data_20
    .packed-switch 0x1
        :pswitch_14
        :pswitch_f
    .end packed-switch
.end method

.method public trailingWidth(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;)F
    .registers 4

    .line 710
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->icons:Ldev/android/dynamicisland/island/view/IconPainter;

    invoke-virtual {v0, p1, p2}, Ldev/android/dynamicisland/island/view/IconPainter;->trailingWidth(Ldev/android/dynamicisland/island/model/IslandItem;Ljava/lang/String;)F

    move-result p1

    return p1
.end method

.method public visibleAlpha()F
    .registers 2

    .line 462
    iget-object v0, p0, Ldev/android/dynamicisland/island/view/IslandView;->scene:Ldev/android/dynamicisland/island/view/Scene;

    invoke-virtual {v0}, Ldev/android/dynamicisland/island/view/Scene;->visibleAlpha()F

    move-result v0

    return v0
.end method
