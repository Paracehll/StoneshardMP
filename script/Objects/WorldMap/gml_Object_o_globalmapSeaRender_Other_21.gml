event_inherited();
var _dayNightColor = guiParent.dayNightColor;
var _dayNightColorArray = guiParent.dayNightColorArray;
var _speedMultiplier = guiParent.seaCloudsSpeedMultiplier;
var _mapOffsetX = guiParent.mapOffsetX;
var _mapOffsetY = guiParent.mapOffsetY;
var _mapScale = guiParent.mapScale;
var _drawScale = _mapScale * surfaceScale;
var _worldCell = 52 * _mapScale;
var _startGridX = floor(_mapOffsetX / _worldCell);
var _startGridY = floor(_mapOffsetY / _worldCell);
var _endGridX = min(global.worldWidth, _startGridX + ceil(drawAreaWidth / _worldCell) + 1);
var _endGridY = min(global.worldHeight, _startGridY + ceil(drawAreaHeight / _worldCell) + 1);
var _gridOffsetX = scr_guiPositionNormalize((_mapOffsetX - (_startGridX * _worldCell)) + (_startGridX * _worldCell), guiPositionPrecision);
var _gridOffsetY = scr_guiPositionNormalize((_mapOffsetY - (_startGridY * _worldCell)) + (_startGridY * _worldCell), guiPositionPrecision);
gpu_set_blendmode_normal(100);
shader_set(shd_saturation);
shader_set_uniform_f(uSaturationAmount, global.dayNightGlmapSaturation);
scr_drawBG(0, 0, surfaceWidth, surfaceHeight, make_color_rgb((96 * _dayNightColorArray[0]) / 255, (72 * _dayNightColorArray[1]) / 255, (46 * _dayNightColorArray[2]) / 255));
scr_globalmapBatchDrawGrid(global.glmapBatchGridSea, _startGridX, _startGridY, _endGridX, _endGridY, _dayNightColor, _drawScale, -_gridOffsetX * surfaceScale, -_gridOffsetY * surfaceScale, floor(seaImageIndex) * seaTilesNumber);
shader_reset();
gpu_set_blendmode_normal(0);
seaImageIndex += (seaImageSpeed * _speedMultiplier);

if (seaImageIndex >= seaImageNumber)
    seaImageIndex = 0;
