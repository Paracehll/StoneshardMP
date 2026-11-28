var _dayNightColorArray = o_globalmap.dayNightColorArray;
var _dayNightColor = o_globalmap.dayNightColor;
var _timeDayNormalized = scr_timeDayNormalized();
var _startGridX = max(0, startGridX - 1);
var _startGridY = max(0, startGridY - 1);
var _endGridX = min(global.worldWidth, endGridX + 1);
var _endGridY = min(global.worldHeight, endGridY + 1);
var _offsetX = -startGridX * 52;
var _offsetY = -startGridY * 52;

if (__is_undefined(scr_globalmapCacheGet(key)))
{
    var _surface = surface_create(surfaceWidth, surfaceHeight);
    surface_set_target(_surface);
    gpu_set_blendmode_normal(100);
    scr_drawBG(0, 0, surfaceWidth, surfaceHeight, make_color_rgb(110, 114, 54));
    scr_globalmapBatchDrawGrid(global.glmapBatchGridSnow, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridSteppe, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    scr_globalmapBatchDrawArray(global.glmapBatchArrayGround, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    __gpu_set_blendmode(102);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridSea, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    __gpu_set_blendmode(0);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridWater, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridRoad, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    scr_globalmapBatchDrawArray(global.glmapBatchArrayMountBottom, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridTree, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridEncounter, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridSingleTree, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    scr_globalmapBatchDrawArray(global.glmapBatchArrayMountTop, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
    gpu_set_blendmode_normal(0);
    __surface_reset_target();
    scr_globalmapCacheAdd(key, _surface, _startGridX, _startGridY, _endGridX, _endGridY);
}

gpu_set_blendmode_normal(101);
shader_set(shd_saturation);
shader_set_uniform_f(uSaturationAmount, global.dayNightGlmapSaturation);
scr_globalmapCacheDraw(key, 0, 0, surfaceScale, surfaceScale, color_premultalpha(_dayNightColor, 1), 1);
shader_reset();
gpu_set_blendmode_normal(0);
var _lightAlpha = 0;

if (_timeDayNormalized >= 0.85 && _timeDayNormalized <= 0.95)
    _lightAlpha = 1 - scr_convertToNewRange(0.95 - _timeDayNormalized, 0, 1, 0, 0.1);
else if (_timeDayNormalized >= 0.95 || _timeDayNormalized <= 0.15)
    _lightAlpha = 1;
else if (_timeDayNormalized >= 0.15 && _timeDayNormalized <= 0.25)
    _lightAlpha = scr_convertToNewRange(0.25 - _timeDayNormalized, 0, 1, 0, 0.1);

if (_lightAlpha != 0)
{
    gpu_set_blendmode_normal(100);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridLight, _startGridX, _startGridY, _endGridX, _endGridY, color_premultalpha(16777215, _lightAlpha), surfaceScale, _offsetX, _offsetY, 0, _lightAlpha);
    gpu_set_blendmode_normal(0);
}
