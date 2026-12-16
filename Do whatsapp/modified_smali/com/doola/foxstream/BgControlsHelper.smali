.class public Lcom/doola/foxstream/BgControlsHelper;
.super Ljava/lang/Object;

# static fields
.field public static final PICK_IMAGE_REQUEST:I = 0x2f1
.field public static final PICK_HOME_REQUEST:I = 0x2f2
.field private static final PREF_NAME:Ljava/lang/String; = "bx_wallpaper_animado_"
.field private static final HOME_PREF_NAME:Ljava/lang/String; = "ms_home_wallpaper_anim_"
.field private static final KEY_BRIGHTNESS:Ljava/lang/String; = "doola_bg_brightness"
.field private static final KEY_VOLUME:Ljava/lang/String; = "doola_bg_volume"
.field private static final KEY_MUTED:Ljava/lang/String; = "doola_bg_muted"
.field private static final KEY_VIDEO_FIT:Ljava/lang/String; = "doola_video_mode_fit"
.field private static final KEY_REC_MUTE:Ljava/lang/String; = "doola_audio_rec_mute"
.field private static final KEY_PLAY_MUTE:Ljava/lang/String; = "doola_audio_play_mute"
.field private static final KEY_CONVO_MODE:Ljava/lang/String; = "doola_convo_bg_mode"
.field private static final KEY_CONVO_URI:Ljava/lang/String; = "doola_convo_bg_uri"
.field private static final KEY_HOME_MODE:Ljava/lang/String; = "doola_home_bg_mode"
.field private static final KEY_HOME_URI:Ljava/lang/String; = "doola_home_bg_uri"
.field private static final TAG_DIM_OVERLAY:Ljava/lang/String; = "doola_bg_dim_overlay"
.field private static final TAG_CONTROLS_CARD:Ljava/lang/String; = "doola_bg_controls_card"
.field private static final TAG_BG_IMAGE:Ljava/lang/String; = "doola_bg_image_view"
.field private static final sPlayers:Ljava/util/ArrayList;
.field private static volatile sRecordingActive:Z
.field private static volatile sPlaybackActive:Z

# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/doola/foxstream/BgControlsHelper;->sPlayers:Ljava/util/ArrayList;

    const/4 v0, 0x0
    sput-boolean v0, Lcom/doola/foxstream/BgControlsHelper;->sRecordingActive:Z
    sput-boolean v0, Lcom/doola/foxstream/BgControlsHelper;->sPlaybackActive:Z
    return-void
.end method

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static dp(Landroid/content/Context;I)I
    .registers 3
    if-nez p0, :cond_4
    return p1
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    int-to-float p1, p1
    mul-float/2addr p0, p1
    const/high16 p1, 0x3f000000  # 0.5f
    add-float/2addr p0, p1
    float-to-int p0, p0
    return p0
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3
    const-string v0, "bx_wallpaper_animado_"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method private static homePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3
    const-string v0, "ms_home_wallpaper_anim_"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method public static getBrightness(Landroid/content/Context;)I
    .registers 4
    if-nez p0, :cond_6
    const/16 v0, 0x64
    return v0
    :cond_6
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "doola_bg_brightness"
    const/16 v2, 0x64
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    if-gez v0, :cond_15
    const/4 v0, 0x0
    :cond_15
    if-le v0, v2, :cond_19
    const/16 v0, 0x64
    :cond_19
    return v0
.end method

.method public static setBrightness(Landroid/content/Context;I)V
    .registers 4
    if-nez p0, :cond_3
    return-void
    :cond_3
    if-gez p1, :cond_6
    const/4 p1, 0x0
    :cond_6
    const/16 v0, 0x64
    if-le p1, v0, :cond_c
    const/16 p1, 0x64
    :cond_c
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "doola_bg_brightness"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static getVolume(Landroid/content/Context;)I
    .registers 4
    if-nez p0, :cond_6
    const/16 v0, 0x64
    return v0
    :cond_6
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "doola_bg_volume"
    const/16 v2, 0x64
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    if-gez v0, :cond_15
    const/4 v0, 0x0
    :cond_15
    if-le v0, v2, :cond_19
    const/16 v0, 0x64
    :cond_19
    return v0
.end method

.method public static setVolume(Landroid/content/Context;I)V
    .registers 4
    if-nez p0, :cond_3
    return-void
    :cond_3
    if-gez p1, :cond_6
    const/4 p1, 0x0
    :cond_6
    const/16 v0, 0x64
    if-le p1, v0, :cond_c
    const/16 p1, 0x64
    :cond_c
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "doola_bg_volume"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static isMuted(Landroid/content/Context;)Z
    .registers 4
    const/4 v2, 0x0
    if-nez p0, :cond_4
    return v2
    :cond_4
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "doola_bg_muted"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static setMuted(Landroid/content/Context;Z)V
    .registers 4
    if-nez p0, :cond_3
    return-void
    :cond_3
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "doola_bg_muted"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static isVideoFitMode(Landroid/content/Context;)Z
    .registers 4
    const/4 v2, 0x1
    if-nez p0, :cond_4
    return v2
    :cond_4
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "doola_video_mode_fit"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static setVideoFitMode(Landroid/content/Context;Z)V
    .registers 4
    if-nez p0, :cond_3
    return-void
    :cond_3
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "doola_video_mode_fit"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static isRecMuteMode(Landroid/content/Context;)Z
    .registers 4
    const/4 v2, 0x0
    if-nez p0, :cond_4
    return v2
    :cond_4
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "doola_audio_rec_mute"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static setRecMuteMode(Landroid/content/Context;Z)V
    .registers 4
    if-nez p0, :cond_3
    return-void
    :cond_3
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "doola_audio_rec_mute"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static isPlayMuteMode(Landroid/content/Context;)Z
    .registers 4
    const/4 v2, 0x0
    if-nez p0, :cond_4
    return v2
    :cond_4
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "doola_audio_play_mute"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static setPlayMuteMode(Landroid/content/Context;Z)V
    .registers 4
    if-nez p0, :cond_3
    return-void
    :cond_3
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "doola_audio_play_mute"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static getBackgroundMode(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 5
    const-string v0, "default"
    if-nez p0, :cond_5
    return-object v0
    :cond_5
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    if-eqz p1, :cond_10
    const-string v2, "doola_home_bg_mode"
    goto :goto_12
    :cond_10
    const-string v2, "doola_convo_bg_mode"
    :goto_12
    const/4 p0, 0x0
    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :cond_1a
    return-object v2
    :cond_1a
    return-object v0
.end method

.method public static getSavedMediaUri(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 5
    const/4 v0, 0x0
    if-nez p0, :cond_4
    return-object v0
    :cond_4
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    if-eqz p1, :cond_d
    const-string v2, "doola_home_bg_uri"
    goto :goto_f
    :cond_d
    const-string v2, "doola_convo_bg_uri"
    :goto_f
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :cond_18
    return-object v2
    :cond_18
    if-eqz p1, :cond_25
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->homePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "ms_home_wallpaper_anim"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :cond_25
    const-string v2, "bx_wallpaper_animado"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static saveMediaState(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 6
    if-nez p0, :cond_3
    return-void
    :cond_3
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    if-eqz p1, :cond_18
    const-string v1, "doola_home_bg_mode"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v1, "doola_home_bg_uri"
    if-eqz p3, :cond_14
    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :goto_2c
    :cond_14
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :goto_2c
    :cond_18
    const-string v1, "doola_convo_bg_mode"
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const-string v1, "doola_convo_bg_uri"
    if-eqz p3, :cond_25
    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :goto_28
    :cond_25
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :goto_28
    const-string v1, "bx_wallpaper_animado"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :goto_2c
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    if-eqz p1, :cond_3f
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->homePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "ms_home_wallpaper_anim"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :cond_3f
    return-void
.end method

.method public static selectBackgroundMode(Landroid/app/Activity;ZLjava/lang/String;)V
    .registers 4
    if-nez p0, :cond_3
    return-void
    :cond_3
    const/4 v0, 0x0
    invoke-static {p0, p1, p2, v0}, Lcom/doola/foxstream/BgControlsHelper;->saveMediaState(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/doola/foxstream/BgControlsHelper;->applyBackgroundState(Landroid/app/Activity;Z)V
    return-void
.end method

.method public static measureVideo(Landroid/content/Context;IIII)[I
    .registers 11
    const/4 v0, 0x2
    new-array v0, v0, [I
    if-lez p1, :cond_54
    if-lez p2, :cond_54
    if-lez p3, :cond_54
    if-lez p4, :cond_54
    int-to-float v1, p1
    int-to-float v2, p2
    div-float v3, v1, v2
    int-to-float v4, p3
    int-to-float v5, p4
    div-float/2addr v4, v5
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isVideoFitMode(Landroid/content/Context;)Z
    move-result p0
    if-eqz p0, :cond_28
    cmpl-float v5, v3, v4
    if-lez v5, :cond_22
    mul-float/2addr v2, v4
    invoke-static {v2}, Ljava/lang/Math;->round(F)I
    move-result p1
    goto :goto_3c
    :cond_22
    div-float/2addr v1, v4
    invoke-static {v1}, Ljava/lang/Math;->round(F)I
    move-result p2
    goto :goto_3c
    :cond_28
    cmpg-float v5, v3, v4
    if-gez v5, :cond_36
    mul-float/2addr v2, v4
    invoke-static {v2}, Ljava/lang/Math;->round(F)I
    move-result p1
    goto :goto_3c
    :cond_36
    div-float/2addr v1, v4
    invoke-static {v1}, Ljava/lang/Math;->round(F)I
    move-result p2
    :goto_3c
    const/4 v1, 0x1
    if-ge p1, v1, :cond_40
    const/4 p1, 0x1
    :cond_40
    if-ge p2, v1, :cond_44
    const/4 p2, 0x1
    :cond_44
    const/4 v2, 0x0
    aput p1, v0, v2
    aput p2, v0, v1
    return-object v0
    :cond_54
    const/4 v1, 0x0
    aput p1, v0, v1
    const/4 v1, 0x1
    aput p2, v0, v1
    return-object v0
.end method

.method public static attachCenteredVideo(Landroid/view/ViewGroup;Landroid/view/View;)V
    .registers 5
    if-eqz p0, :cond_24
    if-nez p1, :cond_5
    goto :goto_24
    :cond_5
    instance-of v0, p0, Landroid/widget/RelativeLayout;
    const/4 v1, -0x2
    const/4 v2, 0x0
    if-eqz v0, :cond_18
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    const/16 v1, 0xd
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    invoke-virtual {p0, p1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    return-void
    :cond_18
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    const/16 v1, 0x11
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
    invoke-virtual {p0, p1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :cond_24
    :goto_24
    return-void
.end method

.method public static relayoutActiveVideos(Landroid/app/Activity;)V
    .registers 8
    if-nez p0, :cond_3
    return-void
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"
    const-string v3, "conversation_background_video"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_1a
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_1a
    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V
    :cond_1a
    const-string v3, "ms_home_background_video"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_2b
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_2b
    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V
    :cond_2b
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v3
    if-eqz v3, :cond_5a
    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_5a
    const-string v4, "yesii_home_video"
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :cond_41
    invoke-virtual {v4}, Landroid/view/View;->requestLayout()V
    :cond_41
    const-string v4, "yesii_convo_video"
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :cond_4d
    invoke-virtual {v4}, Landroid/view/View;->requestLayout()V
    :cond_4d
    const-string v4, "doola_bg_image_view"
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/ImageView;
    if-eqz v5, :cond_5a
    check-cast v4, Landroid/widget/ImageView;
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isVideoFitMode(Landroid/content/Context;)Z
    move-result v5
    if-eqz v5, :cond_55
    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    goto :goto_57
    :cond_55
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    :goto_57
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_5a} :catch_5b
    :cond_5a
    :goto_5a
    return-void
    :catch_5b
    goto :goto_5a
.end method

.method public static onMediaPrepared(Landroid/content/Context;Landroid/media/MediaPlayer;)V
    .registers 6
    if-eqz p0, :cond_28
    if-nez p1, :cond_5
    goto :goto_28
    :cond_5
    :try_start_5
    sget-object v0, Lcom/doola/foxstream/BgControlsHelper;->sPlayers:Ljava/util/ArrayList;
    monitor-enter v0
    :try_start_7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/16 v2, 0x8
    if-le v1, v2, :cond_12
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :cond_12
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_1d
    goto :goto_20
    :catchall_1d
    move-exception v1
    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d
    :try_start_20
    throw v1
    :goto_20
    const/4 v0, 0x1
    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V
    invoke-static {p0, p1}, Lcom/doola/foxstream/BgControlsHelper;->applyAudioToPlayer(Landroid/content/Context;Landroid/media/MediaPlayer;)V
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_28} :catch_28
    :catch_28
    :cond_28
    :goto_28
    return-void
.end method

.method public static applyAudioToPlayer(Landroid/content/Context;Landroid/media/MediaPlayer;)V
    .registers 5
    if-eqz p0, :cond_3a
    if-nez p1, :cond_5
    goto :goto_3a
    :cond_5
    :try_start_5
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isMuted(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :cond_e
    const/4 v0, 0x0
    goto :goto_35
    :cond_e
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->getVolume(Landroid/content/Context;)I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x42c80000  # 100.0f
    div-float/2addr v0, v1
    sget-boolean v1, Lcom/doola/foxstream/BgControlsHelper;->sRecordingActive:Z
    if-eqz v1, :cond_24
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isRecMuteMode(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :cond_20
    const/4 v0, 0x0
    goto :goto_35
    :cond_20
    const v1, 0x3e4ccccd  # 0.20f
    mul-float/2addr v0, v1
    :cond_24
    sget-boolean v1, Lcom/doola/foxstream/BgControlsHelper;->sPlaybackActive:Z
    if-eqz v1, :cond_35
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isPlayMuteMode(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :cond_31
    const/4 v0, 0x0
    goto :goto_35
    :cond_31
    const v1, 0x3e4ccccd  # 0.20f
    mul-float/2addr v0, v1
    :cond_35
    :goto_35
    invoke-virtual {p1, v0, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_39} :catch_3a
    :catch_3a
    :cond_3a
    :goto_3a
    return-void
.end method

.method public static applyAudioToAll(Landroid/content/Context;)V
    .registers 5
    if-nez p0, :cond_3
    return-void
    :cond_3
    :try_start_3
    sget-object v0, Lcom/doola/foxstream/BgControlsHelper;->sPlayers:Ljava/util/ArrayList;
    monitor-enter v0
    :try_start_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -0x1
    :goto_b
    if-ltz v1, :cond_22
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/ref/WeakReference;
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/media/MediaPlayer;
    if-nez v2, :cond_1e
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    goto :goto_20
    :cond_1e
    invoke-static {p0, v2}, Lcom/doola/foxstream/BgControlsHelper;->applyAudioToPlayer(Landroid/content/Context;Landroid/media/MediaPlayer;)V
    :goto_20
    add-int/lit8 v1, v1, -0x1
    goto :goto_b
    :cond_22
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_25
    goto :goto_29
    :catchall_25
    move-exception v1
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25
    :try_start_28
    throw v1
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_29} :catch_29
    :catch_29
    :goto_29
    return-void
.end method

.method public static onRecordingStarted(Landroid/content/Context;)V
    .registers 2
    const/4 v0, 0x1
    sput-boolean v0, Lcom/doola/foxstream/BgControlsHelper;->sRecordingActive:Z
    if-eqz p0, :cond_7
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->applyAudioToAll(Landroid/content/Context;)V
    :cond_7
    return-void
.end method

.method public static onRecordingEnded(Landroid/content/Context;)V
    .registers 2
    const/4 v0, 0x0
    sput-boolean v0, Lcom/doola/foxstream/BgControlsHelper;->sRecordingActive:Z
    if-eqz p0, :cond_7
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->applyAudioToAll(Landroid/content/Context;)V
    :cond_7
    return-void
.end method

.method public static onPlaybackStarted(Landroid/content/Context;)V
    .registers 2
    const/4 v0, 0x1
    sput-boolean v0, Lcom/doola/foxstream/BgControlsHelper;->sPlaybackActive:Z
    if-eqz p0, :cond_7
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->applyAudioToAll(Landroid/content/Context;)V
    :cond_7
    return-void
.end method

.method public static onPlaybackEnded(Landroid/content/Context;)V
    .registers 2
    const/4 v0, 0x0
    sput-boolean v0, Lcom/doola/foxstream/BgControlsHelper;->sPlaybackActive:Z
    if-eqz p0, :cond_7
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->applyAudioToAll(Landroid/content/Context;)V
    :cond_7
    return-void
.end method

.method private static findVideoView(Landroid/app/Activity;Z)Landroid/widget/VideoView;
    .registers 5
    const/4 v0, 0x0
    if-nez p0, :cond_4
    return-object v0
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    if-eqz p1, :cond_d
    const-string v2, "ms_home_background_video"
    goto :goto_f
    :cond_d
    const-string v2, "conversation_background_video"
    :goto_f
    const-string p1, "id"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v2, p1, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    const/4 v0, 0x0
    if-eqz v1, :cond_25
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    instance-of v2, v1, Landroid/widget/VideoView;
    if-eqz v2, :cond_25
    move-object v0, v1
    check-cast v0, Landroid/widget/VideoView;
    :cond_25
    return-object v0
.end method

.method private static ensureHostContainer(Landroid/app/Activity;Landroid/widget/VideoView;)Landroid/view/ViewGroup;
    .registers 4
    const/4 v0, 0x0
    if-eqz p1, :cond_f
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of p0, v1, Landroid/view/ViewGroup;
    if-eqz p0, :cond_f
    move-object v0, v1
    check-cast v0, Landroid/view/ViewGroup;
    :cond_f
    return-object v0
.end method

.method private static decodeSampledBitmap(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .registers 11
    const/4 v0, 0x0
    if-eqz p0, :cond_60
    if-nez p1, :cond_6
    goto :goto_60
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    new-instance v2, Landroid/graphics/BitmapFactory$Options;
    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v3, 0x1
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v4
    if-nez v4, :cond_18
    return-object v0
    :cond_18
    invoke-static {v4, v0, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    const/4 v7, 0x1
    const/16 v8, 0x5a0
    :goto_24
    div-int v4, v5, v7
    if-gt v4, v8, :cond_2c
    div-int v4, v6, v7
    if-le v4, v8, :cond_2f
    :cond_2c
    mul-int/lit8 v7, v7, 0x2
    goto :goto_24
    :cond_2f
    new-instance v2, Landroid/graphics/BitmapFactory$Options;
    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V
    iput v7, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v4
    if-nez v4, :cond_3c
    return-object v0
    :cond_3c
    invoke-static {v4, v0, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v0
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_43} :catch_44
    return-object v0
    :catch_44
    const/4 v0, 0x0
    :cond_60
    :goto_60
    return-object v0
.end method

.method public static applyBackgroundState(Landroid/app/Activity;Z)V
    .registers 10
    if-nez p0, :cond_3
    return-void
    :cond_3
    :try_start_3
    invoke-static {p0, p1}, Lcom/doola/foxstream/BgControlsHelper;->findVideoView(Landroid/app/Activity;Z)Landroid/widget/VideoView;
    move-result-object v0
    if-nez v0, :cond_d
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->applyBrightnessOverlay(Landroid/app/Activity;)V
    return-void
    :cond_d
    invoke-static {p0, v0}, Lcom/doola/foxstream/BgControlsHelper;->ensureHostContainer(Landroid/app/Activity;Landroid/widget/VideoView;)Landroid/view/ViewGroup;
    move-result-object v1
    if-nez v1, :cond_17
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->applyBrightnessOverlay(Landroid/app/Activity;)V
    return-void
    :cond_17
    invoke-static {p0, p1}, Lcom/doola/foxstream/BgControlsHelper;->getBackgroundMode(Landroid/content/Context;Z)Ljava/lang/String;
    move-result-object v2
    invoke-static {p0, p1}, Lcom/doola/foxstream/BgControlsHelper;->getSavedMediaUri(Landroid/content/Context;Z)Ljava/lang/String;
    move-result-object v3
    const-string v4, "default"
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :cond_31
    if-eqz v3, :cond_31
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :cond_31
    const-string v2, "video"
    :cond_31
    const-string v4, "doola_bg_image_view"
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v5
    const-string v6, "video"
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    const/16 v7, 0x8
    if-eqz v6, :cond_66
    if-eqz v3, :cond_66
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z
    move-result v6
    if-nez v6, :cond_66
    if-eqz v5, :cond_4c
    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V
    :cond_4c
    const/high16 v4, -0x1000000
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    const/4 v5, 0x0
    if-eqz v4, :cond_62
    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z
    move-result v4
    if-eqz v4, :cond_62
    invoke-virtual {v0, v5}, Landroid/widget/VideoView;->setVisibility(I)V
    goto :goto_c6
    :cond_62
    invoke-virtual {v0, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v4
    invoke-virtual {v0, v4}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V
    invoke-virtual {v0, v5}, Landroid/widget/VideoView;->setVisibility(I)V
    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V
    goto :goto_c6
    :cond_66
    :try_start_66
    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_69
    .catch Ljava/lang/Throwable; {:try_start_66 .. :try_end_69} :catch_6a
    :catch_6a
    const/4 v6, 0x0
    invoke-virtual {v0, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v0, v7}, Landroid/widget/VideoView;->setVisibility(I)V
    const-string v6, "image"
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :cond_a2
    if-eqz v3, :cond_a2
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z
    move-result v6
    if-nez v6, :cond_a2
    const/high16 v6, -0x1000000
    invoke-virtual {v1, v6}, Landroid/view/View;->setBackgroundColor(I)V
    instance-of v6, v5, Landroid/widget/ImageView;
    if-nez v6, :cond_8c
    new-instance v5, Landroid/widget/ImageView;
    invoke-direct {v5, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v5, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v6, -0x1
    invoke-direct {v4, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    const/4 v6, 0x0
    invoke-virtual {v1, v5, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :cond_8c
    check-cast v5, Landroid/widget/ImageView;
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isVideoFitMode(Landroid/content/Context;)Z
    move-result v4
    if-eqz v4, :cond_93
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    goto :goto_95
    :cond_93
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    :goto_95
    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v4
    invoke-static {p0, v4}, Lcom/doola/foxstream/BgControlsHelper;->decodeSampledBitmap(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    move-result-object v6
    if-eqz v6, :cond_9e
    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    goto :goto_a0
    :cond_9e
    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V
    :goto_a0
    const/4 v4, 0x0
    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setVisibility(I)V
    goto :goto_c6
    :cond_a2
    if-eqz v5, :cond_a7
    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V
    :cond_a7
    const-string v4, "dark"
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :cond_b4
    const v4, -0xf1e9df
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V
    goto :goto_c6
    :cond_b4
    const-string v4, "light"
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :cond_c2
    const v4, -0xa0806
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V
    goto :goto_c6
    :cond_c2
    const/4 v4, 0x0
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V
    :goto_c6
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->applyBrightnessOverlay(Landroid/app/Activity;)V
    :try_end_ca
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_ca} :catch_cb
    :catch_cb
    return-void
.end method

.method public static applyBrightnessOverlay(Landroid/app/Activity;)V
    .registers 11
    if-nez p0, :cond_3
    return-void
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v3, "id"
    const-string v2, "conversation_background_video"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    const/4 v4, 0x0
    if-eqz v2, :cond_1a
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    :cond_1a
    if-nez v4, :cond_28
    const-string v2, "ms_home_background_video"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :cond_28
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    :cond_28
    if-nez v4, :cond_44
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v1
    if-eqz v1, :cond_44
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :cond_44
    const-string v3, "yesii_home_video"
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v4
    if-nez v4, :cond_44
    const-string v3, "yesii_convo_video"
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v4
    :cond_44
    if-nez v4, :cond_47
    return-void
    :cond_47
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v3, v1, Landroid/view/ViewGroup;
    if-nez v3, :cond_50
    return-void
    :cond_50
    check-cast v1, Landroid/view/ViewGroup;
    const-string v3, "doola_bg_dim_overlay"
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v5
    if-nez v5, :cond_78
    new-instance v5, Landroid/view/View;
    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-virtual {v5, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v5, v6}, Landroid/view/View;->setFocusable(Z)V
    new-instance v6, Landroid/view/ViewGroup$LayoutParams;
    const/4 v7, -0x1
    invoke-direct {v6, v7, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v7
    add-int/lit8 v7, v7, 0x1
    invoke-virtual {v1, v5, v7, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :cond_78
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->getBrightness(Landroid/content/Context;)I
    move-result v0
    rsub-int/lit8 v0, v0, 0x64
    mul-int/lit8 v0, v0, 0x2
    if-gez v0, :cond_84
    const/4 v0, 0x0
    :cond_84
    const/16 v1, 0xdc
    if-le v0, v1, :cond_8a
    const/16 v0, 0xdc
    :cond_8a
    shl-int/lit8 v0, v0, 0x18
    invoke-virtual {v5, v0}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_8f} :catch_90
    :catch_90
    return-void
.end method

.method public static pickMedia(Landroid/app/Activity;Z)V
    .registers 6
    if-nez p0, :cond_3
    return-void
    :cond_3
    :try_start_3
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "*/*"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const/4 v1, 0x2
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0x0
    const-string v3, "image/*"
    aput-object v3, v1, v2
    const/4 v2, 0x1
    const-string v3, "video/*"
    aput-object v3, v1, v2
    const-string v2, "android.intent.extra.MIME_TYPES"
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x41
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    if-eqz p1, :cond_2c
    const/16 v1, 0x2f2
    goto :goto_2e
    :cond_2c
    const/16 v1, 0x2f1
    :goto_2e
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_31} :catch_32
    :catch_32
    return-void
.end method

.method public static pickImageWallpaper(Landroid/app/Activity;)V
    .registers 2
    const/4 v0, 0x0
    invoke-static {p0, v0}, Lcom/doola/foxstream/BgControlsHelper;->pickMedia(Landroid/app/Activity;Z)V
    return-void
.end method

.method private static isVideoUri(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 5
    const/4 v0, 0x0
    if-eqz p0, :cond_3a
    if-nez p1, :cond_6
    goto :goto_3a
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :cond_18
    const-string v2, "video/"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :cond_18
    const/4 v0, 0x1
    return v0
    :cond_18
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :cond_3a
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1
    const-string v2, ".mp4"
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :cond_38
    const-string v2, ".mkv"
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :cond_38
    const-string v2, ".webm"
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :cond_38
    const-string v2, ".mov"
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :cond_3a
    :cond_38
    const/4 v0, 0x1
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_3a} :catch_3a
    :catch_3a
    :cond_3a
    :goto_3a
    return v0
.end method

.method public static handleMediaPickResult(Landroid/app/Activity;Landroid/content/Intent;Z)V
    .registers 8
    if-eqz p0, :cond_4c
    if-nez p1, :cond_5
    goto :goto_4c
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-nez v0, :cond_c
    return-void
    :cond_c
    invoke-static {p0, v0}, Lcom/doola/foxstream/BgControlsHelper;->isVideoUri(Landroid/content/Context;Landroid/net/Uri;)Z
    move-result v1
    const/4 v2, 0x0
    :try_start_11
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const/4 v4, 0x1
    invoke-virtual {v3, v0, v4}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    const/4 v2, 0x1
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_1a} :catch_1b
    goto :goto_1c
    :catch_1b
    const/4 v2, 0x0
    :goto_1c
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v3
    if-nez v2, :cond_34
    if-eqz v3, :cond_34
    const-string v4, "file://"
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :cond_34
    new-instance v2, Ljava/lang/Thread;
    new-instance v3, Lcom/doola/foxstream/BgControlsHelper$MediaCopyRunnable;
    invoke-direct {v3, p0, v0, p2, v1}, Lcom/doola/foxstream/BgControlsHelper$MediaCopyRunnable;-><init>(Landroid/app/Activity;Landroid/net/Uri;ZZ)V
    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    return-void
    :cond_34
    if-eqz v1, :cond_39
    const-string v1, "video"
    goto :goto_3b
    :cond_39
    const-string v1, "image"
    :goto_3b
    invoke-static {p0, p2, v1, v3}, Lcom/doola/foxstream/BgControlsHelper;->saveMediaState(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V
    invoke-static {p0, p2}, Lcom/doola/foxstream/BgControlsHelper;->applyBackgroundState(Landroid/app/Activity;Z)V
    const-string v1, "\u062a\u0645 \u062a\u062d\u062f\u064a\u062b \u0627\u0644\u062e\u0644\u0641\u064a\u0629 \u0628\u0646\u062c\u0627\u062d \u2728"
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_4c} :catch_4c
    :catch_4c
    :cond_4c
    :goto_4c
    return-void
.end method

.method public static handleImagePickResult(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 3
    const/4 v0, 0x0
    invoke-static {p0, p1, v0}, Lcom/doola/foxstream/BgControlsHelper;->handleMediaPickResult(Landroid/app/Activity;Landroid/content/Intent;Z)V
    return-void
.end method

.method public static styleOptionButton(Landroid/widget/TextView;Z)V
    .registers 6
    if-nez p0, :cond_3
    return-void
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/16 v2, 0xc
    invoke-static {v0, v2}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v2, 0x1
    invoke-static {v0, v2}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v0
    if-eqz p1, :cond_2c
    const/4 v2, -0x1
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const v2, -0xf57b01
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const v2, -0xb83801
    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    goto :goto_3a
    :cond_2c
    const v2, -0x382818
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const v2, -0xe3d7cd
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const v2, 0x33ffffff
    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    :goto_3a
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private static makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 6
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v1, 0x41400000  # 12.0f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V
    const/4 v1, 0x1
    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    const/16 v1, 0xa
    invoke-static {p0, v1}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v1
    const/16 v2, 0xb
    invoke-static {p0, v2}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v2
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-static {v0, p2}, Lcom/doola/foxstream/BgControlsHelper;->styleOptionButton(Landroid/widget/TextView;Z)V
    return-object v0
.end method

.method public static updateMuteButtonUI(Landroid/widget/TextView;Z)V
    .registers 5
    if-nez p0, :cond_3
    return-void
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/16 v2, 0xc
    invoke-static {v0, v2}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v2, 0x1
    invoke-static {v0, v2}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v0
    if-eqz p1, :cond_2f
    const-string v2, "\ud83d\udd07 \u0645\u0643\u062a\u0648\u0645"
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v2, -0x54a0b
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const v2, 0x33ff5f55
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const v2, 0x66ff5f55
    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    goto :goto_41
    :cond_2f
    const-string v2, "\ud83d\udd0a \u0645\u0641\u0639\u0651\u0644"
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v2, -0xf57b01
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const v2, 0x220a84ff
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const v2, 0x660a84ff
    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    :goto_41
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public static injectControls(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3
    const/4 v0, 0x0
    invoke-static {p0, p1, v0}, Lcom/doola/foxstream/BgControlsHelper;->injectControls(Landroid/app/Activity;Landroid/view/View;Z)V
    return-void
.end method

.method public static injectControls(Landroid/app/Activity;Landroid/view/View;Z)V
    .registers 12
    if-eqz p0, :cond_90
    if-nez p1, :cond_5
    goto/16 :goto_90
    :cond_5
    :try_start_5
    const-string v0, "doola_bg_controls_host"
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :cond_11
    check-cast v0, Landroid/view/ViewGroup;
    goto :goto_19
    :cond_11
    instance-of v1, p1, Landroid/view/ViewGroup;
    if-nez v1, :cond_16
    return-void
    :cond_16
    move-object v0, p1
    check-cast v0, Landroid/view/ViewGroup;
    :goto_19
    const-string v1, "doola_bg_controls_card"
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :cond_24
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :cond_24
    new-instance v2, Landroid/widget/ScrollView;
    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    const/4 v1, 0x0
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x1
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v4, 0xe
    invoke-static {p0, v4}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v1, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v5, -0xf1e9df
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v5, 0x12
    invoke-static {p0, v5}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v5
    int-to-float v5, v5
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-static {p0, v3}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v5
    const v6, 0x26ffffff
    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v4, Landroid/widget/TextView;
    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v5, "\u2728 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062e\u0644\u0641\u064a\u0629 \u0648\u0627\u0644\u0635\u0648\u062a \u2022 DO WhatsApp"
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v5, 0x41600000  # 14.0f
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V
    const/4 v5, -0x1
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-static {v3}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x2
    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v7, 0xc
    invoke-static {p0, v7}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v7
    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v1, v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-static {p0, v1, p2}, Lcom/doola/foxstream/BgControlsHelper;->addBackgroundSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    invoke-static {p0, v1}, Lcom/doola/foxstream/BgControlsHelper;->addDisplayModeSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    invoke-static {p0, v1}, Lcom/doola/foxstream/BgControlsHelper;->addBrightnessSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    invoke-static {p0, v1}, Lcom/doola/foxstream/BgControlsHelper;->addAudioSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    invoke-static {p0, v1}, Lcom/doola/foxstream/BgControlsHelper;->addAudioPolicySections(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v3, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v4, 0x8
    invoke-static {p0, v4}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_8f} :catch_90
    :catch_90
    :cond_90
    :goto_90
    return-void
.end method

.method private static makeSectionBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .registers 5
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v1, 0xc
    invoke-static {p0, v1}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v1
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v2, -0xebddd5
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v2, 0xe
    invoke-static {p0, v2}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-object v0
.end method

.method private static addSectionHeader(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 6
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v1, 0x41480000  # 12.5f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V
    const v1, -0x645138
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v1, 0x1
    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 p2, -0x2
    invoke-direct {v1, v2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v2, 0x8
    invoke-static {p0, v2}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static addBoxToParent(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    .registers 6
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -0x1
    const/4 v2, -0x2
    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v1, 0xa
    invoke-static {p0, v1}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {p1, p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static addTwoBtnRow(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Z)V
    .registers 11
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v2, 0x6
    invoke-static {p0, v2}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    const/high16 v5, 0x3f800000  # 1.0f
    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v3, v1, v1, v2, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, p2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v0, p3, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -0x1
    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    if-eqz p4, :cond_28
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    :cond_28
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static addBackgroundSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .registers 13
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->makeSectionBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    const-string v1, "\ud83c\udfa8 \u0646\u0648\u0639 \u0627\u0644\u062e\u0644\u0641\u064a\u0629 \u2022 Background"
    invoke-static {p0, v0, v1}, Lcom/doola/foxstream/BgControlsHelper;->addSectionHeader(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    invoke-static {p0, p2}, Lcom/doola/foxstream/BgControlsHelper;->getBackgroundMode(Landroid/content/Context;Z)Ljava/lang/String;
    move-result-object v1
    const-string v2, "default"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    const-string v4, "dark"
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    const-string v5, "light"
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    const-string v6, "video"
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :cond_2c
    const-string v6, "image"
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    :cond_2c
    const-string v1, "\u0627\u0641\u062a\u0631\u0627\u0636\u064a \u2022 Default"
    invoke-static {p0, v1, v3}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v3
    const-string v1, "\u062f\u0627\u0643\u0646 \u2022 Dark"
    invoke-static {p0, v1, v4}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v4
    const-string v1, "\u0641\u0627\u062a\u062d \u2022 Light"
    invoke-static {p0, v1, v5}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v5
    const-string v1, "\u0631\u0641\u0639 \u0635\u0648\u0631\u0629 \u0623\u0648 \u0641\u064a\u062f\u064a\u0648 \u2022 Media"
    invoke-static {p0, v1, v6}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v6
    const/4 v1, 0x1
    invoke-static {p0, v0, v3, v4, v1}, Lcom/doola/foxstream/BgControlsHelper;->addTwoBtnRow(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Z)V
    const/4 v7, 0x0
    invoke-static {p0, v0, v5, v6, v7}, Lcom/doola/foxstream/BgControlsHelper;->addTwoBtnRow(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Z)V
    const/4 v8, 0x4
    new-array v8, v8, [Landroid/widget/TextView;
    aput-object v3, v8, v7
    aput-object v4, v8, v1
    const/4 v7, 0x2
    aput-object v5, v8, v7
    const/4 v7, 0x3
    aput-object v6, v8, v7
    new-instance v9, Lcom/doola/foxstream/BgControlsHelper$BgModeClick;
    invoke-direct {v9, p0, p2, v2, v8}, Lcom/doola/foxstream/BgControlsHelper$BgModeClick;-><init>(Landroid/app/Activity;ZLjava/lang/String;[Landroid/widget/TextView;)V
    invoke-virtual {v3, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v9, Lcom/doola/foxstream/BgControlsHelper$BgModeClick;
    const-string v2, "dark"
    invoke-direct {v9, p0, p2, v2, v8}, Lcom/doola/foxstream/BgControlsHelper$BgModeClick;-><init>(Landroid/app/Activity;ZLjava/lang/String;[Landroid/widget/TextView;)V
    invoke-virtual {v4, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v9, Lcom/doola/foxstream/BgControlsHelper$BgModeClick;
    const-string v2, "light"
    invoke-direct {v9, p0, p2, v2, v8}, Lcom/doola/foxstream/BgControlsHelper$BgModeClick;-><init>(Landroid/app/Activity;ZLjava/lang/String;[Landroid/widget/TextView;)V
    invoke-virtual {v5, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v9, Lcom/doola/foxstream/BgControlsHelper$BgModeClick;
    const-string v2, "upload"
    invoke-direct {v9, p0, p2, v2, v8}, Lcom/doola/foxstream/BgControlsHelper$BgModeClick;-><init>(Landroid/app/Activity;ZLjava/lang/String;[Landroid/widget/TextView;)V
    invoke-virtual {v6, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-static {p0, p1, v0}, Lcom/doola/foxstream/BgControlsHelper;->addBoxToParent(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    return-void
.end method

.method private static addDisplayModeSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 9
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->makeSectionBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    const-string v1, "\ud83d\udcd0 \u0648\u0636\u0639 \u0639\u0631\u0636 \u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u2022 Display Mode"
    invoke-static {p0, v0, v1}, Lcom/doola/foxstream/BgControlsHelper;->addSectionHeader(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isVideoFitMode(Landroid/content/Context;)Z
    move-result v1
    xor-int/lit8 v2, v1, 0x1
    const-string v3, "\u0627\u062d\u062a\u0648\u0627\u0621 \u0627\u0644\u0623\u0628\u0639\u0627\u062f \u2022 Fit"
    invoke-static {p0, v3, v1}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v3
    const-string v4, "\u0645\u0644\u0621 \u0627\u0644\u0634\u0627\u0634\u0629 \u2022 Fill"
    invoke-static {p0, v4, v2}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v4
    const/4 v5, 0x0
    invoke-static {p0, v0, v3, v4, v5}, Lcom/doola/foxstream/BgControlsHelper;->addTwoBtnRow(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Z)V
    new-instance v6, Lcom/doola/foxstream/BgControlsHelper$DisplayModeClick;
    const/4 v1, 0x1
    invoke-direct {v6, p0, v1, v3, v4}, Lcom/doola/foxstream/BgControlsHelper$DisplayModeClick;-><init>(Landroid/app/Activity;ZLandroid/widget/TextView;Landroid/widget/TextView;)V
    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v6, Lcom/doola/foxstream/BgControlsHelper$DisplayModeClick;
    invoke-direct {v6, p0, v5, v3, v4}, Lcom/doola/foxstream/BgControlsHelper$DisplayModeClick;-><init>(Landroid/app/Activity;ZLandroid/widget/TextView;Landroid/widget/TextView;)V
    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-static {p0, p1, v0}, Lcom/doola/foxstream/BgControlsHelper;->addBoxToParent(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    return-void
.end method

.method private static addBrightnessSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 11
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->makeSectionBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    new-instance v3, Landroid/widget/TextView;
    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v4, "\u2600\ufe0f \u0633\u0637\u0648\u0639 \u0627\u0644\u062e\u0644\u0641\u064a\u0629"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41480000  # 12.5f
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v5, -0x645138
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x2
    const/high16 v7, 0x3f800000  # 1.0f
    invoke-direct {v5, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v1, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->getBrightness(Landroid/content/Context;)I
    move-result v3
    new-instance v5, Landroid/widget/TextView;
    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v8, "%"
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, -0xf57b01
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, -0x1
    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/SeekBar;
    invoke-direct {v1, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
    const/16 v4, 0x64
    invoke-virtual {v1, v4}, Landroid/widget/ProgressBar;->setMax(I)V
    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgress(I)V
    new-instance v3, Lcom/doola/foxstream/BgControlsHelper$BrightnessSeekListener;
    invoke-direct {v3, p0, v5}, Lcom/doola/foxstream/BgControlsHelper$BrightnessSeekListener;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v3, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v4, 0x4
    invoke-static {p0, v4}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v3, v2, v4, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-static {p0, p1, v0}, Lcom/doola/foxstream/BgControlsHelper;->addBoxToParent(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    return-void
.end method

.method private static addAudioSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 12
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->makeSectionBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v3, 0x10
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V
    new-instance v3, Landroid/widget/TextView;
    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v4, "\ud83d\udd0a \u0635\u0648\u062a \u0627\u0644\u0641\u064a\u062f\u064a\u0648"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41480000  # 12.5f
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v5, -0x645138
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x2
    const/high16 v7, 0x3f800000  # 1.0f
    invoke-direct {v5, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v1, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->getVolume(Landroid/content/Context;)I
    move-result v3
    new-instance v5, Landroid/widget/TextView;
    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v8, "%"
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, -0xf57b01
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V
    const/16 v4, 0x8
    invoke-static {p0, v4}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v5, v2, v2, v4, v2}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    new-instance v4, Landroid/widget/TextView;
    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/high16 v7, 0x41380000  # 11.5f
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V
    const/16 v7, 0xa
    invoke-static {p0, v7}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v7
    const/4 v8, 0x5
    invoke-static {p0, v8}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v8
    invoke-virtual {v4, v7, v8, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isMuted(Landroid/content/Context;)Z
    move-result v7
    invoke-static {v4, v7}, Lcom/doola/foxstream/BgControlsHelper;->updateMuteButtonUI(Landroid/widget/TextView;Z)V
    new-instance v7, Lcom/doola/foxstream/BgControlsHelper$MuteClick;
    invoke-direct {v7, p0, v4}, Lcom/doola/foxstream/BgControlsHelper$MuteClick;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    invoke-virtual {v4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v8, -0x1
    invoke-direct {v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v1, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Landroid/widget/SeekBar;
    invoke-direct {v1, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
    const/16 v7, 0x64
    invoke-virtual {v1, v7}, Landroid/widget/ProgressBar;->setMax(I)V
    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgress(I)V
    new-instance v3, Lcom/doola/foxstream/BgControlsHelper$VolumeSeekListener;
    invoke-direct {v3, p0, v5, v4}, Lcom/doola/foxstream/BgControlsHelper$VolumeSeekListener;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v4, 0x4
    invoke-static {p0, v4}, Lcom/doola/foxstream/BgControlsHelper;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v3, v2, v4, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-static {p0, p1, v0}, Lcom/doola/foxstream/BgControlsHelper;->addBoxToParent(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    return-void
.end method

.method private static addAudioPolicySections(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 12
    # 1) Recording Voice Policy (independent)
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->makeSectionBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    const-string v1, "\ud83c\udfa4 \u0623\u062b\u0646\u0627\u0621 \u062a\u0633\u062c\u064a\u0644 \u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0629 \u2022 Recording"
    invoke-static {p0, v0, v1}, Lcom/doola/foxstream/BgControlsHelper;->addSectionHeader(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isRecMuteMode(Landroid/content/Context;)Z
    move-result v1
    xor-int/lit8 v2, v1, 0x1
    const-string v3, "\u062e\u0641\u0636 \u0627\u0644\u0635\u0648\u062a \u2022 Lower"
    invoke-static {p0, v3, v2}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v4
    const-string v5, "\u0643\u062a\u0645 \u0643\u0627\u0645\u0644 \u2022 Mute"
    invoke-static {p0, v5, v1}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v6
    const/4 v7, 0x0
    invoke-static {p0, v0, v4, v6, v7}, Lcom/doola/foxstream/BgControlsHelper;->addTwoBtnRow(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Z)V
    const/4 v1, 0x1
    const/4 v8, 0x2
    new-array v9, v8, [Landroid/widget/TextView;
    aput-object v4, v9, v7
    aput-object v6, v9, v1
    new-instance v8, Lcom/doola/foxstream/BgControlsHelper$AudioPolicyClick;
    invoke-direct {v8, p0, v7, v7, v9}, Lcom/doola/foxstream/BgControlsHelper$AudioPolicyClick;-><init>(Landroid/app/Activity;ZZ[Landroid/widget/TextView;)V
    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v8, Lcom/doola/foxstream/BgControlsHelper$AudioPolicyClick;
    invoke-direct {v8, p0, v7, v1, v9}, Lcom/doola/foxstream/BgControlsHelper$AudioPolicyClick;-><init>(Landroid/app/Activity;ZZ[Landroid/widget/TextView;)V
    invoke-virtual {v6, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-static {p0, p1, v0}, Lcom/doola/foxstream/BgControlsHelper;->addBoxToParent(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    # 2) Playback Voice Policy (independent)
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->makeSectionBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    move-result-object v0
    const-string v2, "\ud83c\udfa7 \u0623\u062b\u0646\u0627\u0621 \u062a\u0634\u063a\u064a\u0644 \u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0629 \u2022 Playback"
    invoke-static {p0, v0, v2}, Lcom/doola/foxstream/BgControlsHelper;->addSectionHeader(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    invoke-static {p0}, Lcom/doola/foxstream/BgControlsHelper;->isPlayMuteMode(Landroid/content/Context;)Z
    move-result v2
    xor-int/lit8 v4, v2, 0x1
    invoke-static {p0, v3, v4}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v4
    invoke-static {p0, v5, v2}, Lcom/doola/foxstream/BgControlsHelper;->makeOptionButton(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    move-result-object v6
    invoke-static {p0, v0, v4, v6, v7}, Lcom/doola/foxstream/BgControlsHelper;->addTwoBtnRow(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Z)V
    const/4 v8, 0x2
    new-array v9, v8, [Landroid/widget/TextView;
    aput-object v4, v9, v7
    aput-object v6, v9, v1
    new-instance v8, Lcom/doola/foxstream/BgControlsHelper$AudioPolicyClick;
    invoke-direct {v8, p0, v1, v7, v9}, Lcom/doola/foxstream/BgControlsHelper$AudioPolicyClick;-><init>(Landroid/app/Activity;ZZ[Landroid/widget/TextView;)V
    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v8, Lcom/doola/foxstream/BgControlsHelper$AudioPolicyClick;
    invoke-direct {v8, p0, v1, v1, v9}, Lcom/doola/foxstream/BgControlsHelper$AudioPolicyClick;-><init>(Landroid/app/Activity;ZZ[Landroid/widget/TextView;)V
    invoke-virtual {v6, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-static {p0, p1, v0}, Lcom/doola/foxstream/BgControlsHelper;->addBoxToParent(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    return-void
.end method
