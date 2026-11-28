var _blendmodeNormalPrevious = gpu_get_blendmode_normal();
gpu_set_blendmode_normal(101);
ghostEffectPercent = 1 - image_alpha;
ghostEffectAlpha = ghostEffectAlphaMax * ghostEffectPercent;
ghostEffectColorPercent = ghostEffectColorPercentMax * ghostEffectPercent;
ghostEffectCopyNumber = ghostEffectCopyNumberMax;
draw_clear_alpha(c_black, 0);

if (image_alpha > 0)
    scr_drawSurfaceClipped(surface, 0, 0, 0, 0, surfaceSize, surfaceSize, 1, 1, color_premultalpha(16777215, image_alpha), image_alpha);

if (ghostEffectPercent > 0)
{
    var _color = color_premultalpha(ghostEffectColor, ghostEffectAlpha);
    
    for (var _i = 1; _i <= ghostEffectCopyNumberMax; _i++)
    {
        var _angle = (current_time / 200) + (_i * 5);
        var _offsetX = cos(_angle) * ghostEffectPercent;
        var _offsetY = sin(-_angle) * ghostEffectPercent;
        scr_drawSurfaceSolid(surface, global.cameraScale, _offsetX, _offsetY, 1, 1, 0, _color, ghostEffectAlpha, ghostEffectColorPercent, 0.01, 0, 0, surfaceSize, surfaceSize);
    }
}

gpu_set_blendmode_normal(_blendmodeNormalPrevious);
