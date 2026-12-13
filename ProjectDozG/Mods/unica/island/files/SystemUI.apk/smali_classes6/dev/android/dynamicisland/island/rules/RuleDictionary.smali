.class public final Ldev/android/dynamicisland/island/rules/RuleDictionary;
.super Ljava/lang/Object;
.source "RuleDictionary.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;,
        Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;,
        Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;,
        Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;,
        Ldev/android/dynamicisland/island/rules/RuleDictionary$Reading;
    }
.end annotation


# static fields
.field private static final EMPTY:Ldev/android/dynamicisland/island/rules/RuleDictionary;

.field public static final MAX_JSON_BYTES:I = 0x124f80

.field static final MAX_JSON_CHARS:I = 0x61a80

.field static final MAX_PATTERNS:I = 0x190

.field static final MAX_RULES:I = 0x28

.field static final MAX_SIGNALS_PER_RULE:I = 0x3c

.field static final MAX_WORDS:I = 0xfa0


# instance fields
.field public final blockedSourcePackages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final entityTokenPatterns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;"
        }
    .end annotation
.end field

.field public final externalDeviceGenericNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final externalDeviceNamePatterns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;"
        }
    .end annotation
.end field

.field public final knownNavigationPackages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final moneyContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final navigationDistancePattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final navigationInstructionPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final navigationPackageMarkers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final orderContextHints:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final otpCodePatterns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;"
        }
    .end annotation
.end field

.field public final otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final otpStrongTriggers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final privacyRedactionPlaceholders:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final smartRules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;",
            ">;"
        }
    .end annotation
.end field

.field public final statusLabels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;",
            ">;"
        }
    .end annotation
.end field

.field public final textProgressContextWindow:I

.field public final textProgressExcludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final textProgressIncludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final textProgressPercentPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final vpnContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final vpnDownloadMarkers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final vpnPackageMarkers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final vpnSpeedPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final vpnUploadMarkers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final weatherConditionCloudPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherConditionFogPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherConditionPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherConditionRainPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherConditionSnowPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherConditionSunPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherConditionThunderPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherConditionWindPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherDayPattern:Ldev/android/dynamicisland/island/rules/Rx;

.field public final weatherPackageHints:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final weatherTemperaturePattern:Ldev/android/dynamicisland/island/rules/Rx;


# direct methods
.method static bridge synthetic -$$Nest$smunion(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;
    .registers 2

    invoke-static {p0, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smunionPatterns(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 2

    invoke-static {p0, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->unionPatterns(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 38

    .line 44
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;

    .line 45
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v4

    .line 46
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v5

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v7

    .line 47
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v14

    .line 48
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v28

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v29

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v30

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v31

    .line 49
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v32

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v34

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v35

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v36

    .line 50
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v37

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x50

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v33, 0x0

    invoke-direct/range {v0 .. v37}, Ldev/android/dynamicisland/island/rules/RuleDictionary;-><init>(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;ILjava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/List;Ljava/util/Set;Ljava/util/List;Ljava/util/Map;)V

    sput-object v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->EMPTY:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    .line 44
    return-void
.end method

.method private constructor <init>(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;ILjava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/List;Ljava/util/Set;Ljava/util/List;Ljava/util/Map;)V
    .registers 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;",
            ">;)V"
        }
    .end annotation

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    .line 104
    iput-object p2, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->blockedSourcePackages:Ljava/util/Set;

    .line 105
    iput-object p3, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->privacyRedactionPlaceholders:Ljava/util/Set;

    .line 106
    iput-object p4, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->knownNavigationPackages:Ljava/util/Set;

    .line 107
    iput-object p5, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationPackageMarkers:Ljava/util/Set;

    .line 108
    iput-object p6, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationDistancePattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 109
    iput-object p7, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpStrongTriggers:Ljava/util/Set;

    .line 110
    iput-object p8, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 111
    iput-object p9, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->moneyContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 112
    iput-object p10, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressPercentPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 113
    iput-object p11, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressIncludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 114
    iput-object p12, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressExcludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 115
    iput p13, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressContextWindow:I

    .line 116
    iput-object p14, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherPackageHints:Ljava/util/Set;

    .line 117
    iput-object p15, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 118
    move-object/from16 p1, p16

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherTemperaturePattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 119
    move-object/from16 p1, p17

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherDayPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 120
    move-object/from16 p1, p18

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 121
    move-object/from16 p1, p19

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionThunderPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 122
    move-object/from16 p1, p20

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionRainPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 123
    move-object/from16 p1, p21

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionSnowPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 124
    move-object/from16 p1, p22

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionFogPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 125
    move-object/from16 p1, p23

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionWindPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 126
    move-object/from16 p1, p24

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionSunPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 127
    move-object/from16 p1, p25

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionCloudPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 128
    move-object/from16 p1, p26

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnSpeedPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 129
    move-object/from16 p1, p27

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 130
    move-object/from16 p1, p28

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnPackageMarkers:Ljava/util/Set;

    .line 131
    move-object/from16 p1, p29

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnDownloadMarkers:Ljava/util/Set;

    .line 132
    move-object/from16 p1, p30

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnUploadMarkers:Ljava/util/Set;

    .line 133
    move-object/from16 p1, p31

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceNamePatterns:Ljava/util/List;

    .line 134
    move-object/from16 p1, p32

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceGenericNames:Ljava/util/Set;

    .line 135
    move-object/from16 p1, p33

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationInstructionPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 136
    move-object/from16 p1, p34

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpCodePatterns:Ljava/util/List;

    .line 137
    move-object/from16 p1, p35

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->orderContextHints:Ljava/util/Set;

    .line 138
    move-object/from16 p1, p36

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->entityTokenPatterns:Ljava/util/List;

    .line 139
    move-object/from16 p1, p37

    iput-object p1, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->statusLabels:Ljava/util/Map;

    .line 140
    return-void
.end method

.method public static empty()Ldev/android/dynamicisland/island/rules/RuleDictionary;
    .registers 1

    .line 144
    sget-object v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->EMPTY:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    return-object v0
.end method

.method public static fromJson(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary;
    .registers 42

    .line 172
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_122

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const v3, 0x61a80

    if-le v2, v3, :cond_10

    goto/16 :goto_122

    .line 177
    :cond_10
    :try_start_10
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_15
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_15} :catch_120

    .line 180
    nop

    .line 181
    const-string v0, "smart_rules"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->parseSmartRules(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v4

    .line 182
    new-instance v3, Ldev/android/dynamicisland/island/rules/RuleDictionary;

    .line 184
    const-string v0, "blocked_source_packages"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    .line 185
    const-string v0, "privacy_redaction_placeholders"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 186
    const-string v0, "known_navigation_packages"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v7

    .line 187
    const-string v0, "navigation_package_markers"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v8

    .line 188
    const-string v0, "navigation_distance_pattern"

    const/4 v1, 0x1

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v9

    .line 189
    const-string v0, "otp_strong_triggers"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v10

    .line 190
    const-string v0, "otp_loose_trigger_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v11

    .line 191
    const-string v0, "money_context_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v12

    .line 192
    const-string v0, "text_progress_percent_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v13

    .line 193
    const-string v0, "text_progress_include_context_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v14

    .line 194
    const-string v0, "text_progress_exclude_context_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v15

    .line 195
    const-string v0, "text_progress_context_window"

    const/16 v1, 0x50

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0xf0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, 0x18

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 196
    const-string v0, "weather_package_hints"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v17

    .line 197
    const-string v0, "weather_context_pattern"

    const/4 v1, 0x1

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v18

    .line 198
    const-string v0, "weather_temperature_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v19

    .line 199
    const-string v0, "weather_day_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v20

    .line 200
    const-string v0, "weather_condition_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v21

    .line 201
    const-string v0, "weather_condition_thunder_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v22

    .line 202
    const-string v0, "weather_condition_rain_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v23

    .line 203
    const-string v0, "weather_condition_snow_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v24

    .line 204
    const-string v0, "weather_condition_fog_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v25

    .line 205
    const-string v0, "weather_condition_wind_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v26

    .line 206
    const-string v0, "weather_condition_sun_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v27

    .line 207
    const-string v0, "weather_condition_cloud_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v28

    .line 208
    const-string v0, "vpn_speed_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v29

    .line 209
    const-string v0, "vpn_context_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v30

    .line 210
    const-string v0, "vpn_package_markers"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v31

    .line 211
    const-string v0, "vpn_download_markers"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v32

    .line 212
    const-string v0, "vpn_upload_markers"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v33

    .line 213
    const-string v0, "external_device_name_patterns"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->patterns(Lorg/json/JSONArray;Z)Ljava/util/List;

    move-result-object v34

    .line 214
    const-string v0, "external_device_generic_names"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v35

    .line 215
    const-string v0, "navigation_instruction_pattern"

    invoke-static {v2, v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v36

    .line 216
    const-string v0, "otp_code_patterns"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->patterns(Lorg/json/JSONArray;Z)Ljava/util/List;

    move-result-object v37

    .line 217
    const-string v0, "order_context_hints"

    invoke-static {v2, v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v38

    .line 218
    const-string v0, "entity_token_patterns"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->patterns(Lorg/json/JSONArray;Z)Ljava/util/List;

    move-result-object v39

    .line 219
    const-string v0, "status_labels"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->parseStatusLabels(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v40

    invoke-direct/range {v3 .. v40}, Ldev/android/dynamicisland/island/rules/RuleDictionary;-><init>(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;ILjava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/List;Ljava/util/Set;Ljava/util/List;Ljava/util/Map;)V

    .line 182
    return-object v3

    .line 178
    :catch_120
    move-exception v0

    .line 179
    return-object v1

    .line 173
    :cond_122
    :goto_122
    return-object v1
.end method

.method private static highestStage(Ljava/util/List;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;",
            ">;)I"
        }
    .end annotation

    .line 37
    nop

    .line 38
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    .line 39
    iget v1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;->stage:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 40
    goto :goto_6

    .line 41
    :cond_19
    return v0
.end method

.method private static join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;
    .registers 5

    .line 414
    if-nez p0, :cond_3

    .line 415
    return-object p1

    .line 417
    :cond_3
    if-eqz p1, :cond_48

    invoke-virtual {p0}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_48

    .line 420
    :cond_14
    invoke-virtual {p0}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(?:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")|(?:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object p1

    .line 421
    if-eqz p1, :cond_47

    move-object p0, p1

    :cond_47
    return-object p0

    .line 418
    :cond_48
    :goto_48
    return-object p0
.end method

.method private static mergeLabels(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;",
            ">;"
        }
    .end annotation

    .line 460
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 461
    return-object p0

    .line 463
    :cond_7
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 464
    return-object p1

    .line 466
    :cond_e
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 467
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 468
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;

    .line 469
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;

    if-nez v1, :cond_40

    goto :goto_44

    :cond_40
    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;->mergedWith(Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;)Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;

    move-result-object p1

    :goto_44
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    goto :goto_1b

    .line 471
    :cond_48
    return-object v0
.end method

.method private static mergeRules(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;",
            ">;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;",
            ">;)",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;",
            ">;"
        }
    .end annotation

    .line 442
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 443
    return-object p1

    .line 445
    :cond_7
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 446
    return-object p0

    .line 448
    :cond_e
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 449
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    .line 450
    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    goto :goto_17

    .line 452
    :cond_29
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    .line 453
    iget-object v1, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    .line 454
    iget-object v2, p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    if-nez v1, :cond_46

    goto :goto_4a

    :cond_46
    invoke-virtual {v1, p1}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->mergedWith(Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    move-result-object p1

    :goto_4a
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    goto :goto_2d

    .line 456
    :cond_4e
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static parseSmartRules(Lorg/json/JSONArray;)Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;",
            ">;"
        }
    .end annotation

    .line 223
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 224
    if-nez v0, :cond_a

    .line 225
    return-object v1

    .line 227
    :cond_a
    const/4 v2, 0x0

    move v3, v2

    :goto_c
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_e2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x28

    if-ge v4, v5, :cond_e2

    .line 228
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 229
    if-nez v4, :cond_22

    .line 230
    goto/16 :goto_de

    .line 232
    :cond_22
    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 233
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3a

    .line 234
    goto/16 :goto_de

    .line 236
    :cond_3a
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 237
    const-string v5, "signals"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 238
    move v6, v2

    :goto_46
    const/4 v7, 0x1

    if-eqz v5, :cond_8b

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v6, v9, :cond_8b

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v9

    const/16 v10, 0x3c

    if-ge v9, v10, :cond_8b

    .line 239
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 240
    if-eqz v9, :cond_88

    const-string v10, "stage"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_66

    .line 241
    goto :goto_88

    .line 243
    :cond_66
    const-string v11, "pattern"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v7}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v7

    .line 244
    if-eqz v7, :cond_88

    .line 245
    new-instance v11, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    const-string v12, "percent_group"

    invoke-virtual {v9, v12, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-direct {v11, v10, v7, v9}, Ldev/android/dynamicisland/island/rules/RuleDictionary$Signal;-><init>(ILdev/android/dynamicisland/island/rules/Rx;I)V

    invoke-interface {v13, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    :cond_88
    :goto_88
    add-int/lit8 v6, v6, 0x1

    goto :goto_46

    .line 249
    :cond_8b
    new-instance v5, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    const-string v6, "max_stage"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v13}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->highestStage(Ljava/util/List;)I

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const-string v6, "package_hints"

    invoke-static {v4, v6}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v10

    .line 250
    const-string v6, "text_triggers"

    invoke-static {v4, v6}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v11

    const-string v6, "exclude_patterns"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-static {v6, v7}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->patterns(Lorg/json/JSONArray;Z)Ljava/util/List;

    move-result-object v12

    .line 251
    const-string v6, "ttl_min"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v14

    const-string v6, "final_ttl_min"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 252
    const-string v6, "cooldown_min"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v16

    invoke-static {v4}, Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;->parse(Lorg/json/JSONObject;)Ldev/android/dynamicisland/island/rules/RuleDictionary$Options;

    move-result-object v17

    move-object v7, v5

    invoke-direct/range {v7 .. v17}, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;-><init>(Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/util/List;IIILdev/android/dynamicisland/island/rules/RuleDictionary$Options;)V

    .line 249
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    :goto_de
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_c

    .line 254
    :cond_e2
    return-object v1
.end method

.method private static parseStatusLabels(Lorg/json/JSONObject;)Ljava/util/Map;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;",
            ">;"
        }
    .end annotation

    .line 258
    move-object/from16 v1, p0

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 259
    if-nez v1, :cond_a

    .line 260
    return-object v2

    .line 262
    :cond_a
    invoke-virtual {v1}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v3

    .line 263
    const/4 v4, 0x0

    move v5, v4

    :goto_10
    if-eqz v3, :cond_c5

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v5, v0, :cond_c5

    .line 264
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 265
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 266
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c1

    if-nez v7, :cond_38

    .line 267
    goto/16 :goto_c1

    .line 269
    :cond_38
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 270
    invoke-virtual {v7}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v9

    .line 271
    move v10, v4

    :goto_42
    if-eqz v9, :cond_b3

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v10, v0, :cond_b3

    .line 272
    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 273
    if-nez v11, :cond_55

    .line 274
    goto :goto_b0

    .line 276
    :cond_55
    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    .line 277
    invoke-virtual {v11}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v13

    .line 278
    move v14, v4

    :goto_5f
    if-eqz v13, :cond_91

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v14, v0, :cond_91

    .line 280
    :try_start_67
    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 281
    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 282
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_8c

    .line 283
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v12, v0, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8c
    .catch Ljava/lang/NumberFormatException; {:try_start_67 .. :try_end_8c} :catch_8d

    .line 287
    :cond_8c
    goto :goto_8e

    .line 285
    :catch_8d
    move-exception v0

    .line 278
    :goto_8e
    add-int/lit8 v14, v14, 0x1

    goto :goto_5f

    .line 289
    :cond_91
    invoke-interface {v12}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b0

    .line 290
    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const/16 v11, 0x5f

    const/16 v13, 0x2d

    invoke-virtual {v0, v11, v13}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v8, v0, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    :cond_b0
    :goto_b0
    add-int/lit8 v10, v10, 0x1

    goto :goto_42

    .line 293
    :cond_b3
    invoke-interface {v8}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c1

    .line 294
    new-instance v0, Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;

    invoke-direct {v0, v8}, Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;-><init>(Ljava/util/Map;)V

    invoke-interface {v2, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    :cond_c1
    :goto_c1
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_10

    .line 297
    :cond_c5
    return-object v2
.end method

.method private static pattern(Lorg/json/JSONObject;Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;
    .registers 3

    .line 313
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object p0

    return-object p0
.end method

.method private static patterns(Lorg/json/JSONArray;Z)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Z)",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;"
        }
    .end annotation

    .line 317
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 318
    const/4 v1, 0x0

    :goto_6
    if-eqz p0, :cond_26

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_26

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x190

    if-ge v2, v3, :cond_26

    .line 319
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Ldev/android/dynamicisland/island/rules/Rx;->compile(Ljava/lang/String;Z)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    .line 320
    if-eqz v2, :cond_23

    .line 321
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 318
    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 324
    :cond_26
    return-object v0
.end method

.method private static union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 401
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 402
    return-object p0

    .line 404
    :cond_7
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 405
    return-object p1

    .line 407
    :cond_e
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 408
    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 409
    return-object v0
.end method

.method private static unionPatterns(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;)",
            "Ljava/util/List<",
            "Ldev/android/dynamicisland/island/rules/Rx;",
            ">;"
        }
    .end annotation

    .line 425
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 426
    return-object p0

    .line 428
    :cond_7
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 429
    return-object p1

    .line 431
    :cond_e
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 432
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/Rx;

    .line 433
    invoke-virtual {v1}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    goto :goto_17

    .line 435
    :cond_2b
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_43

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/android/dynamicisland/island/rules/Rx;

    .line 436
    invoke-virtual {p1}, Ldev/android/dynamicisland/island/rules/Rx;->source()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    goto :goto_2f

    .line 438
    :cond_43
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static words(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 301
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 302
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 303
    const/4 p1, 0x0

    :goto_a
    if-eqz p0, :cond_34

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p1, v1, :cond_34

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    const/16 v2, 0xfa0

    if-ge v1, v2, :cond_34

    .line 304
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 305
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_31

    .line 306
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 303
    :cond_31
    add-int/lit8 p1, p1, 0x1

    goto :goto_a

    .line 309
    :cond_34
    return-object v0
.end method


# virtual methods
.method public isEmpty()Z
    .registers 2

    .line 148
    sget-object v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->EMPTY:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    if-eq p0, v0, :cond_27

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpStrongTriggers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpCodePatterns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressIncludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    if-nez v0, :cond_25

    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressExcludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    if-nez v0, :cond_25

    goto :goto_27

    :cond_25
    const/4 v0, 0x0

    goto :goto_28

    :cond_27
    :goto_27
    const/4 v0, 0x1

    :goto_28
    return v0
.end method

.method public mergedWith(Ldev/android/dynamicisland/island/rules/RuleDictionary;)Ldev/android/dynamicisland/island/rules/RuleDictionary;
    .registers 43

    .line 354
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_1a3

    sget-object v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->EMPTY:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    if-ne v1, v2, :cond_c

    goto/16 :goto_1a3

    .line 357
    :cond_c
    sget-object v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->EMPTY:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    if-ne v0, v2, :cond_11

    .line 358
    return-object v1

    .line 360
    :cond_11
    new-instance v3, Ldev/android/dynamicisland/island/rules/RuleDictionary;

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    iget-object v4, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    .line 361
    invoke-static {v2, v4}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->mergeRules(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->blockedSourcePackages:Ljava/util/Set;

    iget-object v5, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->blockedSourcePackages:Ljava/util/Set;

    .line 362
    invoke-static {v2, v5}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v5

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->privacyRedactionPlaceholders:Ljava/util/Set;

    iget-object v6, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->privacyRedactionPlaceholders:Ljava/util/Set;

    .line 363
    invoke-static {v2, v6}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v6

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->knownNavigationPackages:Ljava/util/Set;

    iget-object v7, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->knownNavigationPackages:Ljava/util/Set;

    .line 364
    invoke-static {v2, v7}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v7

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationPackageMarkers:Ljava/util/Set;

    iget-object v8, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationPackageMarkers:Ljava/util/Set;

    .line 365
    invoke-static {v2, v8}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v8

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationDistancePattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v9, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationDistancePattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 366
    invoke-static {v2, v9}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v9

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpStrongTriggers:Ljava/util/Set;

    iget-object v10, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpStrongTriggers:Ljava/util/Set;

    .line 367
    invoke-static {v2, v10}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v10

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v11, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 368
    invoke-static {v2, v11}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v11

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->moneyContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v12, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->moneyContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 369
    invoke-static {v2, v12}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v12

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressPercentPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v13, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressPercentPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 370
    invoke-static {v2, v13}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v13

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressIncludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v14, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressIncludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 371
    invoke-static {v2, v14}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v14

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressExcludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v15, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressExcludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 372
    invoke-static {v2, v15}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v15

    iget v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressContextWindow:I

    move-object/from16 v16, v3

    iget v3, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressContextWindow:I

    .line 373
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherPackageHints:Ljava/util/Set;

    move/from16 v17, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherPackageHints:Ljava/util/Set;

    .line 374
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v18, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 375
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherTemperaturePattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v19, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherTemperaturePattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 376
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherDayPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v20, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherDayPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 377
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v21, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 378
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionThunderPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v22, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionThunderPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 379
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionRainPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v23, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionRainPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 380
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionSnowPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v24, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionSnowPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 381
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionFogPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v25, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionFogPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 382
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionWindPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v26, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionWindPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 383
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionSunPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v27, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionSunPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 384
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionCloudPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v28, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionCloudPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 385
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnSpeedPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v29, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnSpeedPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 386
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v30, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 387
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnPackageMarkers:Ljava/util/Set;

    move-object/from16 v31, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnPackageMarkers:Ljava/util/Set;

    .line 388
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnDownloadMarkers:Ljava/util/Set;

    move-object/from16 v32, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnDownloadMarkers:Ljava/util/Set;

    .line 389
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnUploadMarkers:Ljava/util/Set;

    move-object/from16 v33, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnUploadMarkers:Ljava/util/Set;

    .line 390
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceNamePatterns:Ljava/util/List;

    move-object/from16 v34, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceNamePatterns:Ljava/util/List;

    .line 391
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->unionPatterns(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceGenericNames:Ljava/util/Set;

    move-object/from16 v35, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceGenericNames:Ljava/util/Set;

    .line 392
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationInstructionPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v36, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationInstructionPattern:Ldev/android/dynamicisland/island/rules/Rx;

    .line 393
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->join(Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;)Ldev/android/dynamicisland/island/rules/Rx;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpCodePatterns:Ljava/util/List;

    move-object/from16 v37, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpCodePatterns:Ljava/util/List;

    .line 394
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->unionPatterns(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->orderContextHints:Ljava/util/Set;

    move-object/from16 v38, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->orderContextHints:Ljava/util/Set;

    .line 395
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->union(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iget-object v3, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->entityTokenPatterns:Ljava/util/List;

    move-object/from16 v39, v2

    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->entityTokenPatterns:Ljava/util/List;

    .line 396
    invoke-static {v3, v2}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->unionPatterns(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-object v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->statusLabels:Ljava/util/Map;

    iget-object v1, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary;->statusLabels:Ljava/util/Map;

    .line 397
    invoke-static {v0, v1}, Ldev/android/dynamicisland/island/rules/RuleDictionary;->mergeLabels(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v40

    move-object/from16 v3, v16

    move/from16 v16, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v21

    move-object/from16 v21, v22

    move-object/from16 v22, v23

    move-object/from16 v23, v24

    move-object/from16 v24, v25

    move-object/from16 v25, v26

    move-object/from16 v26, v27

    move-object/from16 v27, v28

    move-object/from16 v28, v29

    move-object/from16 v29, v30

    move-object/from16 v30, v31

    move-object/from16 v31, v32

    move-object/from16 v32, v33

    move-object/from16 v33, v34

    move-object/from16 v34, v35

    move-object/from16 v35, v36

    move-object/from16 v36, v37

    move-object/from16 v37, v38

    move-object/from16 v38, v39

    move-object/from16 v39, v2

    invoke-direct/range {v3 .. v40}, Ldev/android/dynamicisland/island/rules/RuleDictionary;-><init>(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;ILjava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/List;Ljava/util/Set;Ljava/util/List;Ljava/util/Map;)V

    .line 360
    move-object/from16 v16, v3

    return-object v16

    .line 355
    :cond_1a3
    :goto_1a3
    return-object v0
.end method

.method public rule(Ljava/lang/String;)Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;
    .registers 5

    .line 154
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    .line 155
    iget-object v2, v1, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 156
    return-object v1

    .line 158
    :cond_1b
    goto :goto_6

    .line 159
    :cond_1c
    const/4 p1, 0x0

    return-object p1
.end method

.method public statusText(Ljava/lang/String;ILjava/util/Locale;)Ljava/lang/String;
    .registers 6

    .line 164
    iget-object v0, p0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->statusLabels:Ljava/util/Map;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;

    .line 165
    if-nez p1, :cond_12

    const/4 p1, 0x0

    goto :goto_16

    :cond_12
    invoke-virtual {p1, p2, p3}, Ldev/android/dynamicisland/island/rules/RuleDictionary$StageLabels;->resolve(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_16
    return-object p1
.end method

.method public without(Ljava/util/Set;)Ldev/android/dynamicisland/island/rules/RuleDictionary;
    .registers 43
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ldev/android/dynamicisland/island/rules/RuleDictionary;"
        }
    .end annotation

    .line 329
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_b5

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b5

    sget-object v2, Ldev/android/dynamicisland/island/rules/RuleDictionary;->EMPTY:Ldev/android/dynamicisland/island/rules/RuleDictionary;

    if-ne v0, v2, :cond_12

    goto/16 :goto_b5

    .line 332
    :cond_12
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 333
    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->smartRules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;

    .line 334
    iget-object v5, v3, Ldev/android/dynamicisland/island/rules/RuleDictionary$SmartRule;->id:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_34

    .line 335
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 337
    :cond_34
    goto :goto_1d

    .line 338
    :cond_35
    new-instance v3, Ldev/android/dynamicisland/island/rules/RuleDictionary;

    iget-object v5, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->blockedSourcePackages:Ljava/util/Set;

    iget-object v6, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->privacyRedactionPlaceholders:Ljava/util/Set;

    iget-object v7, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->knownNavigationPackages:Ljava/util/Set;

    iget-object v8, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationPackageMarkers:Ljava/util/Set;

    iget-object v9, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationDistancePattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v10, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpStrongTriggers:Ljava/util/Set;

    iget-object v11, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpLooseTriggerPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v12, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->moneyContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v13, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressPercentPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v14, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressIncludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget-object v15, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressExcludeContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    iget v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->textProgressContextWindow:I

    iget-object v2, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherPackageHints:Ljava/util/Set;

    move/from16 v16, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v18, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherTemperaturePattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v19, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherDayPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v20, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v21, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionThunderPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v22, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionRainPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v23, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionSnowPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v24, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionFogPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v25, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionWindPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v26, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionSunPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v27, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->weatherConditionCloudPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v28, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnSpeedPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v29, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnContextPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v30, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnPackageMarkers:Ljava/util/Set;

    move-object/from16 v31, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnDownloadMarkers:Ljava/util/Set;

    move-object/from16 v32, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->vpnUploadMarkers:Ljava/util/Set;

    move-object/from16 v33, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceNamePatterns:Ljava/util/List;

    move-object/from16 v34, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->externalDeviceGenericNames:Ljava/util/Set;

    move-object/from16 v35, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->navigationInstructionPattern:Ldev/android/dynamicisland/island/rules/Rx;

    move-object/from16 v36, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->otpCodePatterns:Ljava/util/List;

    move-object/from16 v37, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->orderContextHints:Ljava/util/Set;

    move-object/from16 v38, v1

    iget-object v1, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->entityTokenPatterns:Ljava/util/List;

    iget-object v0, v0, Ldev/android/dynamicisland/island/rules/RuleDictionary;->statusLabels:Ljava/util/Map;

    move-object/from16 v40, v0

    move-object/from16 v39, v1

    move-object/from16 v17, v2

    invoke-direct/range {v3 .. v40}, Ldev/android/dynamicisland/island/rules/RuleDictionary;-><init>(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;ILjava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/util/Set;Ldev/android/dynamicisland/island/rules/Rx;Ljava/util/List;Ljava/util/Set;Ljava/util/List;Ljava/util/Map;)V

    return-object v3

    .line 330
    :cond_b5
    :goto_b5
    return-object v0
.end method
