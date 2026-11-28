circleTilesList = __dsDebuggerListCreate();
drawFogTiles = __dsDebuggerListCreate();
bresenhemsTileList = __dsDebuggerListCreate();
tempTiles = __dsDebuggerListCreate();
scr_fogrender_init();
isLightingAlternative = true;
isFogAlternative = true;
fogAnimStatic = 0;
fogMaskSize = 40;
fogCenterX = fogMaskSize div 2;
fogCenterY = fogMaskSize div 2;
fogMask = __dsDebuggerGridCreate(fogMaskSize, fogMaskSize);
fogExtraWidth = 0;
fogExtraHeight = 0;
fogWriteValue = 1;
fogUpperToRedraw = false;

fogMaskDraw = function()
{
    for (var i = 0; i < fogMaskSize; i++)
    {
        for (var j = 0; j < fogMaskSize; j++)
        {
            var _open = ds_grid_get(fogMask, i, j) == 1;
            var _x = i - fogCenterX;
            var _y = j - fogCenterY;
            
            with (o_player)
            {
                _x += grid_x;
                _y += grid_y;
            }
            
            _x = _x * 26;
            _y = _y * 26;
            
            if (!_open)
            {
                draw_set_alpha(0.5);
                draw_rectangle(_x, _y, (_x + 26) - 1, (_y + 26) - 1, false);
                draw_set_alpha(1);
            }
        }
    }
};

fogTilesOpen = function(arg0)
{
    var _fogTilesWidth = ds_grid_width(fogTiles);
    var _fogTilesHeight = ds_grid_height(fogTiles);
    var _count = ds_list_size(arg0);
    
    for (var i = 0; i < _count; i += 2)
    {
        var _drawFogTiles_x = ds_list_find_value(arg0, i);
        var _drawFogTiles_y = ds_list_find_value(arg0, i + 1);
        
        if (_drawFogTiles_x < _fogTilesWidth && _drawFogTiles_y < _fogTilesHeight && _drawFogTiles_x >= 0 && _drawFogTiles_y >= 0)
            ds_grid_set(fogTiles, _drawFogTiles_x, _drawFogTiles_y, 0);
    }
};

fogUpperRedraw = function()
{
    var _fogTilesWidth = ds_grid_width(fogTiles);
    var _fogTilesHeight = ds_grid_height(fogTiles);
    
    if (!surface_exists(upperFog))
        upperFog = surface_create(FogWidth, FogHeight);
    
    surface_set_target(upperFog);
    draw_clear_alpha(c_white, 0);
    
    if (isFogAlternative)
    {
        for (var i = 0; i < _fogTilesWidth; i++)
        {
            for (var j = 0; j < _fogTilesHeight; j++)
            {
                if (ds_grid_get(fogTiles, i, j) == 0)
                    draw_point_color(i, j, c_black);
            }
        }
    }
    else
    {
        for (var i = 0; i < _fogTilesWidth; i++)
        {
            for (var j = 0; j < _fogTilesHeight; j++)
            {
                if (ds_grid_get(fogTiles, i, j) == 0)
                    draw_sprite(s_fog, 0, i * 26, j * 26);
            }
        }
    }
    
    __surface_reset_target();
};

fogSurfaceX = 0;
fogSurfaceY = 0;
var _resolution = scr_cameraResolutionGet();
gameWidth = _resolution[0];
gameHeight = _resolution[1];
gameScale = _resolution[2];
FogWidth = room_width + 26;
FogHeight = room_height + 26;
FogWidthTrue = FogWidth;
FogHeightTrue = FogHeight;

if (isFogAlternative)
{
    FogWidth = FogWidth div 26;
    FogHeight = FogHeight div 26;
}

grid_x = -4;
grid_y = -4;
distance = 0;
fog = -4;
mainFog = -4;
upperFog = -4;
upperFogTemp = -4;
upperFogAlpha = 0.5;

if (instance_exists(o_dungeon_controller))
    upperFogAlpha = 0.4;

var _fogCellsX = room_width div 26;
var _fogCellsY = room_height div 26;
fogmapTag = scr_fogGenerateTag(scr_locationGenerateTag(), scr_locationRoomGenerateTag());
fogmap = __dsDebuggerGridCreate(_fogCellsX, _fogCellsY);
ds_grid_clear(fogmap, 0);
fogTiles = __dsDebuggerGridCreate(_fogCellsX, _fogCellsY);
ds_grid_clear(fogTiles, 1);
depth = -11005;
var _string = ds_map_find_value(global.locationsFogDataMap, fogmapTag);

if (!__is_undefined(_string) && _string != "")
{
    var _counter = 0;
    
    for (var i = 0; i < _fogCellsX; i++)
    {
        for (var j = 0; j < _fogCellsY; j++)
        {
            _counter++;
            var _char = string_char_at(_string, _counter);
            
            if (_char == "")
                ds_grid_set(fogTiles, i, j, 1);
            else
                ds_grid_set(fogTiles, i, j, real(_char));
        }
    }
}

fogDelete = function(arg0)
{
    ds_map_delete(global.locationsFogDataMap, arg0);
};

fogSave = function()
{
    var _string = "";
    var _fogTilesWidth = ds_grid_width(fogTiles);
    var _fogTilesHeight = ds_grid_height(fogTiles);
    
    for (var i = 0; i < _fogTilesWidth; i++)
    {
        for (var j = 0; j < _fogTilesHeight; j++)
            _string += string(ds_grid_get(fogTiles, i, j));
    }
    
    ds_map_replace(global.locationsFogDataMap, fogmapTag, _string);
    __show_debug_message("FOG SAVE - " + fogmapTag);
};
