function scr_unitRenderDrawSurface(arg0)
{
    with (arg0)
    {
        var _cameraScale = global.cameraScale;
        var _cameraScaleNormalized = global.cameraScaleNormalized;
        var _surface = scr_atlasRenderSurfaceGet(surfaceIndex);
        var _surfaceOffsetX = surfaceOffsetX;
        var _surfaceOffsetY = surfaceOffsetY;
        var _surfaceSize = surfaceSize * _cameraScaleNormalized;
        var _borderLeft = 0;
        var _borderTop = 0;
        var _bordersWidth = _surfaceSize;
        var _bordersHeight = _surfaceSize;
        var _blendmodeNormalPrevious = gpu_get_blendmode_normal();
        
        if (isGround == 0)
        {
            if (waterDrawState == 1)
            {
                _borderTop = 0;
                _bordersHeight = surfaceOriginY;
            }
            else
            {
                _borderTop = surfaceOriginY;
                _bordersHeight = _surfaceSize - _borderTop;
            }
        }
        
        var _surfaceOriginX = -(surfaceOriginX - _borderLeft);
        var _surfaceOriginY = -(surfaceOriginY - _borderTop);
        var _surfaceDrawX = rotate_x(stX, _surfaceOriginX, _surfaceOriginY, stScaleX, stScaleY, image_angle);
        var _surfaceDrawY = rotate_y(stY, _surfaceOriginX, _surfaceOriginY, stScaleX, stScaleY, image_angle);
        gpu_set_blendmode_normal(101);
        draw_surface_general(_surface, _surfaceOffsetX + (_borderLeft * _cameraScale), _surfaceOffsetY + (_borderTop * _cameraScale), _bordersWidth * _cameraScale, _bordersHeight * _cameraScale, _surfaceDrawX, _surfaceDrawY, stScaleX * _cameraScaleNormalized, stScaleY * _cameraScaleNormalized, image_angle, 16777215, 16777215, 16777215, 16777215, 1);
        gpu_set_blendmode_normal(_blendmodeNormalPrevious);
    }
}
