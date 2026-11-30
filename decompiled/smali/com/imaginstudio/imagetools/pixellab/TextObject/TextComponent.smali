.class public Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
.super Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;
.source "TextComponent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;,
        Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;
    }
.end annotation


# static fields
.field public static final FILL_TYPE_COLOR:I = 0x1

.field public static final FILL_TYPE_GRADIENT:I = 0x2

.field public static final threeD_TYPE_OBLIQUE:I = 0x3

.field public static final threeD_TYPE_PERSPECTIVE:I = 0x1


# instance fields
.field DRAG_ID_MAX_WIDTHER:I

.field DRAG_ID_RESIZER:I

.field DRAG_ID_ROTATE:I

.field DRAG_ID_WHOLE:I

.field private EmbossAmbient:I

.field private EmbossBevel:I

.field private EmbossEnabled:Z

.field private EmbossHardness:I

.field private EmbossIncludeStroke:Z

.field private EmbossIntensity:I

.field private EmbossLightAngle:I

.field SelectListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;

.field public angle:I

.field public assigned_id:I

.field private background_addHorizontalL:F

.field private background_addHorizontalR:F

.field private background_addVerticalB:F

.field private background_addVerticalT:F

.field private background_border_radius:I

.field private background_color:I

.field private background_fill_type:I

.field background_usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field public bezierMaskBundle:Landroid/os/Bundle;

.field public bezierMaskEnabled:Z

.field public bezierMaskIn:Z

.field private bezierMaskPath:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private bezierMaskRect:Landroid/graphics/RectF;

.field bigBallRadius:F

.field private bitmap_3d_cache:Landroid/graphics/Bitmap;

.field private bitmap_cache:Landroid/graphics/Bitmap;

.field private bitmap_cache_reflection:Landroid/graphics/Bitmap;

.field private bitmap_shadow_3d:Landroid/graphics/Bitmap;

.field private bitmap_shadow_outer:Landroid/graphics/Bitmap;

.field private bitmap_shadow_outer_reflection:Landroid/graphics/Bitmap;

.field bottom_padding:I

.field final clickTolerance:F

.field dX:F

.field dY:F

.field final doubleClickDuration:J

.field downX:F

.field downY:F

.field private dragID:I

.field fill_type:I

.field private final floatPrecision:F

.field private frozen:Z

.field hasInnerShadow:Z

.field private hidden:Z

.field private isBackgroundEnabled:Z

.field isCurved:Z

.field private isSelected:Z

.field lastClick:J

.field private layersListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;

.field left_padding:I

.field private locked:Z

.field private mMatrix:Landroid/graphics/Matrix;

.field maxWidther:Landroid/graphics/PointF;

.field private need_redraw:Z

.field private neverEdited:Z

.field oldAngle:I

.field oldMaxW:F

.field oldPosX:F

.field oldPosY:F

.field oldTextSize:F

.field private outer_glow_enabled:Z

.field private outer_shadow_color:I

.field private outer_shadow_dx:I

.field private outer_shadow_dy:I

.field private outer_shadow_enabled:Ljava/lang/Boolean;

.field private outer_shadow_padding:I

.field private outer_shadow_radius:F

.field paint:Landroid/graphics/Paint;

.field paintHandleRotate:Landroid/graphics/Paint;

.field paintHandleRotateBorder:Landroid/graphics/Paint;

.field paintHandles:Landroid/graphics/Paint;

.field paintHandlesBorder:Landroid/graphics/Paint;

.field paintHandlesHighlight:Landroid/graphics/Paint;

.field paintSelected:Landroid/graphics/Paint;

.field paintSelectedBg:Landroid/graphics/Paint;

.field paintSelectedBorder:Landroid/graphics/Paint;

.field private perspectiveEnabled:Z

.field public perspectivePoint1:Landroid/graphics/PointF;

.field public perspectivePoint2:Landroid/graphics/PointF;

.field public perspectivePoint3:Landroid/graphics/PointF;

.field public perspectivePoint4:Landroid/graphics/PointF;

.field previousX:F

.field previousY:F

.field public reference:Ljava/lang/String;

.field public reflectionEnabled:Z

.field public reflection_dy:I

.field renderMode:Z

.field renderScaleF:F

.field resizer:Landroid/graphics/PointF;

.field right_padding:I

.field rotator:Landroid/graphics/PointF;

.field private shadow_3d_color:I

.field private shadow_3d_enabled:Z

.field private shadow_3d_expand:I

.field private shadow_3d_radius:I

.field private shadow_3d_transparency:I

.field private tempDisable3DRots:Z

.field private tempDisablePerspective:Z

.field private tempDisableRot:Z

.field textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

.field public textHeight:I

.field private textOpacity:I

.field private textOpacityShadowInclude:Z

.field private textRotationX:I

.field private textRotationY:I

.field public textWidth:I

.field private textureBmb:Landroid/graphics/Bitmap;

.field textureFlipH:Z

.field textureFlipV:Z

.field textureInRot:I

.field private textureMaintainAspect:Z

.field texturePortion:Landroid/graphics/RectF;

.field private textureScale:I

.field private textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

.field threeDDepth:I

.field threeDDepthColorAutomatic:Z

.field threeDDepthColorFill:I

.field threeDDepthDarken:I

.field threeDDepthFillType:I

.field threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field threeDEnabled:Z

.field threeDLightingEnabled:Z

.field threeDLightingIntensity:I

.field threeDLightingShadow:I

.field threeDLightingSpecularHardness:I

.field threeDObliqueAngle:I

.field threeDQuality:I

.field threeDStokeInclude:Z

.field threeDViewType:I

.field tmpCanvas:Landroid/graphics/Canvas;

.field private tmpHidden:Z

.field tmpPointPost:[F

.field tmpPointPre:[F

.field top_padding:I

.field usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field viewCenter:Landroid/graphics/PointF;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .registers 16

    .line 493
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskIn:Z

    .line 68
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    const/4 v1, 0x0

    .line 69
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    .line 70
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskRect:Landroid/graphics/RectF;

    .line 71
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    const/4 v2, 0x0

    .line 73
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    const/high16 v3, 0x3f800000    # 1.0f

    .line 74
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderScaleF:F

    const/high16 v4, 0x447a0000    # 1000.0f

    .line 78
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->floatPrecision:F

    .line 87
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->neverEdited:Z

    .line 88
    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4}, Landroid/graphics/PointF;-><init>()V

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    .line 92
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    .line 94
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->top_padding:I

    .line 95
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bottom_padding:I

    .line 96
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->left_padding:I

    .line 97
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->right_padding:I

    .line 99
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 101
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    .line 102
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflection_dy:I

    .line 104
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationX:I

    .line 105
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationY:I

    const/16 v4, 0xa

    .line 110
    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v5

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bigBallRadius:F

    .line 112
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5}, Landroid/graphics/Canvas;-><init>()V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    .line 114
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_glow_enabled:Z

    const/high16 v5, 0x41200000    # 10.0f

    .line 116
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_radius:F

    .line 117
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    .line 118
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    const/high16 v5, -0x1000000

    .line 119
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    .line 120
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    .line 122
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 123
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_3d:Landroid/graphics/Bitmap;

    .line 124
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    .line 126
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer_reflection:Landroid/graphics/Bitmap;

    .line 127
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache_reflection:Landroid/graphics/Bitmap;

    .line 129
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    .line 131
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    .line 132
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->need_redraw:Z

    .line 133
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_MAX_WIDTHER:I

    const/4 v6, 0x3

    .line 134
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_ROTATE:I

    const/4 v6, 0x4

    .line 135
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_RESIZER:I

    const/4 v6, 0x2

    .line 136
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_WHOLE:I

    .line 139
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    .line 140
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    .line 141
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelected:Landroid/graphics/Paint;

    .line 142
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    .line 143
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBg:Landroid/graphics/Paint;

    .line 144
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandles:Landroid/graphics/Paint;

    .line 145
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    .line 146
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    .line 147
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    .line 148
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    .line 149
    new-instance v7, Landroid/graphics/PointF;

    invoke-direct {v7}, Landroid/graphics/PointF;-><init>()V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    .line 150
    new-instance v7, Landroid/graphics/PointF;

    invoke-direct {v7}, Landroid/graphics/PointF;-><init>()V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    .line 151
    new-instance v7, Landroid/graphics/PointF;

    invoke-direct {v7}, Landroid/graphics/PointF;-><init>()V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizer:Landroid/graphics/PointF;

    .line 153
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectiveEnabled:Z

    .line 154
    new-instance v7, Landroid/graphics/PointF;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v8}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    .line 155
    new-instance v7, Landroid/graphics/PointF;

    invoke-direct {v7, v3, v8}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    .line 156
    new-instance v7, Landroid/graphics/PointF;

    invoke-direct {v7, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    .line 157
    new-instance v7, Landroid/graphics/PointF;

    invoke-direct {v7, v8, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    .line 159
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    const/4 v3, -0x1

    .line 160
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    .line 163
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hasInnerShadow:Z

    .line 164
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isCurved:Z

    .line 166
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    const/16 v3, 0xb4

    .line 169
    invoke-static {v3, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_color:I

    .line 170
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalL:F

    .line 171
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalR:F

    .line 172
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalT:F

    .line 173
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalB:F

    .line 174
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_border_radius:I

    .line 175
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_fill_type:I

    .line 176
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/16 v3, 0x64

    .line 178
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacity:I

    .line 179
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacityShadowInclude:Z

    .line 180
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossEnabled:Z

    const/16 v3, 0x5a

    .line 181
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossLightAngle:I

    const/16 v3, 0x3c

    .line 182
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIntensity:I

    const/16 v3, 0x32

    .line 183
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossAmbient:I

    const/16 v7, 0x28

    .line 184
    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossHardness:I

    const/16 v9, 0x1e

    .line 185
    iput v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossBevel:I

    .line 186
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIncludeStroke:Z

    .line 192
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    .line 193
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDViewType:I

    const/16 v10, 0x19

    .line 194
    iput v10, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepth:I

    .line 195
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthFillType:I

    const v11, -0xffff01

    .line 196
    iput v11, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorFill:I

    .line 197
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v11}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v11, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 198
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorAutomatic:Z

    .line 199
    iput v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthDarken:I

    .line 200
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDQuality:I

    .line 201
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDStokeInclude:Z

    const/16 v9, 0x2d

    .line 202
    iput v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDObliqueAngle:I

    .line 203
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingEnabled:Z

    const/16 v0, 0x50

    .line 204
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingIntensity:I

    .line 205
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingSpecularHardness:I

    .line 206
    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingShadow:I

    .line 208
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    .line 210
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    .line 212
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42c80000    # 100.0f

    invoke-direct {v0, v8, v8, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->texturePortion:Landroid/graphics/RectF;

    .line 213
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureInRot:I

    .line 214
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipH:Z

    .line 215
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipV:Z

    .line 217
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureScale:I

    .line 218
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureMaintainAspect:Z

    .line 222
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_enabled:Z

    .line 223
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_color:I

    .line 224
    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_transparency:I

    .line 225
    iput v10, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    .line 226
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_expand:I

    .line 423
    const-string v0, "0"

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    .line 425
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    .line 426
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->locked:Z

    .line 427
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpHidden:Z

    .line 840
    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clickTolerance:F

    const-wide/16 v0, 0x0

    .line 841
    iput-wide v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->lastClick:J

    const-wide/16 v0, 0x12c

    .line 842
    iput-wide v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->doubleClickDuration:J

    .line 843
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->downX:F

    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->downY:F

    .line 850
    new-array v0, v6, [F

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPre:[F

    new-array v0, v6, [F

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPost:[F

    .line 494
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->init(Landroid/content/Context;)V

    .line 495
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    .line 496
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setColorFill(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V
    .registers 19

    move-object/from16 v0, p2

    move/from16 v1, p3

    .line 500
    invoke-direct/range {p0 .. p1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 67
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskIn:Z

    .line 68
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    const/4 v3, 0x0

    .line 69
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    .line 70
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskRect:Landroid/graphics/RectF;

    .line 71
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    const/4 v4, 0x0

    .line 73
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    const/high16 v5, 0x3f800000    # 1.0f

    .line 74
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderScaleF:F

    const/high16 v6, 0x447a0000    # 1000.0f

    .line 78
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->floatPrecision:F

    .line 87
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->neverEdited:Z

    .line 88
    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6}, Landroid/graphics/PointF;-><init>()V

    iput-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    .line 92
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    .line 94
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->top_padding:I

    .line 95
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bottom_padding:I

    .line 96
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->left_padding:I

    .line 97
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->right_padding:I

    .line 99
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 101
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    .line 102
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflection_dy:I

    .line 104
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationX:I

    .line 105
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationY:I

    const/16 v6, 0xa

    .line 110
    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v7

    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bigBallRadius:F

    .line 112
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7}, Landroid/graphics/Canvas;-><init>()V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    .line 114
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_glow_enabled:Z

    const/high16 v7, 0x41200000    # 10.0f

    .line 116
    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_radius:F

    .line 117
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    .line 118
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    const/high16 v7, -0x1000000

    .line 119
    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    .line 120
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    .line 122
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 123
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_3d:Landroid/graphics/Bitmap;

    .line 124
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    .line 126
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer_reflection:Landroid/graphics/Bitmap;

    .line 127
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache_reflection:Landroid/graphics/Bitmap;

    .line 129
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    .line 131
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iput-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    .line 132
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->need_redraw:Z

    .line 133
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_MAX_WIDTHER:I

    const/4 v8, 0x3

    .line 134
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_ROTATE:I

    const/4 v8, 0x4

    .line 135
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_RESIZER:I

    const/4 v8, 0x2

    .line 136
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_WHOLE:I

    .line 139
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    .line 140
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    .line 141
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelected:Landroid/graphics/Paint;

    .line 142
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    .line 143
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBg:Landroid/graphics/Paint;

    .line 144
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandles:Landroid/graphics/Paint;

    .line 145
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    .line 146
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    .line 147
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    .line 148
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    .line 149
    new-instance v9, Landroid/graphics/PointF;

    invoke-direct {v9}, Landroid/graphics/PointF;-><init>()V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    .line 150
    new-instance v9, Landroid/graphics/PointF;

    invoke-direct {v9}, Landroid/graphics/PointF;-><init>()V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    .line 151
    new-instance v9, Landroid/graphics/PointF;

    invoke-direct {v9}, Landroid/graphics/PointF;-><init>()V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizer:Landroid/graphics/PointF;

    .line 153
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectiveEnabled:Z

    .line 154
    new-instance v9, Landroid/graphics/PointF;

    const/4 v10, 0x0

    invoke-direct {v9, v10, v10}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    .line 155
    new-instance v9, Landroid/graphics/PointF;

    invoke-direct {v9, v5, v10}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    .line 156
    new-instance v9, Landroid/graphics/PointF;

    invoke-direct {v9, v5, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    .line 157
    new-instance v9, Landroid/graphics/PointF;

    invoke-direct {v9, v10, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    .line 159
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    const/4 v5, -0x1

    .line 160
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    .line 163
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hasInnerShadow:Z

    .line 164
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isCurved:Z

    .line 166
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    const/16 v5, 0xb4

    .line 169
    invoke-static {v5, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_color:I

    .line 170
    iput v10, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalL:F

    .line 171
    iput v10, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalR:F

    .line 172
    iput v10, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalT:F

    .line 173
    iput v10, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalB:F

    .line 174
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_border_radius:I

    .line 175
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_fill_type:I

    .line 176
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v5}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/16 v5, 0x64

    .line 178
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacity:I

    .line 179
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacityShadowInclude:Z

    .line 180
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossEnabled:Z

    const/16 v5, 0x5a

    .line 181
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossLightAngle:I

    const/16 v5, 0x3c

    .line 182
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIntensity:I

    const/16 v5, 0x32

    .line 183
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossAmbient:I

    const/16 v9, 0x28

    .line 184
    iput v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossHardness:I

    const/16 v11, 0x1e

    .line 185
    iput v11, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossBevel:I

    .line 186
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIncludeStroke:Z

    .line 192
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    .line 193
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDViewType:I

    const/16 v12, 0x19

    .line 194
    iput v12, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepth:I

    .line 195
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthFillType:I

    const v13, -0xffff01

    .line 196
    iput v13, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorFill:I

    .line 197
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v13}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v13, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 198
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorAutomatic:Z

    .line 199
    iput v11, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthDarken:I

    .line 200
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDQuality:I

    .line 201
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDStokeInclude:Z

    const/16 v11, 0x2d

    .line 202
    iput v11, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDObliqueAngle:I

    .line 203
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingEnabled:Z

    const/16 v2, 0x50

    .line 204
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingIntensity:I

    .line 205
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingSpecularHardness:I

    .line 206
    iput v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingShadow:I

    .line 208
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    .line 210
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    .line 212
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-direct {v2, v10, v10, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->texturePortion:Landroid/graphics/RectF;

    .line 213
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureInRot:I

    .line 214
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipH:Z

    .line 215
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipV:Z

    .line 217
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureScale:I

    .line 218
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureMaintainAspect:Z

    .line 222
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_enabled:Z

    .line 223
    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_color:I

    .line 224
    iput v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_transparency:I

    .line 225
    iput v12, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    .line 226
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_expand:I

    .line 423
    const-string v2, "0"

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    .line 425
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    .line 426
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->locked:Z

    .line 427
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpHidden:Z

    .line 840
    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clickTolerance:F

    const-wide/16 v2, 0x0

    .line 841
    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->lastClick:J

    const-wide/16 v2, 0x12c

    .line 842
    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->doubleClickDuration:J

    .line 843
    iput v10, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->downX:F

    iput v10, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->downY:F

    .line 850
    new-array v2, v8, [F

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPre:[F

    new-array v2, v8, [F

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPost:[F

    .line 501
    invoke-virtual/range {p0 .. p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->init(Landroid/content/Context;)V

    if-nez v1, :cond_1c9

    .line 502
    const-string p1, "textReference"

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1c2

    goto :goto_1c9

    .line 505
    :cond_1c2
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    goto :goto_1cd

    :cond_1c9
    :goto_1c9
    move-object/from16 p1, p4

    .line 503
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    .line 507
    :goto_1cd
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->neverEdited:Z

    .line 509
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyBundle(Landroid/os/Bundle;Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)Landroid/graphics/RectF;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskRect:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)Ljava/util/ArrayList;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    return-object p0
.end method

.method private applyAlphaToPaint(Landroid/graphics/Paint;)V
    .registers 4

    .line 1633
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacity:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method private clipAngle(I)I
    .registers 5

    .line 1669
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisable3DRots:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 1672
    :cond_6
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-eqz v0, :cond_1d

    .line 1675
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDViewType:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_10

    return v1

    :cond_10
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1d

    const/16 v0, 0x5a

    if-le p1, v0, :cond_18

    return v0

    :cond_18
    const/16 v0, -0x5a

    if-ge p1, v0, :cond_1d

    return v0

    :cond_1d
    return p1
.end method

.method private createShadow3d(IIF)Landroid/graphics/Bitmap;
    .registers 10

    .line 1882
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_expand:I

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    .line 1883
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_expand:I

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x2

    add-int v2, p1, v1

    int-to-float v2, v2

    mul-float/2addr v2, p3

    float-to-int v2, v2

    add-int/2addr v1, p2

    int-to-float v1, v1

    mul-float/2addr v1, p3

    float-to-int v1, v1

    .line 1884
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1885
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1887
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x1

    .line 1888
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1889
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1891
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    int-to-float v4, v4

    const v5, 0x3dcccccd    # 0.1f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1892
    new-instance v5, Landroid/graphics/RectF;

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    int-to-float p1, p1

    add-int/2addr p2, v0

    int-to-float p2, p2

    const/4 v0, 0x0

    invoke-direct {v5, v0, v0, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1893
    new-instance p1, Landroid/graphics/BlurMaskFilter;

    sget-object p2, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {p1, v4, p2}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/high16 p1, -0x1000000

    .line 1895
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1896
    invoke-virtual {v2, p3, p3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1897
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    int-to-float p2, p1

    int-to-float p1, p1

    invoke-virtual {v2, p2, p1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1898
    invoke-virtual {v2, v5, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-object v1
.end method

.method private draw3dShadow(Landroid/graphics/Canvas;Landroid/graphics/Camera;IF)V
    .registers 13

    .line 1833
    new-instance v0, Landroid/graphics/Camera;

    invoke-direct {v0}, Landroid/graphics/Camera;-><init>()V

    .line 1834
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationY:I

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clipAngle(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Camera;->rotateY(F)V

    .line 1835
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationX:I

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clipAngle(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x5a

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Camera;->rotateX(F)V

    int-to-float v1, p3

    .line 1836
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bottom_padding:I

    int-to-float v3, v3

    div-float/2addr v3, p4

    sub-float/2addr v2, v3

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/graphics/Camera;->translate(FFF)V

    .line 1837
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1838
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1839
    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    .line 1841
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 1843
    new-instance v2, Landroid/graphics/PorterDuffColorFilter;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_color:I

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1844
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_transparency:I

    int-to-float v2, v2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v2, v4

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1845
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextOpacityShadowInclude()Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 1846
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1848
    :cond_5f
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1849
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1850
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_expand:I

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 1851
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1852
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->left_padding:I

    int-to-float v2, v2

    div-float/2addr v2, p4

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1853
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_3d:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    neg-int v4, v1

    int-to-float v4, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    add-int/2addr v5, v1

    int-to-float v5, v5

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->left_padding:I

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->right_padding:I

    add-int/2addr v6, v7

    int-to-float v6, v6

    div-float/2addr v6, p4

    sub-float/2addr v5, v6

    add-int/2addr p3, v1

    int-to-float p3, p3

    invoke-direct {v3, v4, v4, v5, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p3, 0x0

    invoke-virtual {p1, v2, p3, v3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1854
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1856
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1857
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1858
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    return-void
.end method

.method private drawHandles(Landroid/graphics/Canvas;)V
    .registers 9

    .line 2035
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    if-eqz v1, :cond_dd

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isCurved:Z

    if-nez v1, :cond_dd

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    if-nez v1, :cond_dd

    .line 2036
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2037
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_MAX_WIDTHER:I

    if-ne v5, v6, :cond_39

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    goto :goto_3b

    :cond_39
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandles:Landroid/graphics/Paint;

    :goto_3b
    invoke-virtual {p1, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2038
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizer:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizer:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2039
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizer:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizer:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_RESIZER:I

    if-ne v4, v5, :cond_68

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    goto :goto_6a

    :cond_68
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandles:Landroid/graphics/Paint;

    :goto_6a
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2041
    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    const/high16 v2, 0x41f00000    # 30.0f

    const/high16 v3, 0x42f00000    # 120.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 2042
    new-instance v1, Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    const/high16 v2, 0x41f00000    # 30.0f

    const/high16 v3, 0x42f00000    # 120.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :cond_dd
    return-void
.end method

.method private drawWithMask(Landroid/graphics/Bitmap;Landroid/graphics/Path;IF)Landroid/graphics/Bitmap;
    .registers 9

    .line 1722
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1723
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1724
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/4 v3, 0x1

    .line 1725
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1726
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1727
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v3, -0x1

    .line 1728
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    .line 1730
    invoke-virtual {v1, p1, v3, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1731
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1732
    invoke-virtual {v1, p4, p4}, Landroid/graphics/Canvas;->scale(FF)V

    int-to-float p1, p3

    .line 1733
    invoke-virtual {v1, p1, p1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1734
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1735
    invoke-virtual {v1, p2, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1736
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    return-object v0
.end method

.method private flipBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 14

    .line 1813
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->top_padding:I

    int-to-float v1, v1

    mul-float v4, v0, v1

    .line 1814
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bottom_padding:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    .line 1816
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 1815
    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1817
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1818
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, -0x40800000    # -1.0f

    invoke-virtual {v10, v5, v6, v2, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1820
    invoke-virtual {v10, p1, v2, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1821
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    .line 1822
    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1823
    new-instance v2, Landroid/graphics/LinearGradient;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float v6, v3, v0

    const/4 v3, 0x0

    const/16 v5, 0xff

    .line 1824
    invoke-static {v3, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    const/16 v3, 0x8c

    invoke-static {v3, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 1825
    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1826
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    sub-float v6, p1, v0

    move-object v2, v10

    move-object v7, v11

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-object v1
.end method

.method public static fontIntervalsToBundle(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)Landroid/os/Bundle;
    .registers 8

    .line 2265
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2267
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x1

    move v2, v1

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_52

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 2268
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 2269
    const-string v5, "textsIntervalsStart"

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2270
    const-string v5, "textsIntervalsEnd"

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2271
    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v5, "textsIntervalsFont"

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2272
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "interval"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    add-int/2addr v2, v1

    goto :goto_f

    :cond_52
    return-object v0
.end method

.method private fullRedrawUpdateParent()V
    .registers 1

    .line 728
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method private geometryToBundle(FFFFI)Landroid/os/Bundle;
    .registers 9

    .line 2323
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2324
    const-string v1, "8PDnq"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2325
    const-string v1, "textReference"

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2326
    const-string v1, "shapeX"

    float-to-int p1, p1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2327
    const-string p1, "shapeY"

    float-to-int p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2328
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p1

    const-string p2, "shapeOldContainerWidth"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2329
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result p1

    const-string p2, "shapeOldContainerHeight"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2330
    const-string p1, "textMaxWidth"

    float-to-int p2, p3

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2331
    const-string p1, "textTextSize"

    invoke-static {p4}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2332
    const-string p1, "textRotation"

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private getBitmapBottomPadding(Landroid/graphics/Bitmap;)I
    .registers 12

    .line 1768
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 1769
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 1770
    new-array v1, v3, [I

    add-int/lit8 v0, v8, -0x1

    move v5, v0

    :goto_d
    const/4 v9, 0x0

    if-ltz v5, :cond_2d

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p1

    .line 1772
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    :goto_18
    if-ge v9, v3, :cond_29

    .line 1773
    aget p1, v1, v9

    .line 1774
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    if-eqz p1, :cond_26

    add-int/lit8 v5, v5, 0x1

    sub-int/2addr v8, v5

    return v8

    :cond_26
    add-int/lit8 v9, v9, 0x1

    goto :goto_18

    :cond_29
    add-int/lit8 v5, v5, -0x1

    move-object p1, v0

    goto :goto_d

    :cond_2d
    return v9
.end method

.method private static getBitmapLeftPadding(Landroid/graphics/Bitmap;)I
    .registers 11

    .line 1740
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 1741
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 1742
    new-array v2, v8, [I

    const/4 v9, 0x0

    move v5, v9

    :goto_c
    if-ge v5, v0, :cond_29

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v1, p0

    .line 1744
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move p0, v9

    :goto_17
    if-ge p0, v8, :cond_25

    .line 1745
    aget v3, v2, p0

    .line 1746
    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    if-eqz v3, :cond_22

    return v5

    :cond_22
    add-int/lit8 p0, p0, 0x1

    goto :goto_17

    :cond_25
    add-int/lit8 v5, v5, 0x1

    move-object p0, v1

    goto :goto_c

    :cond_29
    const/4 p0, -0x1

    return p0
.end method

.method private static getBitmapRightPadding(Landroid/graphics/Bitmap;)I
    .registers 10

    .line 1754
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 1755
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 1756
    new-array v2, v8, [I

    add-int/lit8 v1, v0, -0x1

    move v5, v1

    :goto_d
    if-ltz v5, :cond_2d

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v1, p0

    .line 1758
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p0, 0x0

    :goto_18
    if-ge p0, v8, :cond_29

    .line 1759
    aget v3, v2, p0

    .line 1760
    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    if-eqz v3, :cond_26

    add-int/lit8 v5, v5, 0x1

    sub-int/2addr v0, v5

    return v0

    :cond_26
    add-int/lit8 p0, p0, 0x1

    goto :goto_18

    :cond_29
    add-int/lit8 v5, v5, -0x1

    move-object p0, v1

    goto :goto_d

    :cond_2d
    const/4 p0, -0x1

    return p0
.end method

.method private getBitmapTopPadding(Landroid/graphics/Bitmap;)I
    .registers 12

    .line 1782
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 1783
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 1784
    new-array v1, v3, [I

    const/4 v9, 0x0

    move v5, v9

    :goto_c
    if-ge v5, v8, :cond_29

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p1

    .line 1786
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move p1, v9

    :goto_17
    if-ge p1, v3, :cond_25

    .line 1787
    aget v2, v1, p1

    .line 1788
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_22

    return v5

    :cond_22
    add-int/lit8 p1, p1, 0x1

    goto :goto_17

    :cond_25
    add-int/lit8 v5, v5, 0x1

    move-object p1, v0

    goto :goto_c

    :cond_29
    return v9
.end method

.method private getCurr3DEmbossEffect()Landroid/graphics/EmbossMaskFilter;
    .registers 8

    .line 1805
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossLightAngle:I

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 1806
    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingEnabled:Z

    if-eqz v2, :cond_3f

    new-instance v2, Landroid/graphics/EmbossMaskFilter;

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    .line 1807
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v5, v3

    double-to-float v3, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingIntensity:I

    int-to-float v1, v1

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v1, v4

    const/4 v5, 0x3

    new-array v5, v5, [F

    const/4 v6, 0x0

    aput v3, v5, v6

    const/4 v3, 0x1

    aput v0, v5, v3

    const/4 v0, 0x2

    aput v1, v5, v0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingShadow:I

    rsub-int/lit8 v0, v0, 0x64

    int-to-float v0, v0

    div-float/2addr v0, v4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingSpecularHardness:I

    int-to-float v1, v1

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v1, v3

    div-float/2addr v1, v4

    const/high16 v3, 0x40200000    # 2.5f

    invoke-direct {v2, v5, v0, v1, v3}, Landroid/graphics/EmbossMaskFilter;-><init>([FFFF)V

    return-object v2

    :cond_3f
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCurrEmbossEffect()Landroid/graphics/EmbossMaskFilter;
    .registers 8

    .line 1796
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossLightAngle:I

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 1797
    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossEnabled:Z

    if-eqz v2, :cond_42

    new-instance v2, Landroid/graphics/EmbossMaskFilter;

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    .line 1798
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v5, v3

    double-to-float v3, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIntensity:I

    int-to-float v1, v1

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v1, v4

    const/4 v5, 0x3

    new-array v5, v5, [F

    const/4 v6, 0x0

    aput v3, v5, v6

    const/4 v3, 0x1

    aput v0, v5, v3

    const/4 v0, 0x2

    aput v1, v5, v0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossAmbient:I

    int-to-float v0, v0

    div-float/2addr v0, v4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossHardness:I

    int-to-float v1, v1

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v1, v3

    div-float/2addr v1, v4

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossBevel:I

    int-to-float v3, v3

    const/high16 v6, 0x40a00000    # 5.0f

    mul-float/2addr v3, v6

    div-float/2addr v3, v4

    invoke-direct {v2, v5, v0, v1, v3}, Landroid/graphics/EmbossMaskFilter;-><init>([FFFF)V

    return-object v2

    :cond_42
    const/4 v0, 0x0

    return-object v0
.end method

.method private invalidateParent()V
    .registers 1

    return-void
.end method

.method private loadTexture()V
    .registers 8

    .line 1581
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v0, v1, :cond_74

    .line 1583
    :try_start_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 1584
    aget v2, v0, v1

    int-to-float v2, v2

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    const/high16 v4, 0x42c80000    # 100.0f

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_28

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->texturePortion:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v3, v4

    goto :goto_29

    :cond_28
    move v3, v5

    :goto_29
    mul-float/2addr v2, v3

    float-to-int v2, v2

    aput v2, v0, v1

    const/4 v2, 0x1

    .line 1585
    aget v3, v0, v2

    int-to-float v3, v3

    iget-boolean v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    if-eqz v6, :cond_3c

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->texturePortion:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v4

    :cond_3c
    mul-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v0, v2

    .line 1586
    aget v0, v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v4

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-static {v0, v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result v0

    .line 1588
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->texturePortion:Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureInRot:I

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipH:Z

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipV:Z

    invoke-static {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->cropRotBitmap(Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_70} :catch_71

    return-void

    :catch_71
    const/4 v0, 0x0

    .line 1590
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    :cond_74
    return-void
.end method

.method private makeMeVisible()V
    .registers 2

    const/4 v0, 0x0

    .line 2154
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 2155
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    return-void
.end method

.method private recreateBezierMaskPath()V
    .registers 5

    .line 1098
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    if-eqz v0, :cond_47

    const-string v1, "BcR2"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_47

    .line 1099
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    .line 1100
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    invoke-virtual {v0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1101
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    invoke-virtual {v3, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    .line 1102
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 1103
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v2

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskRect:Landroid/graphics/RectF;

    goto :goto_1e

    .line 1105
    :cond_3d
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getPathFromStringArrayList(Ljava/util/ArrayList;)Landroid/graphics/Path;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_47
    :goto_47
    return-void
.end method

.method public static renderPreview(Landroid/os/Bundle;Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .registers 6

    .line 2729
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const-string v1, "0"

    const/4 v2, 0x0

    invoke-direct {v0, p1, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/4 p1, 0x1

    .line 2730
    invoke-virtual {v0, p0, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyBundle(Landroid/os/Bundle;ZZ)V

    int-to-float p0, p2

    .line 2731
    invoke-virtual {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextSize(F)V

    .line 2732
    const-string p0, "SAMPLE"

    invoke-virtual {v0, p0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setText(Ljava/lang/String;Z)V

    .line 2733
    invoke-virtual {v0, v2, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->measure(II)V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 2734
    invoke-virtual {v0, p1, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setRenderMode(ZF)V

    .line 2735
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getMeasuredHeight()I

    move-result p0

    .line 2736
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getMeasuredWidth()I

    move-result p1

    .line 2737
    invoke-virtual {v0, v2, v2, p1, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->layout(IIII)V

    mul-int/lit8 p2, p1, 0x2

    mul-int/lit8 v1, p0, 0x2

    .line 2738
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 2739
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p1, p1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p1, v2

    int-to-float p0, p0

    div-float/2addr p0, v2

    .line 2740
    invoke-virtual {v1, p1, p0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2741
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->draw(Landroid/graphics/Canvas;)V

    .line 2742
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getAutoCropBound(Landroid/graphics/Bitmap;)Landroid/graphics/Rect;

    move-result-object p0

    .line 2743
    iget p1, p0, Landroid/graphics/Rect;->right:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_5e

    iget p1, p0, Landroid/graphics/Rect;->left:I

    if-eq p1, v0, :cond_5e

    iget p1, p0, Landroid/graphics/Rect;->top:I

    if-eq p1, v0, :cond_5e

    iget p1, p0, Landroid/graphics/Rect;->bottom:I

    if-ne p1, v0, :cond_59

    goto :goto_5e

    .line 2747
    :cond_59
    invoke-static {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->autoCropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_5e
    :goto_5e
    const/4 p0, 0x0

    return-object p0
.end method

.method private resetAlphaToPaint(Landroid/graphics/Paint;)V
    .registers 3

    const/16 v0, 0xff

    .line 1636
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method private restoreTextStyle(IZ)V
    .registers 5

    .line 1021
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1f

    .line 1022
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    .line 1023
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1024
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    .line 1025
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 1027
    :cond_1f
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-boolean p2, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    .line 1028
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->restoreColorSpans()V

    return-void
.end method

.method private rotatePoint(Landroid/graphics/Point;Landroid/graphics/Point;D)Landroid/graphics/Point;
    .registers 12

    const-wide v0, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double/2addr p3, v0

    .line 2229
    invoke-static {p3, p4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    .line 2230
    invoke-static {p3, p4}, Ljava/lang/Math;->sin(D)D

    move-result-wide p3

    .line 2231
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 2233
    iget v3, p1, Landroid/graphics/Point;->x:I

    iget v4, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v3, v4

    int-to-double v3, v3

    mul-double/2addr v3, v0

    iget v5, p1, Landroid/graphics/Point;->y:I

    iget v6, p2, Landroid/graphics/Point;->y:I

    sub-int/2addr v5, v6

    int-to-double v5, v5

    mul-double/2addr v5, p3

    sub-double/2addr v3, v5

    iget v5, p2, Landroid/graphics/Point;->x:I

    int-to-double v5, v5

    add-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    iput v3, v2, Landroid/graphics/Point;->x:I

    .line 2234
    iget v3, p1, Landroid/graphics/Point;->x:I

    iget v4, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v3, v4

    int-to-double v3, v3

    mul-double/2addr p3, v3

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget v3, p2, Landroid/graphics/Point;->y:I

    sub-int/2addr p1, v3

    int-to-double v3, p1

    mul-double/2addr v0, v3

    add-double/2addr p3, v0

    iget p1, p2, Landroid/graphics/Point;->y:I

    int-to-double p1, p1

    add-double/2addr p3, p1

    invoke-static {p3, p4}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-int p1, p1

    iput p1, v2, Landroid/graphics/Point;->y:I

    return-object v2
.end method

.method private rotateText(FZ)V
    .registers 3

    .line 2065
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->normalizeAngle(F)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    if-eqz p2, :cond_c

    .line 2066
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->snapAngle(I)I

    move-result p1

    :cond_c
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    .line 2068
    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisableRot:Z

    if-eqz p2, :cond_14

    const/4 p2, 0x0

    goto :goto_15

    :cond_14
    move p2, p1

    :goto_15
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    int-to-float p2, p2

    .line 2069
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setRotation(F)V

    .line 2070
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    return-void
.end method

.method private updateHandlePos()V
    .registers 5

    .line 2028
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/PointF;->x:F

    .line 2029
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/PointF;->y:F

    .line 2030
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v1, v1

    mul-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/PointF;->x:F

    .line 2031
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    iput v1, v0, Landroid/graphics/PointF;->y:F

    .line 2032
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizer:Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/PointF;->y:F

    return-void
.end method


# virtual methods
.method public OnCustomTouchEvent(Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;)Z
    .registers 19

    move-object/from16 v0, p0

    .line 855
    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->locked:Z

    const/4 v2, 0x0

    if-nez v1, :cond_2f9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isHidden()Z

    move-result v1

    if-eqz v1, :cond_13

    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    if-nez v1, :cond_13

    goto/16 :goto_2f9

    .line 858
    :cond_13
    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getRawX()F

    move-result v1

    .line 859
    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getRawY()F

    move-result v3

    .line 860
    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getRelX()F

    move-result v8

    .line 861
    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getRelY()F

    move-result v9

    .line 863
    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getAction()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x2

    const/4 v10, 0x1

    if-eqz v4, :cond_241

    if-eq v4, v10, :cond_1af

    if-eq v4, v5, :cond_36

    const/4 v2, 0x3

    if-eq v4, v2, :cond_1af

    goto/16 :goto_2f8

    .line 899
    :cond_36
    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_WHOLE:I

    const/high16 v6, 0x3f000000    # 0.5f

    if-ne v4, v5, :cond_82

    .line 900
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->previousX:F

    sub-float v2, v1, v2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getZoomFactor()F

    move-result v4

    div-float/2addr v2, v4

    iput v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dX:F

    .line 901
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->previousY:F

    sub-float v2, v3, v2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getZoomFactor()F

    move-result v4

    div-float/2addr v2, v4

    iput v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dY:F

    .line 902
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v4

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dX:F

    add-float/2addr v4, v5

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v5, v5

    mul-float/2addr v5, v6

    invoke-virtual {v2, v4, v5, v10}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FFZ)F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 903
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v4

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dY:F

    add-float/2addr v4, v5

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v5, v5

    mul-float/2addr v5, v6

    invoke-virtual {v2, v4, v5, v10}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FFZ)F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    .line 904
    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->previousX:F

    .line 905
    iput v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->previousY:F

    goto/16 :goto_2f8

    .line 906
    :cond_82
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_ROTATE:I

    if-ne v4, v1, :cond_af

    .line 907
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v4, v1, Landroid/graphics/PointF;->x:F

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    iget v5, v1, Landroid/graphics/PointF;->y:F

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v1, v1

    mul-float/2addr v1, v6

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v2, v2

    mul-float v7, v2, v6

    move v6, v1

    invoke-static/range {v4 .. v9}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getAngleThreePoints(FFFFFF)F

    move-result v1

    .line 908
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_2f8

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    int-to-float v2, v2

    sub-float/2addr v2, v1

    invoke-direct {v0, v2, v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotateText(FZ)V

    goto/16 :goto_2f8

    .line 909
    :cond_af
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_MAX_WIDTHER:I

    if-ne v4, v1, :cond_12a

    .line 910
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v1, v1

    mul-float v13, v1, v6

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v1, v1

    mul-float v14, v1, v6

    iget v15, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPre:[F

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v16, v1

    invoke-static/range {v11 .. v16}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundFloat(FFFFI[F)V

    .line 911
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    if-nez v1, :cond_dd

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v3

    add-float/2addr v8, v3

    invoke-virtual {v1, v8, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result v1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v3

    sub-float v8, v1, v3

    :cond_dd
    invoke-virtual {v0, v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setMax(F)V

    .line 912
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1, v2, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->measure(II)V

    .line 913
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    if-eqz v1, :cond_2f8

    .line 914
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v13, v1, v6

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v14, v1, v6

    iget v15, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPost:[F

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v16, v1

    invoke-static/range {v11 .. v16}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundFloat(FFFFI[F)V

    .line 915
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v1

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPre:[F

    aget v3, v3, v2

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPost:[F

    aget v2, v4, v2

    sub-float/2addr v3, v2

    add-float/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 916
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v1

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPre:[F

    aget v2, v2, v10

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPost:[F

    aget v3, v3, v10

    sub-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    goto/16 :goto_2f8

    .line 918
    :cond_12a
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_RESIZER:I

    if-ne v4, v1, :cond_2f8

    .line 919
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v11, v1

    int-to-float v1, v1

    mul-float v13, v1, v6

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v1, v1

    mul-float v14, v1, v6

    iget v15, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPre:[F

    const/4 v12, 0x0

    move-object/from16 v16, v1

    invoke-static/range {v11 .. v16}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundFloat(FFFFI[F)V

    .line 920
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextSize()F

    move-result v1

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v3, v3

    div-float/2addr v9, v3

    neg-float v3, v8

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v5, v4

    add-float/2addr v3, v5

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v9, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextSize(F)V

    .line 921
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

    if-eqz v1, :cond_163

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

    invoke-interface {v1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;->resized()V

    .line 922
    :cond_163
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1, v2, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->measure(II)V

    .line 923
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v1

    int-to-float v11, v1

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v13, v1, v6

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v14, v1, v6

    iget v15, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPost:[F

    const/4 v12, 0x0

    move-object/from16 v16, v1

    invoke-static/range {v11 .. v16}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundFloat(FFFFI[F)V

    .line 924
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v1

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPre:[F

    aget v3, v3, v2

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPost:[F

    aget v2, v4, v2

    sub-float/2addr v3, v2

    add-float/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 925
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v1

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPre:[F

    aget v2, v2, v10

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpPointPost:[F

    aget v3, v3, v10

    sub-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    goto/16 :goto_2f8

    .line 930
    :cond_1af
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->downX:F

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clickTolerance:F

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1cc

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->downY:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clickTolerance:F

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1cc

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clicked()V

    .line 931
    :cond_1cc
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    .line 933
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldPosX:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_200

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldPosY:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_200

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-wide v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    double-to-float v1, v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldMaxW:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_200

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldAngle:I

    if-ne v1, v2, :cond_200

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextSize()F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldTextSize:F

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_239

    .line 934
    :cond_200
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_ROTATE:I

    if-ne v1, v2, :cond_212

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    if-eqz v1, :cond_212

    .line 935
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    invoke-interface {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;->rotated(I)V

    goto :goto_239

    .line 936
    :cond_212
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_RESIZER:I

    if-ne v1, v2, :cond_222

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

    if-eqz v1, :cond_222

    .line 937
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

    invoke-interface {v1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;->resized()V

    goto :goto_239

    .line 938
    :cond_222
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;

    if-eqz v6, :cond_239

    .line 939
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldPosX:F

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldPosY:F

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldMaxW:F

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldTextSize:F

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldAngle:I

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->geometryToBundle(FFFFI)Landroid/os/Bundle;

    move-result-object v1

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-interface {v6, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;->onEvent_TextGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_239
    :goto_239
    const/4 v1, -0x1

    .line 943
    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    .line 944
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    goto/16 :goto_2f8

    .line 865
    :cond_241
    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->downX:F

    iput v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->downY:F

    const/4 v4, 0x0

    .line 866
    iput v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dX:F

    .line 867
    iput v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dY:F

    .line 868
    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->previousX:F

    .line 869
    iput v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->previousY:F

    .line 871
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-wide v6, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    double-to-float v1, v6

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldMaxW:F

    .line 872
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextSize()F

    move-result v1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldTextSize:F

    .line 873
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldPosX:F

    .line 874
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldPosY:F

    .line 875
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->oldAngle:I

    cmpl-float v1, v8, v4

    if-ltz v1, :cond_283

    .line 877
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v1, v1

    cmpg-float v1, v8, v1

    if-gtz v1, :cond_283

    cmpl-float v1, v9, v4

    if-ltz v1, :cond_283

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v1, v1

    cmpg-float v1, v9, v1

    if-gtz v1, :cond_283

    move v1, v10

    goto :goto_284

    :cond_283
    move v1, v2

    .line 878
    :goto_284
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    if-nez v3, :cond_28b

    if-nez v1, :cond_28b

    return v2

    .line 880
    :cond_28b
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isCurved:Z

    if-nez v3, :cond_2b2

    cmpl-float v3, v9, v4

    if-ltz v3, :cond_2b2

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v3, v3

    cmpg-float v3, v9, v3

    if-gtz v3, :cond_2b2

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->maxWidther:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v4

    mul-int/2addr v4, v5

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_2b2

    .line 881
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_MAX_WIDTHER:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    goto :goto_2e8

    .line 882
    :cond_2b2
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isCurved:Z

    if-nez v3, :cond_2cd

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resizer:Landroid/graphics/PointF;

    invoke-virtual {v0, v8, v9, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dist(FFLandroid/graphics/PointF;)F

    move-result v3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v4

    int-to-float v4, v4

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v6

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_2cd

    .line 883
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_RESIZER:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    goto :goto_2e8

    :cond_2cd
    if-eqz v1, :cond_2d4

    .line 885
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_WHOLE:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    goto :goto_2e8

    .line 886
    :cond_2d4
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotator:Landroid/graphics/PointF;

    invoke-virtual {v0, v8, v9, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dist(FFLandroid/graphics/PointF;)F

    move-result v1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBigRadius()I

    move-result v3

    mul-int/2addr v3, v5

    int-to-float v3, v3

    cmpg-float v1, v1, v3

    if-gtz v1, :cond_2f9

    .line 887
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_ROTATE:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    .line 892
    :goto_2e8
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;

    if-eqz v1, :cond_2f5

    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    if-nez v2, :cond_2f5

    .line 893
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    invoke-interface {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;->onEvent_SelectText(I)V

    .line 896
    :cond_2f5
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    :cond_2f8
    :goto_2f8
    return v10

    :cond_2f9
    :goto_2f9
    return v2
.end method

.method public UnFreezeFullRedraw()V
    .registers 2

    const/4 v0, 0x0

    .line 722
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    .line 723
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 724
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    .line 725
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method addPadding(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 8

    .line 1991
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    mul-int/lit8 v1, p2, 0x2

    add-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    add-int/2addr v2, v1

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1992
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1994
    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    add-int/2addr v3, p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    add-int/2addr v4, p2

    invoke-direct {v2, p2, p2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p2, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-object v0
.end method

.method public applyBundle(Landroid/os/Bundle;Z)V
    .registers 4

    const/4 v0, 0x0

    .line 2466
    invoke-virtual {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyBundle(Landroid/os/Bundle;ZZ)V

    return-void
.end method

.method public applyBundle(Landroid/os/Bundle;ZZ)V
    .registers 18

    move-object v10, p1

    .line 2469
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->freezeFullRedraw()V

    .line 2471
    const-string v1, "shapeOldContainerWidth"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 2472
    const-string v2, "shapeOldContainerHeight"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 2473
    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v3

    .line 2474
    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v4

    int-to-float v3, v3

    int-to-float v1, v1

    div-float v11, v3, v1

    int-to-float v1, v4

    int-to-float v2, v2

    div-float v7, v1, v2

    if-nez p2, :cond_3e

    if-nez p3, :cond_3e

    .line 2479
    const-string v1, "shapeX"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v11

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 2480
    const-string v1, "shapeY"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v7

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    :cond_3e
    if-nez p3, :cond_64

    .line 2484
    const-string v1, "textTextSize"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    mul-float/2addr v1, v7

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextSize(F)V

    .line 2485
    const-string v1, "textMaxWidth"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v11

    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_61

    const/high16 v1, -0x40800000    # -1.0f

    .line 2486
    :cond_61
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setMax(F)V

    .line 2489
    :cond_64
    const-string v1, "textRotation"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotateText(I)V

    .line 2491
    const-string v1, "8PDnq"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_56a

    if-nez p2, :cond_8e

    if-nez p3, :cond_8e

    .line 2493
    const-string v1, "objectHidden"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    .line 2494
    const-string v1, "objectLocked"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->locked:Z

    .line 2498
    :cond_8e
    const-string v1, "textThreeDEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDEnabled()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->set3dEnabled(Z)V

    .line 2500
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDEnabled()Z

    move-result v1

    const-string v6, "textEmbossLightAngle"

    const/4 v12, 0x1

    if-eqz v1, :cond_188

    .line 2501
    const-string v1, "textThreeDViewType"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDViewType()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->set3dViewType(I)V

    .line 2502
    const-string v1, "textThreeDDepth"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "textThreeDDepthDarken"

    .line 2503
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthDarken()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2504
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDQuality()I

    move-result v3

    const-string v4, "textThreeDStokeInclude"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDStokeInclude()Z

    move-result v5

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 2502
    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->set3dDepth(IIIZ)V

    .line 2506
    const-string v1, "textThreeDDepthGradientFillV2"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10a

    .line 2509
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getType()I

    move-result v2

    const-string v3, "textThreeDDepthGradientFillType"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2510
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getStartColor()I

    move-result v3

    const-string v4, "textThreeDDepthGradientFillStart"

    invoke-virtual {p1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2511
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getEndColor()I

    move-result v4

    const-string v5, "textThreeDDepthGradientFillEnd"

    invoke-virtual {p1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-direct {v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    goto :goto_110

    .line 2513
    :cond_10a
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    .line 2515
    :goto_110
    const-string v2, "textThreeDDepthFillType"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthFillType()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "textThreeDDepthColorFill"

    .line 2516
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthColorFill()I

    move-result v4

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "textThreeDDepthColorAutomatic"

    .line 2518
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDDepthColorAutomatic()Z

    move-result v5

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 2515
    invoke-virtual {p0, v2, v3, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->set3dDepthColor(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    .line 2520
    const-string v1, "textThreeDLightingEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDLightingEnabled()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 2521
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossLightAngle()I

    move-result v2

    invoke-virtual {p1, v6, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "textThreeDLightingIntensity"

    .line 2522
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingIntensity()I

    move-result v4

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "textThreeDLightingShadow"

    .line 2523
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingShadow()I

    move-result v5

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "textThreeDLightingSpecularHardness"

    .line 2524
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingSpecularHardness()I

    move-result v8

    invoke-virtual {p1, v5, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    move-object v0, p0

    .line 2520
    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->set3dLighting(ZIIII)V

    .line 2526
    const-string v1, "textThreeDObAn"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_185

    .line 2528
    const-string v1, "textThreeDOffsetX"

    invoke-virtual {p1, v1, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-double v1, v1

    const-string v3, "textThreeDOffsetY"

    invoke-virtual {p1, v3, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-double v3, v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v1

    double-to-int v1, v1

    .line 2530
    :cond_185
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->set3dObliqueAngle(I)V

    .line 2533
    :cond_188
    const-string v1, "textPerEn"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isPerspectiveEnabled()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setPerspectiveEnabled(Z)V

    .line 2535
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isPerspectiveEnabled()Z

    move-result v1

    if-eqz v1, :cond_224

    .line 2536
    new-instance v1, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const-string v4, "textPerP1X"

    invoke-virtual {p1, v4, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    mul-float/2addr v4, v3

    float-to-int v4, v4

    const-string v5, "textPerP1Y"

    invoke-virtual {p1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    invoke-direct {v1, v2, v4}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    mul-float/2addr v4, v3

    float-to-int v4, v4

    .line 2537
    const-string v5, "textPerP2X"

    invoke-virtual {p1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    mul-float/2addr v5, v3

    float-to-int v5, v5

    const-string v8, "textPerP2Y"

    invoke-virtual {p1, v8, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    invoke-direct {v2, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v4, Landroid/graphics/PointF;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    mul-float/2addr v5, v3

    float-to-int v5, v5

    .line 2538
    const-string v8, "textPerP3X"

    invoke-virtual {p1, v8, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->y:F

    mul-float/2addr v8, v3

    float-to-int v8, v8

    const-string v9, "textPerP3Y"

    invoke-virtual {p1, v9, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v3

    invoke-direct {v4, v5, v8}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v5, Landroid/graphics/PointF;

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->x:F

    mul-float/2addr v8, v3

    float-to-int v8, v8

    .line 2539
    const-string v9, "textPerP4X"

    invoke-virtual {p1, v9, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v3

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v9, v9, Landroid/graphics/PointF;->y:F

    mul-float/2addr v9, v3

    float-to-int v9, v9

    const-string v13, "textPerP4Y"

    invoke-virtual {p1, v13, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v9, v3

    invoke-direct {v5, v8, v9}, Landroid/graphics/PointF;-><init>(FF)V

    .line 2536
    invoke-virtual {p0, v1, v2, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setPerspectivePoints(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 2542
    :cond_224
    const-string v1, "textEmbossEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isEmbossEnabled()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 2543
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossLightAngle()I

    move-result v2

    invoke-virtual {p1, v6, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "textEmbossIntensity"

    .line 2544
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossIntensity()I

    move-result v4

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "textEmbossAmbient"

    .line 2545
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossAmbient()I

    move-result v5

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "textEmbossHardness"

    .line 2546
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossHardness()I

    move-result v6

    invoke-virtual {p1, v5, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-string v6, "textEmbossBevel"

    .line 2547
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossBevel()I

    move-result v8

    invoke-virtual {p1, v6, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    move-object v0, p0

    .line 2542
    invoke-virtual/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setEmboss(ZIIIII)V

    .line 2548
    const-string v1, "textEmbossIncludeStroke"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isEmbossIncludeStroke()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setEmbossIncludeStroke(Z)V

    .line 2550
    const-string v1, "textOpacity"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextOpacity()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextOpacity(I)V

    .line 2551
    const-string v1, "textOpacityShadowInclude"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextOpacityShadowInclude()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextOpacityShadowInclude(Z)V

    .line 2554
    const-string v1, "textTextureImageSrcV2"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_29b

    .line 2557
    const-string v1, "textTextureImagePath"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setNewTextureSrc(Ljava/lang/String;)V

    goto :goto_2c9

    .line 2559
    :cond_29b
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;

    const-string v2, "textTextureImageCropInfo"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;-><init>(Landroid/os/Bundle;)V

    move-object v2, v1

    .line 2560
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const-string v3, "textTextureImageSrc"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Landroid/os/Bundle;)V

    move-object v3, v2

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->getRot()I

    move-result v2

    move-object v4, v3

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->getPortion()Landroid/graphics/RectF;

    move-result-object v3

    move-object v5, v4

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipH()Z

    move-result v4

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipV()Z

    move-result v5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setNewTextureSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILandroid/graphics/RectF;ZZ)V

    .line 2562
    :goto_2c9
    const-string v1, "textTextureMaintainAspect"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextureMaintainAspect()Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextureMaintainAspect(Z)V

    .line 2563
    const-string v1, "textTextureScale"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextureScale()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextureScale(I)V

    .line 2566
    const-string v1, "textTextColor"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bundleToColorIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setColors(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 2567
    const-string v1, "textTextFont"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bundleToFontIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 2569
    const-string v1, "textBold"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bundleToStyleIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setBolds(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 2570
    const-string v1, "textItalic"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bundleToStyleIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setItalics(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 2571
    const-string v1, "textUnder"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bundleToStyleIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setUnders(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 2572
    const-string v1, "textLineSpacing"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setLineSpacing(I)V

    .line 2573
    const-string v1, "tLSWrds"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setSpaceWords(Z)V

    .line 2574
    const-string v1, "textAlignment"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextAlign(I)V

    .line 2575
    const-string v1, "textJustify"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setJustify(Z)V

    .line 2577
    const-string v1, "textTextString"

    const/4 v13, 0x0

    if-nez p3, :cond_355

    .line 2578
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v13}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setText(Ljava/lang/String;Z)V

    goto :goto_364

    .line 2580
    :cond_355
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v2, v13, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setText(Ljava/lang/String;ZI)V

    .line 2583
    :goto_364
    const-string v1, "textBgGradientV2"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_385

    .line 2586
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const-string v2, "textBgGradientType"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "textBgGradientStartColor"

    .line 2587
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "textBgGradientEndColor"

    .line 2588
    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    move-object v4, v1

    goto :goto_38b

    .line 2590
    :cond_385
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    move-object v4, v2

    .line 2593
    :goto_38b
    const-string v1, "textBgEnabled"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "textBgFillType"

    .line 2594
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "textBgColor"

    .line 2595
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v5, "textBgPaddingLeft"

    .line 2597
    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v11

    const-string v6, "textBgPaddingRight"

    .line 2598
    invoke-virtual {p1, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v7

    const-string v8, "textBgPaddingTop"

    .line 2599
    invoke-virtual {p1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v7

    const-string v9, "textBgPaddingBottom"

    .line 2600
    invoke-virtual {p1, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v7

    const-string v7, "textBgBorderRadius"

    .line 2601
    invoke-virtual {p1, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    move v0, v9

    move v9, v7

    move v7, v8

    move v8, v0

    move-object v0, p0

    .line 2593
    invoke-virtual/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->updateBackground(ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;FFFFI)V

    .line 2603
    const-string v0, "textStrokeGradientV2"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_404

    .line 2606
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getType()I

    move-result v1

    const-string v2, "textStrokeGradientType"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 2607
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getStartColor()I

    move-result v2

    const-string v3, "textStrokeGradientStart"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2608
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getEndColor()I

    move-result v3

    const-string v4, "textStrokeGradientEnd"

    invoke-virtual {p1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    move-object v6, v0

    goto :goto_40a

    .line 2610
    :cond_404
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    move-object v6, v1

    .line 2612
    :goto_40a
    const-string v0, "textThreeDShadowEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isShadow_3d_enabled()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v0, "textThreeDShadowColor"

    .line 2613
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_color()I

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v0, "textThreeDShadowTransparency"

    .line 2614
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_transparency()I

    move-result v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v0, "textThreeDShadowBlur"

    .line 2615
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_radius()I

    move-result v4

    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v0, "textThreeDShadowExpand"

    .line 2616
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_expand()I

    move-result v5

    invoke-virtual {p1, v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    move-object v0, p0

    .line 2612
    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setShadow3d(ZIIII)V

    .line 2618
    const-string v0, "textStrokeEnabled"

    invoke-virtual {p1, v0, v13}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v0, "textStrokeWidth"

    .line 2619
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const-string v0, "textStrokeFillType"

    .line 2620
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeFillType()I

    move-result v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v0, "textStrokeColor"

    .line 2621
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeColor()I

    move-result v4

    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    move-object v0, p0

    move-object v5, v6

    .line 2618
    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setStroke(ZFIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 2624
    const-string v0, "textInnerEnabled"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const-string v0, "textInnerRadius"

    .line 2625
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const-string v0, "textInnerDx"

    .line 2626
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const-string v0, "textInnerDy"

    .line 2627
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v4

    const-string v0, "textInnerColor"

    .line 2628
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    move-object v0, p0

    .line 2624
    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setInnerShadow(ZFFFI)V

    .line 2629
    const-string v0, "textOuterEnabled"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const-string v0, "textOuterGlowEnabled"

    .line 2630
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    const-string v0, "textOuterRadius"

    .line 2631
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const-string v0, "textOuterDx"

    .line 2632
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v0, "textOuterDy"

    .line 2633
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v0, "textOuterColor"

    .line 2634
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    move-object v0, p0

    .line 2629
    invoke-virtual/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setOuterShadow(ZZFIII)V

    .line 2635
    const-string v1, "textRotationX"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "textRotationY"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotate3d(II)V

    .line 2637
    const-string v1, "textTextGradientV2"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_506

    .line 2640
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const-string v2, "textTextGradientType"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "textTextGradientStartColor"

    .line 2641
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "textTextGradientEndColor"

    .line 2642
    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    goto :goto_50c

    .line 2644
    :cond_506
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    .line 2647
    :goto_50c
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setGradientFill(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 2649
    const-string v1, "textTextFillType"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    .line 2650
    const-string v1, "textTextCurve"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setCurve(I)V

    .line 2652
    const-string v1, "textReflectionEnabled"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "textReflectionOffset"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setReflection(ZI)V

    .line 2654
    const-string v1, "B8aw"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    .line 2655
    const-string v1, "r3g9"

    invoke-virtual {p1, v1, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setBezierMaskIn(Z)V

    .line 2656
    const-string v1, "3EBs"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setBezierMaskBundle(Landroid/os/Bundle;)V

    const/4 v1, 0x0

    .line 2657
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    .line 2659
    const-string v1, "textLetterSpacing"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setLetterSpacing(I)V

    .line 2661
    const-string v1, "ZpG28v"

    invoke-virtual {p1, v1, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v11

    float-to-int v1, v1

    const-string v2, "deNYb4"

    invoke-virtual {p1, v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v11

    float-to-int v2, v2

    invoke-virtual {p0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setInPadding(II)V

    .line 2664
    :cond_56a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->UnFreezeFullRedraw()V

    .line 2666
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->requestLayout()V

    return-void
.end method

.method applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V
    .registers 5

    .line 1031
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p2, v0}, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V

    .line 1033
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->mMatrix:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    neg-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    neg-float v1, v1

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 1034
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->mMatrix:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1035
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public blurMask(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 8

    .line 1999
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2000
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 2001
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 2002
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 2003
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2}, Landroid/graphics/Canvas;-><init>()V

    .line 2004
    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 2005
    new-instance v3, Landroid/graphics/BlurMaskFilter;

    const/high16 v4, 0x40000000    # 2.0f

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->INNER:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2006
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 2007
    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 2008
    invoke-virtual {v2, p1, v4, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v0
.end method

.method bundleToColorIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 9

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 2292
    :cond_4
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    .line 2293
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2294
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Landroid/os/Bundle;

    if-eqz v3, :cond_11

    .line 2295
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 2296
    const-string v3, "textsIntervalsStart"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2297
    const-string v5, "textsIntervalsEnd"

    invoke-virtual {v2, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 2298
    const-string v5, "textsIntervalsColor"

    const/high16 v6, -0x1000000

    invoke-virtual {v2, v5, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2299
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v5, v3, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(III)V

    invoke-virtual {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addIntervalNoCheck(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    goto :goto_11

    :cond_47
    return-object v0
.end method

.method bundleToFontIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 10

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 2306
    :cond_4
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    .line 2307
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2309
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Landroid/os/Bundle;

    if-eqz v3, :cond_11

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 2310
    const-string v3, "textsIntervalsStart"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2311
    const-string v5, "textsIntervalsEnd"

    invoke-virtual {v2, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 2312
    const-string v5, "textsIntervalsFont"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_42

    .line 2314
    const-string v2, ""

    .line 2316
    :cond_42
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->createFontFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-direct {v6, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;-><init>(Ljava/lang/String;Landroid/graphics/Typeface;)V

    invoke-direct {v5, v3, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(IILcom/imaginstudio/imagetools/pixellab/font/customTypeface;)V

    invoke-virtual {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addIntervalNoCheck(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    goto :goto_11

    :cond_54
    return-object v0
.end method

.method bundleToStyleIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 8

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 2279
    :cond_4
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    .line 2280
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2281
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Landroid/os/Bundle;

    if-eqz v3, :cond_11

    .line 2282
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 2283
    const-string v3, "textsIntervalsStart"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2284
    const-string v5, "textsIntervalsEnd"

    invoke-virtual {v2, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2285
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v4, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addIntervalNoCheck(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    goto :goto_11

    :cond_3f
    return-object v0
.end method

.method public clearInnerShadow()V
    .registers 8

    const/4 v0, 0x0

    .line 780
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hasInnerShadow:Z

    .line 781
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setInnerShadow(ZFFFI)V

    .line 782
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public clearStroke()V
    .registers 2

    .line 806
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->clearStroke()V

    .line 807
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 808
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public clearStyles(II)V
    .registers 4

    .line 2113
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->clearStyles(II)V

    .line 2114
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    .line 2115
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 2116
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method clicked()V
    .registers 5

    .line 845
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->lastClick:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-gtz v0, :cond_14

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;

    if-eqz v0, :cond_14

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;->onEvent_doubleTapText()V

    .line 846
    :cond_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->lastClick:J

    return-void
.end method

.method colorIntervalsToBundle(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)Landroid/os/Bundle;
    .registers 9

    .line 2252
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2254
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x1

    move v2, v1

    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 2255
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 2256
    const-string v5, "textsIntervalsStart"

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2257
    const-string v5, "textsIntervalsEnd"

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2258
    const-string v5, "textsIntervalsColor"

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v3

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2259
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "interval"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    add-int/2addr v2, v1

    goto :goto_f

    :cond_4e
    return-object v0
.end method

.method countLines(Ljava/lang/String;)I
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    move v2, v0

    .line 2221
    :goto_3
    const-string v3, "\n"

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    add-int/2addr v1, v0

    if-eqz v1, :cond_f

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_f
    return v2
.end method

.method public createFontFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 4

    .line 659
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 661
    :try_start_2
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_e} :catch_f

    return-object p1

    .line 664
    :catch_f
    :try_start_f
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_13

    :catch_13
    return-object v0
.end method

.method public dilate(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 17

    .line 1935
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 1936
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    mul-int v0, v3, v7

    .line 1937
    new-array v1, v0, [I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p1

    .line 1938
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v0, 0x0

    move v2, v0

    :goto_16
    const/16 v4, 0xff

    if-ge v2, v7, :cond_56

    move v5, v0

    :goto_1b
    if-ge v5, v3, :cond_53

    mul-int v6, v2, v3

    add-int/2addr v6, v5

    .line 1945
    aget v8, v1, v6

    invoke-static {v8}, Landroid/graphics/Color;->alpha(I)I

    move-result v8

    sub-int v9, v2, p2

    .line 1948
    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    add-int v10, v2, p2

    add-int/lit8 v11, v7, -0x1

    .line 1949
    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    move v11, v8

    :goto_35
    if-gt v9, v10, :cond_4a

    mul-int v12, v9, v3

    add-int/2addr v12, v5

    .line 1952
    aget v12, v1, v12

    invoke-static {v12}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    if-ne v11, v4, :cond_47

    goto :goto_4a

    :cond_47
    add-int/lit8 v9, v9, 0x1

    goto :goto_35

    .line 1957
    :cond_4a
    :goto_4a
    invoke-static {v8, v11, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    aput v8, v1, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    :cond_53
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_56
    move v2, v0

    :goto_57
    if-ge v2, v7, :cond_95

    move v5, v0

    :goto_5a
    if-ge v5, v3, :cond_92

    mul-int v6, v2, v3

    add-int v8, v6, v5

    .line 1964
    aget v9, v1, v8

    invoke-static {v9}, Landroid/graphics/Color;->red(I)I

    move-result v9

    sub-int v10, v5, p2

    .line 1967
    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    add-int v11, v5, p2

    add-int/lit8 v12, v3, -0x1

    .line 1968
    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    move v12, v9

    :goto_75
    if-gt v10, v11, :cond_89

    add-int v13, v6, v10

    .line 1971
    aget v13, v1, v13

    invoke-static {v13}, Landroid/graphics/Color;->red(I)I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    if-ne v12, v4, :cond_86

    goto :goto_89

    :cond_86
    add-int/lit8 v10, v10, 0x1

    goto :goto_75

    .line 1976
    :cond_89
    :goto_89
    invoke-static {v4, v9, v12, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    aput v6, v1, v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_5a

    :cond_92
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    :cond_95
    move v2, v0

    :goto_96
    if-ge v2, v7, :cond_b0

    move v5, v0

    :goto_99
    if-ge v5, v3, :cond_ad

    mul-int v6, v2, v3

    add-int/2addr v6, v5

    .line 1983
    aget v8, v1, v6

    invoke-static {v8}, Landroid/graphics/Color;->green(I)I

    move-result v8

    .line 1984
    invoke-static {v8, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    aput v8, v1, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_99

    :cond_ad
    add-int/lit8 v2, v2, 0x1

    goto :goto_96

    :cond_b0
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p1

    .line 1987
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object p1
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 4

    .line 2173
    new-instance v0, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 2174
    invoke-super {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method dist(FFLandroid/graphics/PointF;)F
    .registers 6

    .line 952
    iget v0, p3, Landroid/graphics/PointF;->x:F

    sub-float v0, p1, v0

    iget v1, p3, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v1

    mul-float/2addr v0, p1

    iget p1, p3, Landroid/graphics/PointF;->y:F

    sub-float p1, p2, p1

    iget p3, p3, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, p3

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    float-to-double p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method divideVector(Landroid/graphics/PointF;I)Landroid/graphics/PointF;
    .registers 5

    .line 1642
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    int-to-float p2, p2

    div-float/2addr v1, p2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    div-float/2addr p1, p2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public freezeFullRedraw()V
    .registers 2

    const/4 v0, 0x1

    .line 719
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    return-void
.end method

.method public fullRedraw()V
    .registers 2

    const/4 v0, 0x1

    .line 713
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->need_redraw:Z

    .line 714
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    if-nez v0, :cond_a

    .line 715
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    :cond_a
    return-void
.end method

.method public getBackground_addHorizontalL()F
    .registers 2

    .line 992
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalL:F

    return v0
.end method

.method public getBackground_addHorizontalR()F
    .registers 2

    .line 996
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalR:F

    return v0
.end method

.method public getBackground_addVerticalB()F
    .registers 2

    .line 1004
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalB:F

    return v0
.end method

.method public getBackground_addVerticalT()F
    .registers 2

    .line 1000
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalT:F

    return v0
.end method

.method public getBackground_border_radius()I
    .registers 2

    .line 1008
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_border_radius:I

    return v0
.end method

.method public getBackground_color()I
    .registers 2

    .line 988
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_color:I

    return v0
.end method

.method public getBackground_enabled()Z
    .registers 2

    .line 1018
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isBackgroundEnabled:Z

    return v0
.end method

.method public getBackground_usedGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 2

    .line 1012
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getBackground_usedType()I
    .registers 2

    .line 1015
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_fill_type:I

    return v0
.end method

.method getBigRadius()I
    .registers 3

    .line 1042
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3ee66666    # 0.45f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bigBallRadius:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getBolds()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 2

    .line 346
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    return-object v0
.end method

.method public getBoundsRect()Landroid/graphics/RectF;
    .registers 7

    .line 1075
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public getColors()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 2

    .line 343
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    return-object v0
.end method

.method public getCurve()I
    .registers 2

    .line 829
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    return v0
.end method

.method public getEmbossAmbient()I
    .registers 2

    .line 513
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossAmbient:I

    return v0
.end method

.method public getEmbossBevel()I
    .registers 2

    .line 521
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossBevel:I

    return v0
.end method

.method public getEmbossHardness()I
    .registers 2

    .line 529
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossHardness:I

    return v0
.end method

.method public getEmbossIntensity()I
    .registers 2

    .line 533
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIntensity:I

    return v0
.end method

.method public getEmbossLightAngle()I
    .registers 2

    .line 537
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossLightAngle:I

    return v0
.end method

.method public getFill_type()I
    .registers 2

    .line 672
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    return v0
.end method

.method public getFonts()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 2

    .line 339
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    return-object v0
.end method

.method public getGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 2

    .line 644
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getInPaddingLeft()I
    .registers 2

    .line 241
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    return v0
.end method

.method public getInPaddingRight()I
    .registers 2

    .line 245
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingRight:I

    return v0
.end method

.method public getInnerColor()I
    .registers 2

    .line 786
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    return v0
.end method

.method public getInnerDx()I
    .registers 2

    .line 795
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dx:F

    float-to-int v0, v0

    return v0
.end method

.method public getInnerDy()I
    .registers 2

    .line 798
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dy:F

    float-to-int v0, v0

    return v0
.end method

.method public getInnerEnabled()Z
    .registers 2

    .line 789
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_enabled:Z

    return v0
.end method

.method public getInnerRadius()I
    .registers 2

    .line 792
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_r:F

    float-to-int v0, v0

    return v0
.end method

.method public getItalics()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 2

    .line 349
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    return-object v0
.end method

.method public getLetterSpacing()I
    .registers 2

    .line 696
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getLetterSpace()I

    move-result v0

    return v0
.end method

.method public getLineSpacing()I
    .registers 2

    .line 2127
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->spacing:I

    return v0
.end method

.method public getMainFont()Landroid/graphics/Typeface;
    .registers 2

    .line 330
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 332
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    :cond_13
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOuterGlowEnabled()Z
    .registers 2

    .line 406
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_glow_enabled:Z

    return v0
.end method

.method public getOuterShadowColor()I
    .registers 2

    .line 768
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    return v0
.end method

.method public getOuterShadowEnabled()Z
    .registers 2

    .line 771
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getOuter_shadow_color()I
    .registers 2

    .line 764
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    return v0
.end method

.method public getOuter_shadow_dx()I
    .registers 2

    .line 756
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    return v0
.end method

.method public getOuter_shadow_dy()I
    .registers 2

    .line 760
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    return v0
.end method

.method public getOuter_shadow_radius()F
    .registers 2

    .line 752
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_radius:F

    return v0
.end method

.method getRenderScaleF()F
    .registers 2

    .line 1038
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderScaleF:F

    return v0

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getShadow_3d_color()I
    .registers 2

    .line 271
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_color:I

    return v0
.end method

.method public getShadow_3d_expand()I
    .registers 2

    .line 283
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_expand:I

    return v0
.end method

.method public getShadow_3d_radius()I
    .registers 2

    .line 279
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    return v0
.end method

.method public getShadow_3d_transparency()I
    .registers 2

    .line 275
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_transparency:I

    return v0
.end method

.method public getStrokeColor()I
    .registers 2

    .line 811
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeColor:I

    return v0
.end method

.method public getStrokeEnabled()Z
    .registers 2

    .line 814
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    return v0
.end method

.method public getStrokeFillType()I
    .registers 2

    .line 817
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    return v0
.end method

.method public getStrokeGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 2

    .line 820
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getStrokeRadius()I
    .registers 2

    .line 327
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    float-to-int v0, v0

    return v0
.end method

.method public getTextAlign()I
    .registers 2

    .line 966
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getGravity()I

    move-result v0

    return v0
.end method

.method public getTextJustify()Z
    .registers 2

    .line 969
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isJustifyAlign()Z

    move-result v0

    return v0
.end method

.method public getTextOpacity()I
    .registers 2

    .line 1616
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacity:I

    return v0
.end method

.method public getTextRotationX()I
    .registers 2

    .line 700
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationX:I

    return v0
.end method

.method public getTextRotationY()I
    .registers 2

    .line 704
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationY:I

    return v0
.end method

.method public getTextSize()F
    .registers 2

    .line 2057
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    return v0
.end method

.method public getTextureScale()I
    .registers 2

    .line 365
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureScale:I

    return v0
.end method

.method public getTextureSrc()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
    .registers 2

    .line 373
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    return-object v0
.end method

.method public getThreeDDepth()I
    .registers 2

    .line 1645
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepth:I

    return v0
.end method

.method public getThreeDDepthColorFill()I
    .registers 2

    .line 1653
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorFill:I

    return v0
.end method

.method public getThreeDDepthDarken()I
    .registers 2

    .line 1657
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthDarken:I

    return v0
.end method

.method public getThreeDDepthFillType()I
    .registers 2

    .line 1661
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthFillType:I

    return v0
.end method

.method public getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 2

    .line 1665
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getThreeDLightingIntensity()I
    .registers 2

    .line 1702
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingIntensity:I

    return v0
.end method

.method public getThreeDLightingShadow()I
    .registers 2

    .line 1706
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingShadow:I

    return v0
.end method

.method public getThreeDLightingSpecularHardness()I
    .registers 2

    .line 1698
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingSpecularHardness:I

    return v0
.end method

.method public getThreeDObliqueAngle()I
    .registers 2

    .line 287
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDObliqueAngle:I

    return v0
.end method

.method public getThreeDQuality()I
    .registers 2

    .line 1710
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDQuality:I

    return v0
.end method

.method public getThreeDViewType()I
    .registers 2

    .line 1718
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDViewType:I

    return v0
.end method

.method public getUnders()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 2

    .line 352
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    return-object v0
.end method

.method public getUsedTextPaint()Landroid/text/TextPaint;
    .registers 2

    .line 1613
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    return-object v0
.end method

.method public getZoomFactor()F
    .registers 2

    .line 410
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getZoomFactor()F

    move-result v0

    return v0
.end method

.method public hideTemp()V
    .registers 2

    .line 429
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    .line 430
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpHidden:Z

    .line 431
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setHidden(Z)V

    :cond_a
    return-void
.end method

.method init(Landroid/content/Context;)V
    .registers 9

    .line 465
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelected:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 466
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelected:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 467
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelected:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 468
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    const/16 v3, 0x46

    const/4 v4, 0x0

    invoke-static {v3, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 469
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 470
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    const/4 v3, 0x2

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 471
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBg:Landroid/graphics/Paint;

    const/16 v5, 0x28

    const/16 v6, 0xff

    invoke-static {v5, v6, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 472
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandles:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 473
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    const/16 v1, 0x3c

    invoke-static {v1, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 474
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 475
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 476
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    const-string v1, "#4db8f3"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 477
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandles:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 478
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 479
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 480
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 481
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 482
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotate:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    .line 483
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    const/4 v1, 0x4

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 484
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 485
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-int/2addr v1, v3

    invoke-direct {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    .line 486
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 487
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 488
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->mMatrix:Landroid/graphics/Matrix;

    .line 489
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    return-void
.end method

.method public invalidate()V
    .registers 2

    .line 2707
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    if-nez v0, :cond_a

    .line 2708
    invoke-super {p0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->invalidate()V

    .line 2709
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidateParent()V

    :cond_a
    return-void
.end method

.method public invalidate(IIII)V
    .registers 6

    .line 2722
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    if-nez v0, :cond_a

    .line 2723
    invoke-super {p0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->invalidate(IIII)V

    .line 2724
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidateParent()V

    :cond_a
    return-void
.end method

.method public invalidate(Landroid/graphics/Rect;)V
    .registers 3

    .line 2714
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    if-nez v0, :cond_a

    .line 2715
    invoke-super {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->invalidate(Landroid/graphics/Rect;)V

    .line 2716
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidateParent()V

    :cond_a
    return-void
.end method

.method invertVector(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .registers 5

    .line 1640
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    const/high16 v2, -0x40800000    # -1.0f

    mul-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    mul-float/2addr p1, v2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public isBezierMaskEnabled()Z
    .registers 2

    .line 1078
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    return v0
.end method

.method public isBezierMaskIn()Z
    .registers 2

    .line 1071
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskIn:Z

    return v0
.end method

.method public isEmbossEnabled()Z
    .registers 2

    .line 525
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossEnabled:Z

    return v0
.end method

.method public isEmbossIncludeStroke()Z
    .registers 2

    .line 517
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIncludeStroke:Z

    return v0
.end method

.method public isHidden()Z
    .registers 2

    .line 457
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    return v0
.end method

.method public isLocked()Z
    .registers 2

    .line 461
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->locked:Z

    return v0
.end method

.method public isNeverEdited()Z
    .registers 2

    .line 2178
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->neverEdited:Z

    return v0
.end method

.method isNotVisible()Z
    .registers 9

    .line 2131
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->safetyCheck()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 2135
    :cond_a
    new-instance v0, Landroid/graphics/Rect;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v3

    invoke-direct {v0, v1, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 2136
    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getLeft()I

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTop()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    .line 2137
    new-instance v3, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getLeft()I

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBottom()I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    .line 2138
    new-instance v4, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRight()I

    move-result v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTop()I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    .line 2139
    new-instance v5, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRight()I

    move-result v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBottom()I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    .line 2142
    iget v6, v2, Landroid/graphics/Point;->x:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v6, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-nez v2, :cond_79

    iget v2, v3, Landroid/graphics/Point;->x:I

    iget v3, v3, Landroid/graphics/Point;->y:I

    .line 2143
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-nez v2, :cond_79

    iget v2, v4, Landroid/graphics/Point;->x:I

    iget v3, v4, Landroid/graphics/Point;->y:I

    .line 2144
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-nez v2, :cond_79

    iget v2, v5, Landroid/graphics/Point;->x:I

    iget v3, v5, Landroid/graphics/Point;->y:I

    .line 2145
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-nez v0, :cond_79

    const/4 v0, 0x1

    return v0

    :cond_79
    return v1
.end method

.method public isPerspectiveEnabled()Z
    .registers 2

    .line 253
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectiveEnabled:Z

    return v0
.end method

.method public isSelected()Z
    .registers 2

    .line 2075
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    return v0
.end method

.method public isShadow_3d_enabled()Z
    .registers 2

    .line 267
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_enabled:Z

    return v0
.end method

.method public isSpaceWords()Z
    .registers 2

    .line 680
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isWordSpacing()Z

    move-result v0

    return v0
.end method

.method public isTextOpacityShadowInclude()Z
    .registers 2

    .line 1624
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacityShadowInclude:Z

    return v0
.end method

.method public isTextureMaintainAspect()Z
    .registers 2

    .line 369
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureMaintainAspect:Z

    return v0
.end method

.method public isThreeDDepthColorAutomatic()Z
    .registers 2

    .line 1649
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorAutomatic:Z

    return v0
.end method

.method public isThreeDEnabled()Z
    .registers 2

    .line 1690
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    return v0
.end method

.method public isThreeDLightingEnabled()Z
    .registers 2

    .line 1694
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingEnabled:Z

    return v0
.end method

.method public isThreeDStokeInclude()Z
    .registers 2

    .line 1714
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDStokeInclude:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1111
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    const/4 v3, 0x1

    if-lez v2, :cond_a

    goto :goto_b

    :cond_a
    move v2, v3

    :goto_b
    iput v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    .line 1112
    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    if-lez v4, :cond_12

    goto :goto_13

    :cond_12
    move v4, v3

    :goto_13
    iput v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    .line 1113
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->viewCenter:Landroid/graphics/PointF;

    int-to-float v2, v2

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v2, v6

    int-to-float v4, v4

    mul-float/2addr v4, v6

    invoke-virtual {v5, v2, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 1114
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepth:I

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1116
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->updateHandlePos()V

    .line 1118
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1119
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1120
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1121
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1123
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1124
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const-string v6, "#40FFFFFF"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1127
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1128
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const-string v6, "#007de3"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1130
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result v7

    add-int/2addr v6, v7

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    const/4 v8, 0x0

    invoke-virtual {v4, v8, v8, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->layout(IIII)V

    .line 1132
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1133
    iget-boolean v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectiveEnabled:Z

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v9, 0x2

    if-eqz v4, :cond_11a

    iget-boolean v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisablePerspective:Z

    if-nez v4, :cond_11a

    .line 1134
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    .line 1136
    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v11, v4

    int-to-float v4, v4

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v13, v12

    int-to-float v12, v12

    const/16 v14, 0x8

    move v15, v11

    new-array v11, v14, [F

    aput v7, v11, v8

    aput v7, v11, v3

    aput v15, v11, v9

    aput v7, v11, v6

    const/4 v15, 0x4

    aput v4, v11, v15

    const/4 v4, 0x5

    aput v13, v11, v4

    const/4 v13, 0x6

    aput v7, v11, v13

    const/16 v16, 0x7

    aput v12, v11, v16

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v12, v12, Landroid/graphics/PointF;->x:F

    move/from16 v17, v4

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v4, v4

    mul-float/2addr v12, v4

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    move/from16 v18, v5

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v5, v5

    mul-float/2addr v4, v5

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    move/from16 v19, v13

    iget v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v13, v13

    mul-float/2addr v5, v13

    iget-object v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v13, v13, Landroid/graphics/PointF;->y:F

    move/from16 v20, v15

    iget v15, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v15, v15

    mul-float/2addr v13, v15

    iget-object v15, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v15, v15, Landroid/graphics/PointF;->x:F

    move/from16 v21, v6

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v6, v6

    mul-float/2addr v15, v6

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    move/from16 v22, v8

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v8, v8

    mul-float/2addr v6, v8

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->x:F

    move/from16 v23, v9

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v9, v9

    mul-float/2addr v8, v9

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v9, v9, Landroid/graphics/PointF;->y:F

    move/from16 v24, v3

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v3, v3

    mul-float/2addr v9, v3

    new-array v3, v14, [F

    aput v12, v3, v22

    aput v4, v3, v24

    aput v5, v3, v23

    aput v13, v3, v21

    aput v15, v3, v20

    aput v6, v3, v17

    aput v8, v3, v19

    aput v9, v3, v16

    const/4 v14, 0x0

    const/4 v15, 0x4

    const/4 v12, 0x0

    move-object v13, v3

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    .line 1149
    invoke-virtual {v1, v10}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    goto :goto_124

    :cond_11a
    move/from16 v24, v3

    move/from16 v18, v5

    move/from16 v21, v6

    move/from16 v22, v8

    move/from16 v23, v9

    .line 1152
    :goto_124
    new-instance v3, Landroid/graphics/Camera;

    invoke-direct {v3}, Landroid/graphics/Camera;-><init>()V

    .line 1153
    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationY:I

    invoke-direct {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clipAngle(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Camera;->rotateY(F)V

    .line 1154
    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationX:I

    invoke-direct {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clipAngle(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Camera;->rotateX(F)V

    .line 1156
    new-instance v4, Landroid/graphics/Camera;

    invoke-direct {v4}, Landroid/graphics/Camera;-><init>()V

    .line 1157
    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationY:I

    invoke-direct {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clipAngle(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Camera;->rotateY(F)V

    .line 1158
    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationX:I

    invoke-direct {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->clipAngle(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Camera;->rotateX(F)V

    int-to-float v5, v2

    .line 1159
    invoke-virtual {v4, v7, v7, v5}, Landroid/graphics/Camera;->translate(FFF)V

    .line 1161
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1162
    invoke-virtual {v0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    .line 1164
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isBackgroundEnabled:Z

    if-eqz v6, :cond_1df

    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    if-nez v6, :cond_1df

    .line 1165
    new-instance v6, Landroid/graphics/Paint;

    move/from16 v8, v24

    invoke-direct {v6, v8}, Landroid/graphics/Paint;-><init>(I)V

    .line 1166
    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1167
    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1168
    new-instance v8, Landroid/graphics/RectF;

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalL:F

    neg-float v9, v9

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalT:F

    neg-float v10, v10

    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v11, v11

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalR:F

    add-float/2addr v11, v12

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v12, v12

    iget v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalB:F

    add-float/2addr v12, v13

    invoke-direct {v8, v9, v10, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1169
    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_fill_type:I

    const/4 v10, 0x1

    if-ne v9, v10, :cond_1a6

    .line 1170
    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_color:I

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1171
    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_color:I

    invoke-static {v9}, Landroid/graphics/Color;->alpha(I)I

    move-result v9

    const/16 v10, 0xff

    if-ne v9, v10, :cond_1be

    .line 1172
    invoke-direct {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    goto :goto_1be

    :cond_1a6
    move/from16 v10, v23

    if-ne v9, v10, :cond_1be

    .line 1175
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v9, v8}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1176
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->hasAlpha()Z

    move-result v9

    if-nez v9, :cond_1be

    .line 1177
    invoke-direct {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1181
    :cond_1be
    :goto_1be
    iget-boolean v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-eqz v9, :cond_1cb

    .line 1182
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1183
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1184
    invoke-virtual {v0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    .line 1186
    :cond_1cb
    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_border_radius:I

    int-to-float v10, v9

    int-to-float v9, v9

    invoke-virtual {v1, v8, v10, v9, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1187
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-eqz v6, :cond_1df

    .line 1188
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1189
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1190
    invoke-virtual {v0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    .line 1196
    :cond_1df
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v6

    if-eqz v6, :cond_1ee

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    if-nez v6, :cond_1ee

    .line 1197
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->loadTexture()V

    .line 1199
    :cond_1ee
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    const/4 v8, 0x0

    if-eqz v6, :cond_248

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v6

    if-eqz v6, :cond_248

    .line 1200
    new-instance v6, Landroid/graphics/BitmapShader;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    sget-object v10, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v11, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v6, v9, v10, v11}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 1201
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 1202
    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v10, v10

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v10, v11

    .line 1203
    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v11, v11

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v11, v12

    .line 1204
    iget-boolean v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureMaintainAspect:Z

    if-eqz v12, :cond_229

    .line 1205
    invoke-virtual {v9, v10, v11}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_234

    .line 1207
    :cond_229
    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-virtual {v9, v12, v10}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 1209
    :goto_234
    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureScale:I

    int-to-float v11, v10

    const/high16 v12, 0x41200000    # 10.0f

    div-float/2addr v11, v12

    int-to-float v10, v10

    div-float/2addr v10, v12

    invoke-virtual {v9, v11, v10}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 1210
    invoke-virtual {v6, v9}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1211
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v9, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextureShader(Landroid/graphics/BitmapShader;)V

    goto :goto_24d

    .line 1213
    :cond_248
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v6, v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextureShader(Landroid/graphics/BitmapShader;)V

    .line 1216
    :goto_24d
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->need_redraw:Z

    if-eqz v6, :cond_257

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dragID:I

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->DRAG_ID_WHOLE:I

    if-ne v6, v9, :cond_25b

    :cond_257
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    if-eqz v6, :cond_4fd

    .line 1217
    :cond_25b
    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v6, v6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v9

    mul-float/2addr v6, v9

    float-to-int v6, v6

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v9, v9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v10

    mul-float/2addr v9, v10

    float-to-int v9, v9

    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v9, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    .line 1218
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    sget-object v9, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    move/from16 v10, v22

    invoke-virtual {v6, v10, v9}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1219
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v9}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1223
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    .line 1224
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v10

    invoke-virtual {v6, v9, v10}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1226
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1228
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1231
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getCurrEmbossEffect()Landroid/graphics/EmbossMaskFilter;

    move-result-object v6

    .line 1232
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v9, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaskFilter(Landroid/graphics/EmbossMaskFilter;)V

    .line 1234
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isEmbossIncludeStroke()Z

    move-result v9

    invoke-virtual {v6, v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setIncludeEmbossInStroke(Z)V

    .line 1235
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-object v8, v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    .line 1237
    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    const/4 v10, 0x2

    if-ne v6, v10, :cond_2c2

    .line 1238
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->removeColorSpans()V

    .line 1242
    :cond_2c2
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-object v8, v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

    .line 1243
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    if-eqz v6, :cond_2f6

    .line 1244
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    if-nez v6, :cond_2d1

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->recreateBezierMaskPath()V

    .line 1245
    :cond_2d1
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    if-eqz v6, :cond_2f6

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskRect:Landroid/graphics/RectF;

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidRect(Landroid/graphics/RectF;)Z

    move-result v6

    if-eqz v6, :cond_2f6

    .line 1246
    new-instance v6, Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-direct {v6, v10}, Landroid/graphics/Paint;-><init>(I)V

    .line 1247
    new-instance v9, Landroid/graphics/PorterDuffXfermode;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v9, v10}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1248
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$1;

    invoke-direct {v10, v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;Landroid/graphics/Paint;)V

    iput-object v10, v9, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

    .line 1268
    :cond_2f6
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v6, v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->draw(Landroid/graphics/Canvas;)V

    .line 1272
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_332

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    const/4 v10, 0x2

    if-eq v6, v10, :cond_322

    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-eqz v6, :cond_30e

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthFillType:I

    if-eq v6, v10, :cond_322

    :cond_30e
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-boolean v6, v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz v6, :cond_31a

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v6, v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    if-eq v6, v10, :cond_322

    :cond_31a
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    if-nez v6, :cond_322

    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_enabled:Z

    if-eqz v6, :cond_332

    .line 1277
    :cond_322
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-direct {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBitmapTopPadding(Landroid/graphics/Bitmap;)I

    move-result v6

    iput v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->top_padding:I

    .line 1278
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-direct {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBitmapBottomPadding(Landroid/graphics/Bitmap;)I

    move-result v6

    iput v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bottom_padding:I

    .line 1282
    :cond_332
    new-instance v6, Landroid/graphics/Rect;

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    const/4 v11, 0x0

    invoke-direct {v6, v11, v11, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1284
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    if-eqz v9, :cond_3db

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    const/4 v10, 0x2

    if-eq v9, v10, :cond_359

    iget-boolean v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-eqz v9, :cond_34d

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthFillType:I

    if-eq v9, v10, :cond_359

    :cond_34d
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-boolean v9, v9, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz v9, :cond_3db

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v9, v9, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    if-ne v9, v10, :cond_3db

    .line 1288
    :cond_359
    new-instance v6, Landroid/graphics/Rect;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    .line 1289
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingLeft()I

    move-result v9

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->top_padding:I

    int-to-float v10, v10

    .line 1290
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v11

    div-float/2addr v10, v11

    float-to-int v10, v10

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    .line 1291
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v12

    div-float/2addr v11, v12

    float-to-int v11, v11

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result v12

    sub-int/2addr v11, v12

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    .line 1292
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    iget v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bottom_padding:I

    sub-int/2addr v12, v13

    int-to-float v12, v12

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v13

    div-float/2addr v12, v13

    float-to-int v12, v12

    invoke-direct {v6, v9, v10, v11, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1294
    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    const/4 v10, 0x2

    if-eq v9, v10, :cond_39c

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v9, v9, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    if-ne v9, v10, :cond_3db

    .line 1295
    :cond_39c
    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    if-ne v9, v10, :cond_3b4

    .line 1296
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setBlack()V

    .line 1297
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v9

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v10, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1299
    :cond_3b4
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v9, v9, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_3cc

    .line 1300
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    new-instance v10, Landroid/graphics/Rect;

    iget v11, v6, Landroid/graphics/Rect;->left:I

    iget v12, v6, Landroid/graphics/Rect;->top:I

    iget v13, v6, Landroid/graphics/Rect;->right:I

    iget v14, v6, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v10, v11, v12, v13, v14}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v10, v9, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    .line 1304
    :cond_3cc
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v11, 0x0

    invoke-virtual {v9, v11, v10}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1306
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v9, v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->draw(Landroid/graphics/Canvas;)V

    .line 1310
    :cond_3db
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setIncludeEmbossInStroke(Z)V

    .line 1313
    :try_start_3e1
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v9}, Landroid/graphics/Canvas;->restore()V
    :try_end_3e6
    .catch Ljava/lang/IllegalStateException; {:try_start_3e1 .. :try_end_3e6} :catch_3e6

    .line 1319
    :catch_3e6
    iget-boolean v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-eqz v9, :cond_495

    .line 1321
    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v9, v9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v10

    mul-float/2addr v9, v10

    float-to-int v9, v9

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v10, v10

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v11

    mul-float/2addr v10, v11

    float-to-int v10, v10

    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v9, v10, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    iput-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    .line 1322
    new-instance v9, Landroid/graphics/Canvas;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    invoke-direct {v9, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1323
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v10

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v11

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1325
    sget-object v10, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v11, 0x0

    invoke-virtual {v9, v11, v10}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1327
    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v10

    invoke-virtual {v10}, Landroid/text/TextPaint;->getColor()I

    move-result v10

    .line 1328
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeEnabled()Z

    move-result v12

    .line 1331
    iget-boolean v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDStokeInclude:Z

    if-nez v13, :cond_432

    .line 1332
    iget-object v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-boolean v11, v13, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    .line 1336
    :cond_432
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getCurr3DEmbossEffect()Landroid/graphics/EmbossMaskFilter;

    move-result-object v11

    .line 1337
    iget-object v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v13, v11}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaskFilter(Landroid/graphics/EmbossMaskFilter;)V

    .line 1340
    iget-boolean v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorAutomatic:Z

    if-nez v11, :cond_480

    .line 1341
    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->removeColorSpans()V

    .line 1342
    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v11, v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextureShader(Landroid/graphics/BitmapShader;)V

    .line 1343
    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthFillType:I

    const/4 v13, 0x1

    if-ne v11, v13, :cond_46e

    .line 1344
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-boolean v13, v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmp_drawing3DDepth:Z

    .line 1345
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1346
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorFill:I

    invoke-virtual {v6, v11}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    .line 1347
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorFill:I

    invoke-virtual {v6, v11}, Landroid/text/TextPaint;->setColor(I)V

    goto :goto_480

    :cond_46e
    const/4 v13, 0x2

    if-ne v11, v13, :cond_480

    .line 1349
    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v11

    iget-object v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v13, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v6

    invoke-virtual {v11, v6}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1353
    :cond_480
    :goto_480
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v6, v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->draw(Landroid/graphics/Canvas;)V

    .line 1354
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    const/4 v11, 0x0

    iput-boolean v11, v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmp_drawing3DDepth:Z

    .line 1359
    invoke-direct {v0, v10, v12}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->restoreTextStyle(IZ)V

    .line 1360
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->blurMask(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    .line 1362
    :cond_495
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-object v8, v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

    .line 1365
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_4ad

    .line 1366
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v9

    invoke-virtual {v0, v6, v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->updateOuter_Shadow(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1369
    :cond_4ad
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_enabled:Z

    if-eqz v6, :cond_4d9

    .line 1370
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBitmapLeftPadding(Landroid/graphics/Bitmap;)I

    move-result v6

    iput v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->left_padding:I

    .line 1371
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBitmapRightPadding(Landroid/graphics/Bitmap;)I

    move-result v6

    iput v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->right_padding:I

    .line 1372
    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v9, v9

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->left_padding:I

    add-int/2addr v10, v6

    int-to-float v6, v10

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v10

    div-float/2addr v6, v10

    sub-float/2addr v9, v6

    float-to-int v6, v9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v9

    invoke-direct {v0, v6, v2, v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->createShadow3d(IIF)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_3d:Landroid/graphics/Bitmap;

    .line 1375
    :cond_4d9
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    if-eqz v6, :cond_4f5

    .line 1376
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-direct {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->flipBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache_reflection:Landroid/graphics/Bitmap;

    .line 1377
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_4f5

    .line 1378
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    invoke-direct {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->flipBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer_reflection:Landroid/graphics/Bitmap;

    .line 1382
    :cond_4f5
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v6, v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaskFilter(Landroid/graphics/EmbossMaskFilter;)V

    const/4 v11, 0x0

    .line 1385
    iput-boolean v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->need_redraw:Z

    .line 1391
    :cond_4fd
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    if-nez v6, :cond_868

    .line 1393
    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_enabled:Z

    if-eqz v6, :cond_50c

    .line 1394
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v6

    invoke-direct {v0, v1, v3, v2, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->draw3dShadow(Landroid/graphics/Canvas;Landroid/graphics/Camera;IF)V

    .line 1403
    :cond_50c
    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-eqz v2, :cond_6cc

    .line 1404
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/4 v10, 0x1

    .line 1405
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1406
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1407
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1408
    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1409
    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthDarken:I

    int-to-float v6, v6

    const/high16 v9, 0x42c80000    # 100.0f

    div-float/2addr v6, v9

    const/high16 v9, 0x435c0000    # 220.0f

    mul-float/2addr v6, v9

    float-to-int v6, v6

    const/4 v11, 0x0

    invoke-static {v6, v11, v11, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    .line 1410
    new-instance v9, Landroid/graphics/PorterDuffColorFilter;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v9, v6, v10}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1413
    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDQuality:I

    const/4 v10, 0x1

    invoke-static {v6, v10}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    div-float v6, v18, v6

    div-float v9, v5, v6

    float-to-double v9, v9

    .line 1414
    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v9, v9

    .line 1416
    new-instance v10, Landroid/graphics/Rect;

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    .line 1417
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    .line 1418
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    const/4 v13, 0x0

    invoke-direct {v10, v13, v13, v11, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1419
    new-instance v11, Landroid/graphics/Rect;

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    invoke-direct {v11, v13, v13, v12, v14}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1421
    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDViewType:I

    const/4 v14, 0x1

    if-ne v12, v14, :cond_612

    .line 1422
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1423
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_5ec

    .line 1424
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1425
    invoke-virtual {v0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    .line 1426
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 1427
    new-instance v12, Landroid/graphics/PorterDuffColorFilter;

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    invoke-virtual {v0, v14}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->solidColor(I)I

    move-result v14

    sget-object v15, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v12, v14, v15}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/4 v14, 0x1

    .line 1428
    invoke-virtual {v5, v14}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1429
    invoke-virtual {v5, v14}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1430
    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    invoke-static {v12}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1431
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextOpacityShadowInclude()Z

    move-result v12

    if-eqz v12, :cond_5ac

    .line 1432
    invoke-direct {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1434
    :cond_5ac
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1435
    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    int-to-float v12, v12

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    int-to-float v14, v14

    invoke-virtual {v1, v12, v14}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1436
    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    new-instance v14, Landroid/graphics/Rect;

    iget-object v15, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1437
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    const/high16 v16, -0x40800000    # -1.0f

    iget-object v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1438
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    const/4 v8, 0x0

    invoke-direct {v14, v8, v8, v15, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v8, Landroid/graphics/Rect;

    iget v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    neg-int v15, v13

    neg-int v7, v13

    move/from16 v19, v6

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    add-int/2addr v6, v13

    move/from16 v20, v13

    iget v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    add-int v13, v13, v20

    invoke-direct {v8, v15, v7, v6, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1436
    invoke-virtual {v1, v12, v14, v8, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1439
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1440
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_5f0

    :cond_5ec
    move/from16 v19, v6

    const/high16 v16, -0x40800000    # -1.0f

    :goto_5f0
    const/4 v5, 0x0

    :goto_5f1
    if-ge v5, v9, :cond_60a

    .line 1444
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    mul-float v6, v19, v16

    const/4 v7, 0x0

    .line 1445
    invoke-virtual {v4, v7, v7, v6}, Landroid/graphics/Camera;->translate(FFF)V

    .line 1446
    invoke-virtual {v0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    .line 1447
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v6, v10, v11, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1448
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_5f1

    .line 1450
    :cond_60a
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1451
    invoke-virtual {v0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    goto/16 :goto_6cc

    :cond_612
    move/from16 v3, v21

    const/high16 v16, -0x40800000    # -1.0f

    if-ne v12, v3, :cond_6cc

    .line 1453
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1454
    new-instance v3, Landroid/graphics/PointF;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDObliqueAngle:I

    int-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float/2addr v4, v5

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDObliqueAngle:I

    int-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float v6, v6, v16

    mul-float/2addr v6, v5

    invoke-direct {v3, v4, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 1455
    invoke-virtual {v0, v3, v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->divideVector(Landroid/graphics/PointF;I)Landroid/graphics/PointF;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invertVector(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v4

    .line 1457
    iget v5, v3, Landroid/graphics/PointF;->x:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v5, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1458
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_6b6

    .line 1459
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 1460
    new-instance v5, Landroid/graphics/PorterDuffColorFilter;

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->solidColor(I)I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v6, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/4 v10, 0x1

    .line 1461
    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1462
    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    invoke-static {v5}, Landroid/graphics/Color;->alpha(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1463
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextOpacityShadowInclude()Z

    move-result v5

    if-eqz v5, :cond_67e

    .line 1464
    invoke-direct {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1466
    :cond_67e
    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1467
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1468
    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    int-to-float v5, v5

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    int-to-float v6, v6

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1469
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/Rect;

    iget-object v7, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1470
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1471
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v10, 0x0

    invoke-direct {v6, v10, v10, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v7, Landroid/graphics/Rect;

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    neg-int v10, v8

    neg-int v12, v8

    iget v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    add-int/2addr v13, v8

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    add-int/2addr v14, v8

    invoke-direct {v7, v10, v12, v13, v14}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1469
    invoke-virtual {v1, v5, v6, v7, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1472
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    :cond_6b6
    const/4 v3, 0x0

    :goto_6b7
    if-ge v3, v9, :cond_6c9

    .line 1475
    iget v5, v4, Landroid/graphics/PointF;->x:F

    iget v6, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1476
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6, v11, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6b7

    .line 1479
    :cond_6c9
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1485
    :cond_6cc
    :goto_6cc
    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    if-eqz v2, :cond_760

    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-nez v2, :cond_760

    .line 1486
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1487
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bottom_padding:I

    const/16 v23, 0x2

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v3

    div-float/2addr v2, v3

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflection_dy:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1489
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_75d

    .line 1491
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 1492
    new-instance v3, Landroid/graphics/PorterDuffColorFilter;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->solidColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/4 v10, 0x1

    .line 1493
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1494
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1495
    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1496
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextOpacityShadowInclude()Z

    move-result v3

    if-eqz v3, :cond_728

    .line 1497
    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1499
    :cond_728
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1500
    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    int-to-float v3, v3

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1501
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer_reflection:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/Rect;

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1502
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1503
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v11, 0x0

    invoke-direct {v4, v11, v11, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v5, Landroid/graphics/Rect;

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    neg-int v7, v6

    neg-int v8, v6

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    add-int/2addr v9, v6

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    add-int/2addr v10, v6

    invoke-direct {v5, v7, v8, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1501
    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1504
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1506
    :cond_75d
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1511
    :cond_760
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1512
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1513
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1514
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_7e0

    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    if-nez v2, :cond_7e0

    .line 1515
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 1516
    new-instance v3, Landroid/graphics/PorterDuffColorFilter;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->solidColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1517
    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v10, 0x1

    .line 1518
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1519
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1520
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextOpacityShadowInclude()Z

    move-result v3

    if-eqz v3, :cond_7ab

    .line 1521
    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1523
    :cond_7ab
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1524
    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    int-to-float v3, v3

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1525
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/Rect;

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1526
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 1527
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v11, 0x0

    invoke-direct {v4, v11, v11, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v5, Landroid/graphics/Rect;

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    neg-int v7, v6

    neg-int v8, v6

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    add-int/2addr v9, v6

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    add-int/2addr v10, v6

    invoke-direct {v5, v7, v8, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1525
    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1528
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1535
    :cond_7e0
    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    if-eqz v2, :cond_83c

    .line 1536
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1537
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bottom_padding:I

    const/16 v23, 0x2

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getRenderScaleF()F

    move-result v3

    div-float/2addr v2, v3

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflection_dy:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1538
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1539
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1540
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1541
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache_reflection:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/Rect;

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    .line 1542
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    .line 1543
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v11, 0x0

    invoke-direct {v3, v11, v11, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v4, Landroid/graphics/Rect;

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    invoke-direct {v4, v11, v11, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    .line 1541
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1544
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resetAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1545
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1551
    :cond_83c
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1552
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1553
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1554
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1555
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/Rect;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    const/4 v11, 0x0

    invoke-direct {v3, v11, v11, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v1, v2, v6, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1556
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->resetAlphaToPaint(Landroid/graphics/Paint;)V

    .line 1561
    :cond_868
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1563
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1565
    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    if-eqz v2, :cond_89d

    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    if-nez v2, :cond_89d

    .line 1566
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v4, v2

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v5, v2

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBg:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1567
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v4, v1

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v5, v1

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1568
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v4, v1

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v5, v1

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->paintSelected:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1573
    :cond_89d
    invoke-direct/range {p0 .. p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->drawHandles(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 2015
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->measure(II)V

    .line 2016
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    .line 2017
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    .line 2019
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    invoke-virtual {p0, p2, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setMeasuredDimension(II)V

    .line 2021
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float p1, p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setPivotX(F)V

    .line 2022
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float p1, p1

    div-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setPivotY(F)V

    return-void
.end method

.method public postInvalidate()V
    .registers 2

    .line 2687
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    if-nez v0, :cond_7

    .line 2688
    invoke-super {p0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->postInvalidate()V

    :cond_7
    return-void
.end method

.method public postInvalidate(IIII)V
    .registers 6

    .line 2694
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    if-nez v0, :cond_7

    .line 2695
    invoke-super {p0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->postInvalidate(IIII)V

    :cond_7
    return-void
.end method

.method public rearrange(IIII)V
    .registers 7

    if-eqz p2, :cond_21

    if-nez p1, :cond_5

    goto :goto_21

    :cond_5
    if-nez p3, :cond_8

    move p3, p1

    :cond_8
    if-nez p4, :cond_b

    move p4, p2

    .line 2163
    :cond_b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v0

    .line 2164
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v1

    int-to-float p3, p3

    div-float/2addr v0, p3

    int-to-float p3, p4

    div-float/2addr v1, p3

    int-to-float p1, p1

    mul-float/2addr v0, p1

    .line 2167
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    int-to-float p1, p2

    mul-float/2addr v1, p1

    .line 2168
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    :cond_21
    :goto_21
    return-void
.end method

.method public relativeScale(F)V
    .registers 3

    .line 249
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextSize()F

    move-result v0

    mul-float/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextSize(F)V

    return-void
.end method

.method public removeTexture()V
    .registers 2

    const/4 v0, 0x0

    .line 400
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    .line 401
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    .line 402
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public requestLayout()V
    .registers 2

    .line 2682
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->requestLayout()V

    :cond_7
    return-void
.end method

.method public restorePerspectivePoints()V
    .registers 4

    .line 1606
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/PointF;->set(FF)V

    .line 1607
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/PointF;->set(FF)V

    .line 1608
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 1609
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 1610
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public restoreRotations()V
    .registers 3

    const/4 v0, 0x0

    .line 1054
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisable3DRots:Z

    .line 1055
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisablePerspective:Z

    .line 1056
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisableRot:Z

    if-eqz v1, :cond_10

    .line 1057
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisableRot:Z

    .line 1058
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotateText(I)V

    .line 1060
    :cond_10
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public returnText()Ljava/lang/String;
    .registers 2

    .line 2090
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->returnActualText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public rotate3d(II)V
    .registers 3

    .line 708
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationX:I

    .line 709
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationY:I

    .line 710
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public rotateText(I)V
    .registers 3

    int-to-float p1, p1

    const/4 v0, 0x0

    .line 2061
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotateText(FZ)V

    return-void
.end method

.method public saveToBundle()Landroid/os/Bundle;
    .registers 7

    .line 2339
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2341
    const-string v1, "textReference"

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2342
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v1

    float-to-int v1, v1

    const-string v2, "shapeX"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2343
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v1

    float-to-int v1, v1

    const-string v2, "shapeY"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2344
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    const-string v2, "shapeOldContainerWidth"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2345
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v1

    const-string v2, "shapeOldContainerHeight"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2346
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-wide v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    double-to-int v1, v1

    const-string v2, "textMaxWidth"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2347
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextSize()F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "textTextSize"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2348
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "textRotation"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2350
    const-string v1, "objectHidden"

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2351
    const-string v1, "objectLocked"

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->locked:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2352
    const-string v1, "textTextString"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2353
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fontIntervalsToBundle(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "textTextFont"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2354
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->styleIntervalsToBundle(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "textBold"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2355
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->styleIntervalsToBundle(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "textItalic"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2356
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->styleIntervalsToBundle(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "textUnder"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2357
    const-string v1, "textAlignment"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextAlign()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2358
    const-string v1, "textLetterSpacing"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getLetterSpacing()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2359
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isWordSpacing()Z

    move-result v1

    const-string v2, "tLSWrds"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2360
    const-string v1, "textJustify"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextJustify()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2361
    const-string v1, "textLineSpacing"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getLineSpacing()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2362
    const-string v1, "textBgEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_enabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2363
    const-string v1, "textBgColor"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_color:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2365
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const-string v2, "textBgGradientV2"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2367
    const-string v1, "textBgFillType"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_fill_type:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2368
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalL:F

    float-to-int v1, v1

    const-string v2, "textBgPaddingLeft"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2369
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalR:F

    float-to-int v1, v1

    const-string v2, "textBgPaddingRight"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2370
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalT:F

    float-to-int v1, v1

    const-string v2, "textBgPaddingTop"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2371
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalB:F

    float-to-int v1, v1

    const-string v2, "textBgPaddingBottom"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2372
    const-string v1, "textBgBorderRadius"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_border_radius:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2374
    const-string v1, "textStrokeEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2375
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "textStrokeWidth"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2376
    const-string v1, "textStrokeColor"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2377
    const-string v1, "textStrokeFillType"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeFillType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2378
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const-string v2, "textStrokeGradientV2"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2380
    const-string v1, "textInnerEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInnerEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2381
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_r:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "textInnerRadius"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2382
    const-string v1, "textInnerColor"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInnerColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2383
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dx:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "textInnerDx"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2384
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dy:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "textInnerDy"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2385
    const-string v1, "textOuterEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuterShadowEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2386
    const-string v1, "textOuterGlowEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuterGlowEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2387
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_radius:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "textOuterRadius"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2388
    const-string v1, "textOuterColor"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuterShadowColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2389
    const-string v1, "textOuterDx"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2390
    const-string v1, "textOuterDy"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2391
    const-string v1, "textRotationX"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationX:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2392
    const-string v1, "textRotationY"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textRotationY:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2394
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->colorIntervalsToBundle(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "textTextColor"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2396
    const-string v1, "textEmbossEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isEmbossEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2397
    const-string v1, "textEmbossLightAngle"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossLightAngle()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2398
    const-string v1, "textEmbossIntensity"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossIntensity()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2399
    const-string v1, "textEmbossAmbient"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossAmbient()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2400
    const-string v1, "textEmbossHardness"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossHardness()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2401
    const-string v1, "textEmbossBevel"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossBevel()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2402
    const-string v1, "textEmbossIncludeStroke"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isEmbossIncludeStroke()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2404
    const-string v1, "textThreeDEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2405
    const-string v1, "textThreeDViewType"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDViewType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2406
    const-string v1, "textThreeDDepth"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepth()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2407
    const-string v1, "textThreeDDepthFillType"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthFillType()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2408
    const-string v1, "textThreeDDepthColorFill"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthColorFill()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2409
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const-string v2, "textThreeDDepthGradientFillV2"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2411
    const-string v1, "textThreeDDepthColorAutomatic"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDDepthColorAutomatic()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2412
    const-string v1, "textThreeDDepthDarken"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthDarken()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2413
    const-string v1, "textThreeDStokeInclude"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDStokeInclude()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2415
    const-string v1, "textThreeDObAn"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDObliqueAngle()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2417
    const-string v1, "textThreeDLightingEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDLightingEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2418
    const-string v1, "textThreeDLightingIntensity"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingIntensity()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2419
    const-string v1, "textThreeDLightingShadow"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingShadow()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2420
    const-string v1, "textThreeDLightingSpecularHardness"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingSpecularHardness()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2422
    const-string v1, "textOpacity"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextOpacity()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2423
    const-string v1, "textOpacityShadowInclude"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextOpacityShadowInclude()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2425
    const-string v1, "textThreeDShadowEnabled"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isShadow_3d_enabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2426
    const-string v1, "textThreeDShadowColor"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_color()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2427
    const-string v1, "textThreeDShadowTransparency"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_transparency()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2428
    const-string v1, "textThreeDShadowBlur"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_radius()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2429
    const-string v1, "textThreeDShadowExpand"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_expand()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2431
    const-string v1, "textPerEn"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isPerspectiveEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2432
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const-string v3, "textPerP1X"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2433
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const-string v3, "textPerP2X"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2434
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const-string v3, "textPerP3X"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2435
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const-string v3, "textPerP4X"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2436
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const-string v3, "textPerP1Y"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2437
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const-string v3, "textPerP2Y"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2438
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const-string v3, "textPerP3Y"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2439
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const-string v2, "textPerP4Y"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2441
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const-string v2, "textTextGradientV2"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2443
    const-string v1, "textTextFillType"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2444
    const-string v1, "textTextCurve"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getCurve()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2445
    const-string v1, "textReflectionEnabled"

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2446
    const-string v1, "textReflectionOffset"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflection_dy:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2448
    const-string v1, "textTextureImageSrcV2"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2450
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "textTextureImageSrc"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2451
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->texturePortion:Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureInRot:I

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipH:Z

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipV:Z

    const/4 v5, 0x0

    invoke-static {v1, v2, v5, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->makeBundle(Landroid/graphics/RectF;IZZZ)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "textTextureImageCropInfo"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2452
    const-string v1, "textTextureMaintainAspect"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextureMaintainAspect()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2453
    const-string v1, "textTextureScale"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextureScale()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2455
    const-string v1, "B8aw"

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2456
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    if-eqz v1, :cond_3b6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    if-eqz v1, :cond_3b6

    .line 2457
    const-string v1, "r3g9"

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskIn:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2458
    const-string v1, "3EBs"

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2460
    :cond_3b6
    const-string v1, "ZpG28v"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInPaddingLeft()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2461
    const-string v1, "deNYb4"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInPaddingRight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public selectMe()V
    .registers 3

    .line 833
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;

    if-eqz v0, :cond_d

    .line 834
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    if-nez v1, :cond_d

    .line 835
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;->onEvent_SelectText(I)V

    :cond_d
    return-void
.end method

.method public set3dDepth(IIIZ)V
    .registers 5

    .line 581
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepth:I

    .line 582
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthDarken:I

    .line 583
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDQuality:I

    .line 584
    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDStokeInclude:Z

    .line 585
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public set3dDepthColor(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V
    .registers 5

    .line 574
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthFillType:I

    .line 575
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorFill:I

    .line 576
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 577
    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDDepthColorAutomatic:Z

    .line 578
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public set3dEnabled(Z)V
    .registers 2

    .line 560
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDEnabled:Z

    .line 561
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public set3dLighting(ZIIII)V
    .registers 6

    .line 566
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingEnabled:Z

    .line 567
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossLightAngle:I

    .line 568
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingIntensity:I

    .line 569
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingShadow:I

    .line 570
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDLightingSpecularHardness:I

    .line 571
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public set3dObliqueAngle(I)V
    .registers 2

    .line 290
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDObliqueAngle:I

    .line 291
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public set3dViewType(I)V
    .registers 2

    .line 555
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->threeDViewType:I

    .line 556
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setBezierMaskBundle(Landroid/os/Bundle;)V
    .registers 2

    .line 1095
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    return-void
.end method

.method public setBezierMaskEnabled(Z)V
    .registers 3

    .line 1064
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    if-eq v0, p1, :cond_9

    .line 1065
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskEnabled:Z

    .line 1066
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    :cond_9
    return-void
.end method

.method public setBezierMaskIn(Z)V
    .registers 3

    .line 1082
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskIn:Z

    if-eq v0, p1, :cond_9

    .line 1083
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskIn:Z

    .line 1084
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    :cond_9
    return-void
.end method

.method public setBezierMaskPath(Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;)V"
        }
    .end annotation

    .line 1089
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskPath:Ljava/util/ArrayList;

    .line 1090
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1091
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setBold(II)V
    .registers 4

    .line 2095
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setBoldToSelection(II)V

    .line 2096
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    .line 2097
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 2098
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setBolds(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 3

    if-eqz p1, :cond_6

    .line 614
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    :cond_6
    return-void
.end method

.method public setColorFill(I)V
    .registers 4

    .line 628
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextLength()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setColorFill(III)V

    return-void
.end method

.method public setColorFill(III)V
    .registers 6

    const/4 v0, 0x1

    .line 631
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    .line 632
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 633
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setColorToSelection(III)V

    .line 634
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    .line 635
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setColors(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 4

    if-eqz p1, :cond_13

    const/4 v0, 0x1

    .line 589
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    .line 590
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 591
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    :cond_13
    return-void
.end method

.method public setCurve(I)V
    .registers 3

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    .line 823
    :goto_5
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isCurved:Z

    .line 824
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setCurve(I)V

    .line 825
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    .line 826
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    return-void
.end method

.method public setEmboss(ZIIIII)V
    .registers 7

    .line 541
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossEnabled:Z

    .line 542
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossLightAngle:I

    .line 543
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIntensity:I

    .line 544
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossAmbient:I

    .line 545
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossHardness:I

    .line 546
    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossBevel:I

    .line 547
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setEmbossIncludeStroke(Z)V
    .registers 2

    .line 550
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->EmbossIncludeStroke:Z

    .line 551
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setFill_type(I)V
    .registers 2

    .line 676
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    return-void
.end method

.method public setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 3

    if-eqz p1, :cond_6

    .line 608
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    :cond_6
    return-void
.end method

.method public setGradientFill(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 3

    const/4 v0, 0x2

    .line 639
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fill_type:I

    if-eqz p1, :cond_a

    .line 640
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 641
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setHidden(Z)V
    .registers 3

    .line 441
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    .line 442
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    if-eq v0, p1, :cond_9

    .line 444
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    :cond_9
    return-void
.end method

.method public setInPadding(II)V
    .registers 4

    .line 231
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    .line 232
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingRight:I

    .line 233
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updatePaddings()V

    .line 235
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    .line 236
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    return-void
.end method

.method public setInnerShadow(ZFFFI)V
    .registers 12

    .line 775
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hasInnerShadow:Z

    .line 776
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setInnerShadow(ZFFFI)V

    .line 777
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setItalic(II)V
    .registers 4

    .line 2101
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setItalicToSelection(II)V

    .line 2102
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    .line 2103
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 2104
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setItalics(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 3

    if-eqz p1, :cond_6

    .line 619
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    :cond_6
    return-void
.end method

.method public setJustify(Z)V
    .registers 3

    .line 961
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setJustifyAlign(Z)V

    .line 962
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 963
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setLayersListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;)V
    .registers 2

    .line 263
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->layersListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;

    return-void
.end method

.method public setLetterSpacing(I)V
    .registers 3

    .line 690
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpace(I)V

    .line 691
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    .line 692
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    return-void
.end method

.method public setLineSpacing(I)V
    .registers 5

    .line 2120
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    int-to-float v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLineSpacing(FF)V

    .line 2121
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->spacing:I

    .line 2122
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 2123
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setLocked(Z)V
    .registers 3

    .line 449
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hidden:Z

    .line 450
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->locked:Z

    if-eq v0, p1, :cond_9

    .line 452
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    :cond_9
    return-void
.end method

.method public setMax(F)V
    .registers 5

    .line 1867
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    float-to-double v1, p1

    iput-wide v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_13

    .line 1870
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    const/high16 p1, 0x4f000000

    goto :goto_25

    .line 1873
    :cond_13
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 1876
    :goto_25
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaxWidth(I)V

    .line 1878
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    .line 1879
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    return-void
.end method

.method public setNewTextureSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILandroid/graphics/RectF;ZZ)V
    .registers 6

    .line 377
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    .line 378
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureInRot:I

    .line 379
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->texturePortion:Landroid/graphics/RectF;

    .line 380
    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipH:Z

    .line 381
    iput-boolean p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureFlipV:Z

    const/16 p1, 0xa

    .line 382
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureScale:I

    const/4 p1, 0x0

    .line 383
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureMaintainAspect:Z

    const/4 p1, 0x0

    .line 385
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    .line 386
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setNewTextureSrc(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_10

    .line 390
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    .line 391
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    goto :goto_17

    .line 393
    :cond_10
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    :goto_17
    const/4 p1, 0x0

    .line 395
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    .line 396
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setOuterShadow(ZZFIII)V
    .registers 8

    .line 735
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_enabled:Ljava/lang/Boolean;

    if-eqz p1, :cond_26

    .line 737
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_glow_enabled:Z

    .line 738
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_radius:F

    .line 739
    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    .line 740
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dx:I

    .line 741
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_dy:I

    float-to-double p1, p3

    .line 742
    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    const-wide/high16 p4, 0x4000000000000000L    # 2.0

    mul-double/2addr p1, p4

    double-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    const/high16 p1, 0x3f800000    # 1.0f

    cmpg-float p1, p3, p1

    if-gez p1, :cond_26

    const/4 p1, 0x0

    .line 744
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    .line 748
    :cond_26
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setOuterShadowColor(I)V
    .registers 2

    .line 731
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_color:I

    .line 732
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public setPerspectiveEnabled(Z)V
    .registers 2

    .line 1595
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectiveEnabled:Z

    .line 1596
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public setPerspectivePoints(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 7

    .line 1599
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 1600
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v0, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v0, p2}, Landroid/graphics/PointF;->set(FF)V

    .line 1601
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget p2, p3, Landroid/graphics/PointF;->x:F

    iget p3, p3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p2, p3}, Landroid/graphics/PointF;->set(FF)V

    .line 1602
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget p2, p4, Landroid/graphics/PointF;->x:F

    iget p3, p4, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p2, p3}, Landroid/graphics/PointF;->set(FF)V

    .line 1603
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public setReflection(ZI)V
    .registers 3

    .line 1861
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    .line 1862
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflection_dy:I

    .line 1863
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setRenderMode(ZF)V
    .registers 3

    .line 81
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderMode:Z

    .line 82
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderScaleF:F

    .line 83
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->unloadBitmaps()V

    const/4 p1, 0x1

    .line 84
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->need_redraw:Z

    return-void
.end method

.method public setShadow3d(ZIIII)V
    .registers 6

    .line 299
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_enabled:Z

    .line 300
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_color:I

    .line 301
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_transparency:I

    .line 302
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    .line 303
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_expand:I

    .line 304
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setShadow_3d_color(I)V
    .registers 2

    .line 312
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_color:I

    .line 313
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public setShadow_3d_enabled(Z)V
    .registers 2

    .line 307
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_enabled:Z

    .line 308
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedrawUpdateParent()V

    return-void
.end method

.method public setShadow_3d_expand(I)V
    .registers 2

    .line 295
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_expand:I

    .line 296
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedrawUpdateParent()V

    return-void
.end method

.method public setShadow_3d_radius(I)V
    .registers 2

    .line 322
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_radius:I

    .line 323
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedrawUpdateParent()V

    return-void
.end method

.method public setShadow_3d_transparency(I)V
    .registers 2

    .line 317
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->shadow_3d_transparency:I

    .line 318
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public setSpaceWords(Z)V
    .registers 3

    .line 684
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setWordSpacing(Z)V

    .line 685
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    .line 686
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    return-void
.end method

.method public setStroke(ZFIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 12

    .line 801
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setStrokeFill(ZFIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 802
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 803
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setText(Ljava/lang/String;Z)V
    .registers 4

    const/4 v0, -0x1

    .line 2182
    invoke-virtual {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setText(Ljava/lang/String;ZI)V

    return-void
.end method

.method public setText(Ljava/lang/String;ZI)V
    .registers 7

    .line 2186
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->returnActualText()Ljava/lang/String;

    move-result-object v0

    .line 2187
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->countLines(Ljava/lang/String;)I

    move-result v0

    .line 2188
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getLineCount()I

    move-result v1

    .line 2191
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v2, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 2193
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->neverEdited:Z

    if-ne v1, v0, :cond_28

    .line 2196
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p3, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    .line 2197
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    const v0, 0x7fffffff

    invoke-virtual {p3, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaxWidth(I)V

    .line 2200
    :cond_28
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p3, p1, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->measure(II)V

    .line 2201
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    .line 2202
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    if-eqz p2, :cond_5d

    .line 2204
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result p2

    sub-float/2addr p1, p2

    .line 2206
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float p2, p2

    cmpl-float p2, p2, p1

    if-lez p2, :cond_5d

    .line 2207
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    float-to-double v0, p1

    iput-wide v0, p2, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    .line 2208
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    float-to-int p1, p1

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaxWidth(I)V

    .line 2211
    :cond_5d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->layersListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;

    if-eqz p1, :cond_64

    .line 2212
    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;->textChanged()V

    .line 2214
    :cond_64
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 2215
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setTextAlign(I)V
    .registers 3

    .line 956
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setGravity(I)V

    .line 957
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 958
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setTextFont(Landroid/os/Bundle;)V
    .registers 2

    if-eqz p1, :cond_9

    .line 654
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bundleToFontIntervals(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextFont(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    :cond_9
    return-void
.end method

.method public setTextFont(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 3

    .line 647
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 648
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 649
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setTextOpacity(I)V
    .registers 2

    .line 1619
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacity:I

    .line 1620
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public setTextOpacityShadowInclude(Z)V
    .registers 2

    .line 1628
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textOpacityShadowInclude:Z

    .line 1629
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public setTextSize(F)V
    .registers 3

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_6

    goto :goto_8

    :cond_6
    const/high16 p1, 0x3f800000    # 1.0f

    .line 2048
    :goto_8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateTextSize(F)V

    .line 2049
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 2050
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setTextureMaintainAspect(Z)V
    .registers 2

    .line 360
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureMaintainAspect:Z

    .line 361
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setTextureScale(I)V
    .registers 2

    .line 356
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureScale:I

    .line 357
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V
    .registers 2

    .line 420
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;

    return-void
.end method

.method public setUnderline(II)V
    .registers 4

    .line 2107
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setUnderToSelection(II)V

    .line 2108
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    .line 2109
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 2110
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public setUnders(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 3

    if-eqz p1, :cond_6

    .line 624
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    :cond_6
    return-void
.end method

.method solidColor(I)I
    .registers 5

    .line 1577
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    const/16 v2, 0xff

    invoke-static {v2, v0, v1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    return p1
.end method

.method styleIntervalsToBundle(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)Landroid/os/Bundle;
    .registers 9

    .line 2240
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2242
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x1

    move v2, v1

    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 2243
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 2244
    const-string v5, "textsIntervalsStart"

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2245
    const-string v5, "textsIntervalsEnd"

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v3

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2246
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "interval"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    add-int/2addr v2, v1

    goto :goto_f

    :cond_45
    return-object v0
.end method

.method public tempDisableRotations(ZZZ)V
    .registers 4

    .line 1046
    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisablePerspective:Z

    .line 1047
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisableRot:Z

    .line 1048
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisable3DRots:Z

    if-eqz p1, :cond_d

    .line 1049
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotateText(I)V

    .line 1050
    :cond_d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public toggleSelect(Z)V
    .registers 3

    .line 2079
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    if-eq p1, v0, :cond_10

    .line 2080
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected:Z

    .line 2081
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->layersListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;

    if-eqz v0, :cond_d

    .line 2082
    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;->selectionChanged(Z)V

    .line 2084
    :cond_d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    :cond_10
    return-void
.end method

.method public unhideTemp()V
    .registers 2

    .line 435
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpHidden:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    .line 436
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setHidden(Z)V

    .line 437
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tmpHidden:Z

    :cond_a
    return-void
.end method

.method unloadBitmaps()V
    .registers 2

    const/4 v0, 0x0

    .line 2670
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textureBmb:Landroid/graphics/Bitmap;

    .line 2671
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    .line 2672
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer:Landroid/graphics/Bitmap;

    .line 2673
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_3d:Landroid/graphics/Bitmap;

    .line 2674
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_shadow_outer_reflection:Landroid/graphics/Bitmap;

    .line 2675
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_cache_reflection:Landroid/graphics/Bitmap;

    .line 2676
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    .line 2677
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->need_redraw:Z

    return-void
.end method

.method public updateBackground(ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;FFFFI)V
    .registers 10

    .line 972
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isBackgroundEnabled:Z

    if-eqz p1, :cond_1c

    .line 974
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_fill_type:I

    if-eqz p4, :cond_d

    .line 975
    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_usedGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 976
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_color:I

    .line 977
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalL:F

    .line 978
    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addHorizontalR:F

    .line 979
    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalT:F

    .line 980
    iput p8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_addVerticalB:F

    .line 981
    iput p9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->background_border_radius:I

    .line 983
    :cond_1c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->invalidate()V

    return-void
.end method

.method public updateOuter_Shadow(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 10

    .line 1904
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_radius:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_9

    return-object p1

    .line 1907
    :cond_9
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_padding:I

    mul-int/lit8 v2, v1, 0x2

    add-int/2addr v0, v2

    int-to-float v0, v0

    mul-float/2addr v0, p2

    float-to-int v0, v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v2, v1

    int-to-float v1, v2

    mul-float/2addr v1, p2

    float-to-int v1, v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1910
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_shadow_radius:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v1, v2

    mul-float/2addr v3, p2

    .line 1911
    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->outer_glow_enabled:Z

    if-eqz v4, :cond_39

    float-to-int p2, v3

    .line 1912
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->addPadding(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1913
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->dilate(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    .line 1914
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_3f

    :cond_39
    mul-float v3, v1, p2

    .line 1919
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1921
    :goto_3f
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1922
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x1

    .line 1923
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1924
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1925
    new-instance v4, Landroid/graphics/BlurMaskFilter;

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v4, v3, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 1927
    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {v3, v6, v6, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1928
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v5

    sub-float/2addr v4, v5

    float-to-int v4, v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v2

    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    sub-float/2addr v5, v2

    float-to-int v2, v5

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Rect;->offset(II)V

    const/4 v2, 0x0

    .line 1930
    invoke-virtual {p2, p1, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-object v0
.end method

.method public updateSpans(Z)V
    .registers 3

    .line 595
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    if-nez p1, :cond_10

    .line 597
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    .line 598
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void

    .line 601
    :cond_10
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textDraw:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    .line 602
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->requestLayout()V

    .line 603
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->fullRedraw()V

    return-void
.end method

.method public visibilityCheck()V
    .registers 2

    .line 2149
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isNotVisible()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2150
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->makeMeVisible()V

    :cond_9
    return-void
.end method
