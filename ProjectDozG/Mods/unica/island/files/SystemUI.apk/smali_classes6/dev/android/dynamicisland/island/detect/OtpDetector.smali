.class public final Ldev/android/dynamicisland/island/detect/OtpDetector;
.super Ljava/lang/Object;
.source "OtpDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;,
        Ldev/android/dynamicisland/island/detect/OtpDetector$Match;
    }
.end annotation


# static fields
.field private static final ADDRESS:Ljava/util/regex/Pattern;

.field private static final AD_MARKER:Ljava/util/regex/Pattern;

.field private static final CLOSENESS_RANGE:I = 0xdc

.field private static final CODE_PATTERNS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field private static final DATE:Ljava/util/regex/Pattern;

.field private static final INTRODUCED_BONUS:I = 0x190

.field private static final KO_TRIGGER_PHRASES:Ljava/lang/String; = "\uc778\uc99d\\s*\ubc88\ud638|\uc778\uc99d\\s*\ucf54\ub4dc|\ud655\uc778\\s*\ucf54\ub4dc|\ubcf4\uc548\\s*\ucf54\ub4dc|\uc77c\ud68c\uc6a9\\s*\ube44\ubc00\ubc88\ud638|\uc778\uc99d\\s*\ube44\ubc00\ubc88\ud638"

.field private static final KO_WORD_START:Ljava/lang/String; = "(?<![\uac00-\ud7a3a-zA-Z0-9])"

.field private static final LONG_TEXT:I = 0x1f4

.field private static final LONG_TEXT_REACH:I = 0x3c

.field private static final LOOSE_TRIGGER:Ljava/util/regex/Pattern;

.field private static final MAX_DIGITS:I = 0x8

.field private static final MAX_EXTRA_MATCHES:I = 0x18

.field private static final MAX_TRIGGER_DISTANCE:I = 0x28

.field private static final MIN_DIGITS:I = 0x4

.field private static final MONEY:Ljava/util/regex/Pattern;

.field private static final MONEY_PREFIX:Ljava/util/regex/Pattern;

.field private static final MONEY_SUFFIX:Ljava/util/regex/Pattern;

.field private static final NOT_A_CODE_KIND:Ljava/lang/String; = "(?<!postal )(?<!zip )(?<!area )(?<!country )(?<!promo )(?<!coupon )(?<!discount )(?<!referral )(?<!invite )(?<!tracking )(?<!error )(?<!status )(?<!\uc6b0\ud3b8 )(?<!\ucfe0\ud3f0 )(?<!\ud560\uc778 )(?<!\ucd94\ucc9c\uc778 )(?<!\ucd08\ub300 )(?<!\ud504\ub85c\ubaa8\uc158 )"

.field private static final ORDER_HINTS:[Ljava/lang/String;

.field private static final PHONE_MARKER:Ljava/util/regex/Pattern;

.field private static final PHONE_SHAPE:Ljava/util/regex/Pattern;

.field private static final PREFERRED_LENGTH:I = 0x8

.field private static final SEPARATED_BONUS:I = 0xc

.field private static final SHORTER_CODE_BONUS:I = 0x3

.field private static final STRONG_TRIGGERS:[Ljava/lang/String;

.field private static final TRIGGER_WORDS:Ljava/lang/String; = "(?:(?<!postal )(?<!zip )(?<!area )(?<!country )(?<!promo )(?<!coupon )(?<!discount )(?<!referral )(?<!invite )(?<!tracking )(?<!error )(?<!status )(?<!\uc6b0\ud3b8 )(?<!\ucfe0\ud3f0 )(?<!\ud560\uc778 )(?<!\ucd94\ucc9c\uc778 )(?<!\ucd08\ub300 )(?<!\ud504\ub85c\ubaa8\uc158 )\\bcode\\b|\\botp\\b|\\bpasscode\\b|\\bpassword\\b|\\bpin\\b|(?<![\uac00-\ud7a3a-zA-Z0-9])\ucf54\ub4dc|(?<![\uac00-\ud7a3a-zA-Z0-9])\ubc88\ud638|(?<![\uac00-\ud7a3a-zA-Z0-9])\ube44\ubc00\ubc88\ud638|\u9a8c\u8bc1\u7801|\u9a57\u8b49\u78bc|\u5bc6\u7801|\u5bc6\u78bc)"


# direct methods
.method static constructor <clinit>()V
    .registers 47

    .line 44
    const-string v45, "\ucf54\ub4dc\ub97c \uc785\ub825"

    const-string v46, "\uc778\uc99d \uc808\ucc28"

    const-string v1, "\uc778\uc99d\ubc88\ud638"

    const-string v2, "\uc778\uc99d \ubc88\ud638"

    const-string v3, "\uc778\uc99d\ucf54\ub4dc"

    const-string v4, "\uc778\uc99d \ucf54\ub4dc"

    const-string v5, "\ud655\uc778\ucf54\ub4dc"

    const-string v6, "\ud655\uc778 \ucf54\ub4dc"

    const-string v7, "\ubcf4\uc548\ucf54\ub4dc"

    const-string v8, "\ubcf4\uc548 \ucf54\ub4dc"

    const-string v9, "\uc77c\ud68c\uc6a9 \ube44\ubc00\ubc88\ud638"

    const-string v10, "\uc77c\ud68c\uc6a9\ube44\ubc00\ubc88\ud638"

    const-string v11, "\uc778\uc99d \ube44\ubc00\ubc88\ud638"

    const-string v12, "\ubcf8\uc778\ud655\uc778"

    const-string v13, "otp"

    const-string v14, "one-time password"

    const-string v15, "one time password"

    const-string v16, "verification"

    const-string v17, "verification code"

    const-string v18, "verify code"

    const-string v19, "code verification"

    const-string v20, "confirmation code"

    const-string v21, "confirm code"

    const-string v22, "authentication code"

    const-string v23, "authorization code"

    const-string v24, "security code"

    const-string v25, "sign in code"

    const-string v26, "signin code"

    const-string v27, "login verification code"

    const-string v28, "login code"

    const-string v29, "account code"

    const-string v30, "payment code"

    const-string v31, "passcode"

    const-string v32, "password"

    const-string v33, "2fa"

    const-string v34, "auth code"

    const-string v35, "sms code"

    const-string v36, "\u9a8c\u8bc1\u7801"

    const-string v37, "\u9a57\u8b49\u78bc"

    const-string v38, "\u52a8\u6001\u5bc6\u7801"

    const-string v39, "\u52d5\u614b\u5bc6\u78bc"

    const-string v40, "\u5b89\u5168\u7801"

    const-string v41, "\u5b89\u5168\u78bc"

    const-string v42, "validation code"

    const-string v43, "\uc778\uc99d\uae30"

    const-string v44, "\uc2b9\uc778\ud558\ub824\uba74"

    filled-new-array/range {v1 .. v46}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->STRONG_TRIGGERS:[Ljava/lang/String;

    .line 65
    nop

    .line 67
    const-string v0, "(?:(?<!postal )(?<!zip )(?<!area )(?<!country )(?<!promo )(?<!coupon )(?<!discount )(?<!referral )(?<!invite )(?<!tracking )(?<!error )(?<!status )(?<!\uc6b0\ud3b8 )(?<!\ucfe0\ud3f0 )(?<!\ud560\uc778 )(?<!\ucd94\ucc9c\uc778 )(?<!\ucd08\ub300 )(?<!\ud504\ub85c\ubaa8\uc158 )\\bcode\\b|\\botp\\b|\\bpasscode\\b|\\bpassword\\b|\\bpin\\b|(?<![\uac00-\ud7a3a-zA-Z0-9])\ucf54\ub4dc|(?<![\uac00-\ud7a3a-zA-Z0-9])\ubc88\ud638|(?<![\uac00-\ud7a3a-zA-Z0-9])\ube44\ubc00\ubc88\ud638|\u9a8c\u8bc1\u7801|\u9a57\u8b49\u78bc|\u5bc6\u7801|\u5bc6\u78bc)[^\\d\\n#]{0,12}?\\d(?:[\\s-]?\\d){3,7}(?![\\d*_])"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->LOOSE_TRIGGER:Ljava/util/regex/Pattern;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    .line 72
    sget-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    const-string v2, "(?:(?:(?<!postal )(?<!zip )(?<!area )(?<!country )(?<!promo )(?<!coupon )(?<!discount )(?<!referral )(?<!invite )(?<!tracking )(?<!error )(?<!status )(?<!\uc6b0\ud3b8 )(?<!\ucfe0\ud3f0 )(?<!\ud560\uc778 )(?<!\ucd94\ucc9c\uc778 )(?<!\ucd08\ub300 )(?<!\ud504\ub85c\ubaa8\uc158 )\\bcode\\b|\\botp\\b|\\bpasscode\\b|\\bpassword\\b|\\bpin\\b|(?<![\uac00-\ud7a3a-zA-Z0-9])\ucf54\ub4dc|(?<![\uac00-\ud7a3a-zA-Z0-9])\ubc88\ud638|(?<![\uac00-\ud7a3a-zA-Z0-9])\ube44\ubc00\ubc88\ud638|\u9a8c\u8bc1\u7801|\u9a57\u8b49\u78bc|\u5bc6\u7801|\u5bc6\u78bc)|\uc778\uc99d\\s*\ubc88\ud638|\uc778\uc99d\\s*\ucf54\ub4dc|\ud655\uc778\\s*\ucf54\ub4dc|\ubcf4\uc548\\s*\ucf54\ub4dc|\uc77c\ud68c\uc6a9\\s*\ube44\ubc00\ubc88\ud638|\uc778\uc99d\\s*\ube44\ubc00\ubc88\ud638)[^\\d\\n|]{0,80}(\\d(?:[\\s-]?\\d){3,7})(?!\\d)"

    invoke-static {v2, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    sget-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    const-string v2, "(?<![^\\s\\[(<{\"\'\u300c\u300e:>])(\\d{4,8})(?!\\d)"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    sget-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    const-string v2, "(?<![^\\s\\[(<{\"\'\u300c\u300e:>])(\\d(?:[\\s-]?\\d){3,7})(?!\\d)"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    sget-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    const-string v2, "(?<!\\S)([A-Z0-9]{4,8})(?!\\w)"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    sget-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    const-string v2, "(?<![A-Za-z0-9])[A-Za-z]{1,3}-(\\d{4,8})(?!\\d)"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    const-string v0, "(\u20bd|\\$|\u20ac|\uffe5|\u00a5|\u20a9|\ub8e8\ube14|\ub2ec\ub7ec|\uc720\ub85c|\\b(?:rub|usd|eur|price|total|amount)\\b|(?<=\\d)\\s*\uc6d0|[\ub9cc\ucc9c]\\s*\uc6d0|\uae08\uc561|\uc794\uc561|(?<![\uac00-\ud7a3])\ucd9c\uae08|(?<![\uac00-\ud7a3])\uc785\uae08|(?<![\uac00-\ud7a3])\uc774\uccb4)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->MONEY:Ljava/util/regex/Pattern;

    .line 85
    const-string v0, "^(?:\uc6d0|\u20a9|\ub2ec\ub7ec|\\$|\u20ac|usd|krw|won)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->MONEY_SUFFIX:Ljava/util/regex/Pattern;

    .line 86
    const-string v0, "(?:\u20a9|\\$|\u20ac|\uffe5|\u00a5|usd|krw)\\s?$"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->MONEY_PREFIX:Ljava/util/regex/Pattern;

    .line 87
    const-string v0, "(?:19|20)\\d{2}[-./]\\d{1,2}[-./]\\d{1,2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->DATE:Ljava/util/regex/Pattern;

    .line 88
    const-string v0, "(?:0\\d{1,2}|1[5-8]\\d{2})-\\d{3,4}(?:-\\d{4})?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->PHONE_SHAPE:Ljava/util/regex/Pattern;

    .line 89
    const-string v11, "transaction"

    const-string v12, "tracking"

    const-string v2, "\uc8fc\ubb38"

    const-string v3, "\ubc30\ub2ec"

    const-string v4, "order"

    const-string v5, "delivery"

    const-string v6, "\uc601\uc218\uc99d"

    const-string v7, "receipt"

    const-string v8, "invoice"

    const-string v9, "\uccad\uad6c\uc11c"

    const-string v10, "\uac70\ub798 id"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->ORDER_HINTS:[Ljava/lang/String;

    .line 91
    const-string v0, "(?:\\b(?:street|suite|avenue|road|zip|postal|floor|apt)\\b|\uacc4\uc88c|\uce74\ub4dc\ubc88\ud638|\uc6b0\ud3b8\ubc88\ud638|\uc8fc\uc18c)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->ADDRESS:Ljava/util/regex/Pattern;

    .line 93
    const-string v0, "(?:phone|mobile|telephone|tel\\.?|call|whatsapp|\uc804\ud654|\ud734\ub300\ud3f0|\ud578\ub4dc\ud3f0|\uc5f0\ub77d|\uace0\uac1d\uc13c\ud130|\ub300\ud45c\ubc88\ud638|\ucf5c\uc13c\ud130|\ubb38\uc758|\u260e)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->PHONE_MARKER:Ljava/util/regex/Pattern;

    .line 96
    const-string v0, "[(\\[]\\s*\uad11\uace0\\s*[)\\]]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->AD_MARKER:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method private static addTriggerRanges(Ljava/lang/String;[Ljava/lang/String;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[I>;)V"
        }
    .end annotation

    .line 258
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_27

    aget-object v2, p1, v1

    .line 259
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 260
    :goto_a
    if-ltz v3, :cond_24

    .line 261
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    add-int/lit8 v4, v4, -0x1

    filled-new-array {v3, v4}, [I

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 262
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    goto :goto_a

    .line 258
    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 265
    :cond_27
    return-void
.end method

.method private static around(Ljava/lang/String;III)Ljava/lang/String;
    .registers 5

    .line 359
    const/4 v0, 0x0

    sub-int/2addr p1, p3

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr p2, p3

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static asciiAlnum(C)Z
    .registers 2

    .line 375
    const/16 v0, 0x30

    if-lt p0, v0, :cond_8

    const/16 v0, 0x39

    if-le p0, v0, :cond_18

    :cond_8
    const/16 v0, 0x61

    if-lt p0, v0, :cond_10

    const/16 v0, 0x7a

    if-le p0, v0, :cond_18

    :cond_10
    const/16 v0, 0x41

    if-lt p0, v0, :cond_1a

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_1a

    :cond_18
    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method private static attachedMoney(Ljava/lang/String;II)Z
    .registers 5

    .line 320
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, p2, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 321
    add-int/lit8 v0, p1, -0x5

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 322
    sget-object p1, Ldev/android/dynamicisland/island/detect/OtpDetector;->MONEY_SUFFIX:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-nez p1, :cond_31

    sget-object p1, Ldev/android/dynamicisland/island/detect/OtpDetector;->MONEY_PREFIX:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_32

    :cond_31
    const/4 v1, 0x1

    :cond_32
    return v1
.end method

.method private static dateOrPhone(Ljava/lang/String;II)Z
    .registers 4

    .line 327
    nop

    .line 328
    :goto_1
    if-lez p1, :cond_e

    add-int/lit8 v0, p1, -0x1

    invoke-static {p0, v0}, Ldev/android/dynamicisland/island/detect/OtpDetector;->isNumberChar(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 329
    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    .line 331
    :cond_e
    nop

    .line 332
    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_1e

    invoke-static {p0, p2}, Ldev/android/dynamicisland/island/detect/OtpDetector;->isNumberChar(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 333
    add-int/lit8 p2, p2, 0x1

    goto :goto_f

    .line 335
    :cond_1e
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "^[-./]+|[-./]+$"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 336
    sget-object p1, Ldev/android/dynamicisland/island/detect/OtpDetector;->DATE:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-nez p1, :cond_45

    sget-object p1, Ldev/android/dynamicisland/island/detect/OtpDetector;->PHONE_SHAPE:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_43

    goto :goto_45

    :cond_43
    const/4 p0, 0x0

    goto :goto_46

    :cond_45
    :goto_45
    const/4 p0, 0x1

    :goto_46
    return p0
.end method

.method public static detect(Ljava/lang/String;)Ldev/android/dynamicisland/island/detect/OtpDetector$Match;
    .registers 19

    .line 134
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_249

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    move-object/from16 v17, v1

    goto/16 :goto_24b

    .line 137
    :cond_13
    nop

    .line 138
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 139
    sget-object v2, Ldev/android/dynamicisland/island/detect/OtpDetector;->AD_MARKER:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_27

    .line 140
    return-object v1

    .line 142
    :cond_27
    invoke-static {}, Ldev/android/dynamicisland/island/rules/RuleStore;->current()Ldev/android/dynamicisland/island/rules/RuleDictionary;

    move-result-object v2

    .line 143
    nop

    .line 144
    sget-object v4, Ldev/android/dynamicisland/island/detect/OtpDetector;->STRONG_TRIGGERS:[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_30
    const/4 v11, 0x1

    if-ge v6, v5, :cond_41

    aget-object v7, v4, v6

    .line 145
    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3e

    .line 146
    nop

    .line 147
    move v4, v11

    goto :goto_42

    .line 144
    :cond_3e
    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    :cond_41
    const/4 v4, 0x0

    .line 151
    :goto_42
    iget-object v5, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpStrongTriggers:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v12, v4

    :goto_49
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 152
    if-nez v12, :cond_5e

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 153
    move v12, v11

    .line 155
    :cond_5e
    goto :goto_49

    .line 156
    :cond_5f
    sget-object v4, Ldev/android/dynamicisland/island/detect/OtpDetector;->LOOSE_TRIGGER:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-nez v4, :cond_7a

    iget-object v4, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

    if-eqz v4, :cond_78

    iget-object v4, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 157
    invoke-virtual {v4, v3}, Ldev/android/dynamicisland/island/rules/Rx;->matches(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_78

    goto :goto_7a

    :cond_78
    const/4 v4, 0x0

    goto :goto_7b

    :cond_7a
    :goto_7a
    move v4, v11

    .line 158
    :goto_7b
    if-nez v12, :cond_80

    if-nez v4, :cond_80

    .line 159
    return-object v1

    .line 161
    :cond_80
    if-nez v12, :cond_89

    invoke-static {v3}, Ldev/android/dynamicisland/island/detect/OtpDetector;->looksLikeOrderContext(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_89

    .line 162
    return-object v1

    .line 165
    :cond_89
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/detect/OtpDetector;->triggerRanges(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/util/List;

    move-result-object v9

    .line 166
    new-instance v13, Ljava/util/HashMap;

    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V

    .line 168
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 169
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 170
    const/4 v4, 0x0

    :goto_9d
    sget-object v5, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_c9

    .line 171
    sget-object v5, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/regex/Pattern;

    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 172
    :goto_b1
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_c6

    .line 173
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->toMatchResult()Ljava/util/regex/MatchResult;

    move-result-object v6

    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v15, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b1

    .line 170
    :cond_c6
    add-int/lit8 v4, v4, 0x1

    goto :goto_9d

    .line 177
    :cond_c9
    iget-object v2, v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpCodePatterns:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_cf
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0x18

    if-eqz v4, :cond_103

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/rules/Rx;

    .line 178
    invoke-virtual {v4, v0, v5}, Ldev/android/dynamicisland/island/rules/Rx;->findAll(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_e5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_102

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/regex/MatchResult;

    .line 179
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    sget-object v5, Ldev/android/dynamicisland/island/detect/OtpDetector;->CODE_PATTERNS:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v15, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    goto :goto_e5

    .line 182
    :cond_102
    goto :goto_cf

    .line 183
    :cond_103
    const/4 v2, 0x0

    :goto_104
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_20d

    .line 184
    invoke-interface {v15, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 185
    invoke-interface {v14, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/regex/MatchResult;

    .line 186
    invoke-interface {v4}, Ljava/util/regex/MatchResult;->groupCount()I

    move-result v6

    if-lt v6, v11, :cond_128

    invoke-interface {v4, v11}, Ljava/util/regex/MatchResult;->group(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_128

    move v6, v11

    goto :goto_129

    :cond_128
    const/4 v6, 0x0

    .line 187
    :goto_129
    if-eqz v6, :cond_130

    invoke-interface {v4, v11}, Ljava/util/regex/MatchResult;->group(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_134

    :cond_130
    invoke-interface {v4}, Ljava/util/regex/MatchResult;->group()Ljava/lang/String;

    move-result-object v7

    .line 188
    :goto_134
    if-eqz v6, :cond_13b

    invoke-interface {v4, v11}, Ljava/util/regex/MatchResult;->start(I)I

    move-result v16

    goto :goto_13f

    :cond_13b
    invoke-interface {v4}, Ljava/util/regex/MatchResult;->start()I

    move-result v16

    :goto_13f
    move-object/from16 v17, v1

    move/from16 v1, v16

    .line 189
    invoke-interface {v4}, Ljava/util/regex/MatchResult;->start()I

    move-result v16

    .line 190
    if-eqz v6, :cond_14e

    invoke-interface {v4, v11}, Ljava/util/regex/MatchResult;->end(I)I

    move-result v4

    goto :goto_152

    :cond_14e
    invoke-interface {v4}, Ljava/util/regex/MatchResult;->end()I

    move-result v4

    :goto_152
    move v6, v4

    .line 191
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 192
    const/4 v10, 0x0

    :goto_159
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v10, v11, :cond_174

    .line 193
    invoke-virtual {v7, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->isDigit(C)Z

    move-result v11

    if-eqz v11, :cond_170

    .line 194
    invoke-virtual {v7, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 192
    :cond_170
    add-int/lit8 v10, v10, 0x1

    const/4 v11, 0x1

    goto :goto_159

    .line 197
    :cond_174
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    const/4 v11, 0x4

    if-lt v10, v11, :cond_204

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    const/16 v11, 0x8

    if-le v10, v11, :cond_186

    .line 198
    move v1, v5

    goto/16 :goto_205

    .line 200
    :cond_186
    invoke-static {v0, v1, v6}, Ldev/android/dynamicisland/island/detect/OtpDetector;->hasTokenBoundaries(Ljava/lang/String;II)Z

    move-result v10

    if-nez v10, :cond_18f

    .line 201
    move v1, v5

    goto/16 :goto_205

    .line 205
    :cond_18f
    if-nez v8, :cond_19a

    invoke-static {v3, v1, v6}, Ldev/android/dynamicisland/island/detect/OtpDetector;->attachedMoney(Ljava/lang/String;II)Z

    move-result v10

    if-eqz v10, :cond_1a7

    move v1, v5

    goto/16 :goto_205

    :cond_19a
    const/16 v10, 0x12

    sget-object v11, Ldev/android/dynamicisland/island/detect/OtpDetector;->MONEY:Ljava/util/regex/Pattern;

    invoke-static {v3, v1, v6, v10, v11}, Ldev/android/dynamicisland/island/detect/OtpDetector;->window(Ljava/lang/String;IIILjava/util/regex/Pattern;)Z

    move-result v10

    if-eqz v10, :cond_1a7

    .line 206
    move v1, v5

    goto/16 :goto_205

    .line 208
    :cond_1a7
    invoke-static {v0, v1, v6}, Ldev/android/dynamicisland/island/detect/OtpDetector;->dateOrPhone(Ljava/lang/String;II)Z

    move-result v10

    if-eqz v10, :cond_1af

    .line 209
    move v1, v5

    goto :goto_205

    .line 211
    :cond_1af
    if-eqz v8, :cond_1bb

    sget-object v10, Ldev/android/dynamicisland/island/detect/OtpDetector;->ADDRESS:Ljava/util/regex/Pattern;

    invoke-static {v3, v1, v6, v5, v10}, Ldev/android/dynamicisland/island/detect/OtpDetector;->window(Ljava/lang/String;IIILjava/util/regex/Pattern;)Z

    move-result v10

    if-eqz v10, :cond_1bb

    .line 212
    move v1, v5

    goto :goto_205

    .line 215
    :cond_1bb
    if-nez v8, :cond_1cd

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v11, 0x1f4

    if-le v10, v11, :cond_1cd

    sub-int v10, v1, v16

    const/16 v11, 0x3c

    if-le v10, v11, :cond_1cd

    .line 216
    move v1, v5

    goto :goto_205

    .line 218
    :cond_1cd
    if-nez v12, :cond_1db

    invoke-static {v3, v1, v6, v5}, Ldev/android/dynamicisland/island/detect/OtpDetector;->around(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ldev/android/dynamicisland/island/detect/OtpDetector;->looksLikeOrderContext(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1db

    .line 219
    move v1, v5

    goto :goto_205

    .line 221
    :cond_1db
    new-instance v10, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    move v4, v5

    move v5, v1

    move v1, v4

    move-object v4, v7

    move/from16 v7, v16

    invoke-static/range {v3 .. v9}, Ldev/android/dynamicisland/island/detect/OtpDetector;->score(Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;)I

    move-result v4

    invoke-direct {v10, v11, v5, v4}, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;-><init>(Ljava/lang/String;II)V

    .line 222
    iget-object v4, v10, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->code:Ljava/lang/String;

    invoke-interface {v13, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;

    .line 223
    if-eqz v4, :cond_1fe

    iget v5, v10, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->score:I

    iget v4, v4, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->score:I

    if-le v5, v4, :cond_205

    .line 224
    :cond_1fe
    iget-object v4, v10, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->code:Ljava/lang/String;

    invoke-interface {v13, v4, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_205

    .line 197
    :cond_204
    move v1, v5

    .line 183
    :cond_205
    :goto_205
    add-int/lit8 v2, v2, 0x1

    move v5, v1

    move-object/from16 v1, v17

    const/4 v11, 0x1

    goto/16 :goto_104

    .line 228
    :cond_20d
    move-object/from16 v17, v1

    .line 229
    invoke-interface {v13}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_217
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_239

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;

    .line 230
    if-eqz v1, :cond_237

    iget v3, v2, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->score:I

    iget v4, v1, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->score:I

    if-gt v3, v4, :cond_237

    iget v3, v2, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->score:I

    iget v4, v1, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->score:I

    if-ne v3, v4, :cond_238

    iget v3, v2, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->start:I

    iget v4, v1, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->start:I

    if-ge v3, v4, :cond_238

    .line 231
    :cond_237
    move-object v1, v2

    .line 233
    :cond_238
    goto :goto_217

    .line 234
    :cond_239
    if-eqz v1, :cond_248

    iget v0, v1, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->score:I

    if-gtz v0, :cond_240

    goto :goto_248

    .line 237
    :cond_240
    new-instance v0, Ldev/android/dynamicisland/island/detect/OtpDetector$Match;

    iget-object v1, v1, Ldev/android/dynamicisland/island/detect/OtpDetector$Candidate;->code:Ljava/lang/String;

    invoke-direct {v0, v1}, Ldev/android/dynamicisland/island/detect/OtpDetector$Match;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 235
    :cond_248
    :goto_248
    return-object v17

    .line 134
    :cond_249
    move-object/from16 v17, v1

    .line 135
    :goto_24b
    return-object v17
.end method

.method private static hasTokenBoundaries(Ljava/lang/String;II)Z
    .registers 8

    .line 369
    const/16 v0, 0x5f

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_22

    sub-int/2addr p1, v2

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ldev/android/dynamicisland/island/detect/OtpDetector;->asciiAlnum(C)Z

    move-result v3

    if-nez v3, :cond_20

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x23

    if-eq v3, v4, :cond_20

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-eq p1, v0, :cond_20

    goto :goto_22

    :cond_20
    move p1, v1

    goto :goto_23

    :cond_22
    :goto_22
    move p1, v2

    .line 370
    :goto_23
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge p2, v3, :cond_44

    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ldev/android/dynamicisland/island/detect/OtpDetector;->asciiAlnum(C)Z

    move-result v3

    if-nez v3, :cond_42

    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v0, :cond_42

    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p2, 0x2a

    if-eq p0, p2, :cond_42

    goto :goto_44

    :cond_42
    move p0, v1

    goto :goto_45

    :cond_44
    :goto_44
    move p0, v2

    .line 371
    :goto_45
    if-eqz p1, :cond_4a

    if-eqz p0, :cond_4a

    move v1, v2

    :cond_4a
    return v1
.end method

.method private static isNumberChar(Ljava/lang/String;I)Z
    .registers 5

    .line 340
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 341
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    .line 342
    return v2

    .line 345
    :cond_c
    const/16 v1, 0x2d

    if-eq v0, v1, :cond_18

    const/16 v1, 0x2e

    if-eq v0, v1, :cond_18

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_38

    :cond_18
    if-lez p1, :cond_38

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_38

    sub-int/2addr p1, v2

    .line 346
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    if-eqz p1, :cond_38

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->isDigit(C)Z

    move-result p0

    if-eqz p0, :cond_38

    goto :goto_39

    :cond_38
    const/4 v2, 0x0

    .line 345
    :goto_39
    return v2
.end method

.method private static likelyPhone(Ljava/lang/String;IIII)Z
    .registers 5

    .line 311
    if-nez p4, :cond_7

    invoke-virtual {p0, p3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    goto :goto_d

    :cond_7
    const/16 p3, 0x1c

    invoke-static {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/detect/OtpDetector;->around(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p2

    .line 313
    :goto_d
    const-string p3, "\ud734\ub300\ud3f0 \uc778\uc99d"

    const-string p4, "\uc778\uc99d"

    invoke-virtual {p2, p3, p4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "\ud578\ub4dc\ud3f0 \uc778\uc99d"

    invoke-virtual {p2, p3, p4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "\uc804\ud654 \uc778\uc99d"

    invoke-virtual {p2, p3, p4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "\ud734\ub300\ud3f0\uc778\uc99d"

    invoke-virtual {p2, p3, p4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 314
    sget-object p3, Ldev/android/dynamicisland/island/detect/OtpDetector;->PHONE_MARKER:Ljava/util/regex/Pattern;

    invoke-virtual {p3, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    .line 315
    add-int/lit8 p3, p1, -0x3

    const/4 p4, 0x0

    invoke-static {p4, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-virtual {p0, p3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2b

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    const/4 p1, 0x1

    if-ltz p0, :cond_47

    move p0, p1

    goto :goto_48

    :cond_47
    move p0, p4

    .line 316
    :goto_48
    if-nez p2, :cond_4c

    if-eqz p0, :cond_4d

    :cond_4c
    move p4, p1

    :cond_4d
    return p4
.end method

.method private static looksLikeOrderContext(Ljava/lang/String;)Z
    .registers 6

    .line 350
    sget-object v0, Ldev/android/dynamicisland/island/detect/OtpDetector;->ORDER_HINTS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_14

    aget-object v4, v0, v3

    .line 351
    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 352
    const/4 p0, 0x1

    return p0

    .line 350
    :cond_11
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 355
    :cond_14
    return v2
.end method

.method private static score(Ljava/lang/String;Ljava/lang/String;IIIILjava/util/List;)I
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIII",
            "Ljava/util/List<",
            "[I>;)I"
        }
    .end annotation

    .line 269
    const/4 v0, 0x0

    if-nez p5, :cond_6

    const/16 v1, 0x190

    goto :goto_7

    :cond_6
    move v1, v0

    .line 270
    :goto_7
    nop

    .line 271
    invoke-interface {p6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p6

    const v2, 0x7fffffff

    move v3, v2

    :goto_10
    invoke-interface {p6}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_35

    invoke-interface {p6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 273
    aget v6, v4, v0

    if-gt p3, v6, :cond_25

    .line 274
    aget v4, v4, v0

    sub-int/2addr v4, p3

    goto :goto_30

    .line 275
    :cond_25
    aget v6, v4, v5

    if-le p2, v6, :cond_2f

    .line 276
    aget v4, v4, v5

    sub-int v4, p2, v4

    sub-int/2addr v4, v5

    goto :goto_30

    .line 278
    :cond_2f
    move v4, v0

    .line 280
    :goto_30
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 281
    goto :goto_10

    .line 282
    :cond_35
    const/4 p6, -0x1

    if-eqz p5, :cond_3d

    const/16 v4, 0x28

    if-le v3, v4, :cond_3d

    .line 283
    return p6

    .line 285
    :cond_3d
    if-eq v3, v2, :cond_47

    .line 286
    const/16 v2, 0xdc

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    sub-int/2addr v2, v3

    add-int/2addr v1, v2

    .line 288
    :cond_47
    nop

    .line 289
    nop

    .line 290
    move v2, v0

    move v3, v2

    :goto_4b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_6b

    .line 291
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 292
    const/16 v6, 0x2d

    if-eq v4, v6, :cond_5f

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v6

    if-eqz v6, :cond_60

    .line 293
    :cond_5f
    move v2, v5

    .line 295
    :cond_60
    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-eqz v4, :cond_68

    .line 296
    add-int/lit8 v3, v3, 0x1

    .line 290
    :cond_68
    add-int/lit8 v0, v0, 0x1

    goto :goto_4b

    .line 299
    :cond_6b
    if-eqz v2, :cond_6f

    .line 300
    add-int/lit8 v1, v1, 0xc

    .line 302
    :cond_6f
    rsub-int/lit8 p1, v3, 0x8

    mul-int/lit8 p1, p1, 0x3

    add-int/2addr v1, p1

    .line 303
    invoke-static {p0, p2, p3, p4, p5}, Ldev/android/dynamicisland/island/detect/OtpDetector;->likelyPhone(Ljava/lang/String;IIII)Z

    move-result p0

    if-eqz p0, :cond_7b

    .line 304
    return p6

    .line 306
    :cond_7b
    return v1
.end method

.method private static triggerRanges(Ljava/lang/String;Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary;",
            ")",
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation

    .line 242
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 243
    sget-object v1, Ldev/android/dynamicisland/island/detect/OtpDetector;->STRONG_TRIGGERS:[Ljava/lang/String;

    invoke-static {p0, v1, v0}, Ldev/android/dynamicisland/island/detect/OtpDetector;->addTriggerRanges(Ljava/lang/String;[Ljava/lang/String;Ljava/util/List;)V

    .line 244
    iget-object v1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpStrongTriggers:Ljava/util/Set;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-static {p0, v1, v0}, Ldev/android/dynamicisland/island/detect/OtpDetector;->addTriggerRanges(Ljava/lang/String;[Ljava/lang/String;Ljava/util/List;)V

    .line 245
    iget-object v1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

    if-eqz v1, :cond_46

    .line 246
    iget-object p1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

    const/16 v1, 0x18

    invoke-virtual {p1, p0, v1}, Ldev/android/dynamicisland/island/rules/Rx;->findAll(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_28
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/regex/MatchResult;

    .line 247
    invoke-interface {v1}, Ljava/util/regex/MatchResult;->start()I

    move-result v2

    invoke-interface {v1}, Ljava/util/regex/MatchResult;->end()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 248
    goto :goto_28

    .line 250
    :cond_46
    sget-object p1, Ldev/android/dynamicisland/island/detect/OtpDetector;->LOOSE_TRIGGER:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 251
    :goto_4c
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_64

    .line 252
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->start()I

    move-result p1

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    filled-new-array {p1, v1}, [I

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4c

    .line 254
    :cond_64
    return-object v0
.end method

.method private static window(Ljava/lang/String;IIILjava/util/regex/Pattern;)Z
    .registers 5

    .line 363
    invoke-static {p0, p1, p2, p3}, Ldev/android/dynamicisland/island/detect/OtpDetector;->around(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method
