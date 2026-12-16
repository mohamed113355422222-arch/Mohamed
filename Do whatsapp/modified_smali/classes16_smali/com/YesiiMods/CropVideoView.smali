.class public Lcom/YesiiMods/CropVideoView;
.super Landroid/widget/VideoView;


# instance fields
.field public videoHeight:I

.field public videoWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_d

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/VideoView;->setAudioFocusRequest(I)V

    :cond_d
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 8

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    iget v2, p0, Lcom/YesiiMods/CropVideoView;->videoWidth:I

    iget v3, p0, Lcom/YesiiMods/CropVideoView;->videoHeight:I

    if-lez v0, :cond_24

    if-lez v1, :cond_24

    if-lez v2, :cond_24

    if-lez v3, :cond_24

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v0, v1, v2, v3}, Lcom/doola/foxstream/BgControlsHelper;->measureVideo(Landroid/content/Context;IIII)[I

    move-result-object v4

    const/4 v0, 0x0

    aget v0, v4, v0

    const/4 v1, 0x1

    aget v1, v4, v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void

    :cond_24
    invoke-super {p0, p1, p2}, Landroid/widget/VideoView;->onMeasure(II)V

    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 3

    invoke-super {p0, p1}, Landroid/widget/VideoView;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_8

    invoke-virtual {p0}, Lcom/YesiiMods/CropVideoView;->start()V

    :cond_8
    return-void
.end method
