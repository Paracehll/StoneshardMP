event_inherited();
var _dayNightColor = guiParent.dayNightColor;
var _speedMultiplier = guiParent.seaCloudsSpeedMultiplier;
var _mapWidth = guiParent.mapWidth;
var _mapHeight = guiParent.mapHeight;
var _mapOffsetX = guiParent.mapOffsetX;
var _mapOffsetY = guiParent.mapOffsetY;
var _mapScale = guiParent.mapScale;
var _drawScale = _mapScale * surfaceScale;
var _worldCell = 52 * _mapScale;
var _startGridX = floor(_mapOffsetX / _worldCell);
var _startGridY = floor(_mapOffsetY / _worldCell);
var _endGridX = min(global.worldWidth, _startGridX + ceil(drawAreaWidth / _worldCell) + 1);
var _endGridY = min(global.worldHeight, _startGridY + ceil(drawAreaHeight / _worldCell) + 1);
var _gridOffsetX = _mapOffsetX - (_startGridX * _worldCell);
var _gridOffsetY = _mapOffsetY - (_startGridY * _worldCell);
gpu_set_blendmode_ext(bm_one, bm_zero);
var _cloudsListSize = ds_list_size(global.cloudsList) / 8;
var _i = 0;

repeat (_cloudsListSize)
{
    var _x = ds_list_find_value(global.cloudsList, _i);
    var _y = ds_list_find_value(global.cloudsList, _i + 1);
    var _spriteWidth = ds_list_find_value(global.cloudsList, _i + 2);
    var _spriteHeight = ds_list_find_value(global.cloudsList, _i + 3);
    var _surfaceX = ((_x * _mapScale) - _mapOffsetX) * surfaceScale;
    var _surfaceY = ((_y * _mapScale) - _mapOffsetY) * surfaceScale;
    
    if (scr_isInBounds(_surfaceX, _surfaceY, _spriteWidth * _drawScale, _spriteHeight * _drawScale, 0, 0, surfaceWidth, surfaceHeight))
    {
        var _spriteIndex = ds_list_find_value(global.cloudsList, _i + 4);
        var _imageIndex = ds_list_find_value(global.cloudsList, _i + 5);
        var _imageSpeed = ds_list_find_value(global.cloudsList, _i + 6);
        draw_sprite_ext(_spriteIndex, floor(_imageIndex), _surfaceX, _surfaceY, _drawScale, _drawScale, 0, _dayNightColor, 1);
        
        if (_imageSpeed != 0)
        {
            var _imageNumber = ds_list_find_value(global.cloudsList, _i + 7);
            _imageIndex += _imageSpeed;
            
            if (_imageIndex >= _imageNumber)
                _imageIndex = 0;
            
            ds_list_set(global.cloudsList, _i + 5, _imageIndex);
        }
    }
    
    if ((_x + _spriteWidth) <= 0 || _y >= _mapHeight)
    {
        repeat (8)
            ds_list_delete(global.cloudsList, _i);
    }
    else
    {
        ds_list_set(global.cloudsList, _i, ds_list_find_value(global.cloudsList, _i) - (global.cloudsSpeed * _speedMultiplier));
        ds_list_set(global.cloudsList, _i + 1, ds_list_find_value(global.cloudsList, _i + 1) + (global.cloudsSpeed * _speedMultiplier));
        _i += 8;
    }
}

global.cloudsGridX += (global.cloudsSpeed * _speedMultiplier);
global.cloudsGridY += (global.cloudsSpeed * _speedMultiplier);

if (global.cloudsGridX >= global.cloudsCellWidth)
{
    for (_i = 0; _i < global.cloudsCellsY; _i++)
    {
        if (scr_chance_value(50))
            scr_globalmapCloudCreate(global.cloudsCellsX, _i);
    }
    
    global.cloudsGridX = 0;
}

if (global.cloudsGridY >= global.cloudsCellHeight)
{
    for (_i = 0; _i < global.cloudsCellsX; _i++)
    {
        if (scr_chance_value(50))
            scr_globalmapCloudCreate(_i, -1);
    }
    
    global.cloudsGridY = 0;
}

__gpu_set_blendmode(0);
