if (!visible)
    exit;

with (o_player)
{
    other.distance = currentVSN;
    other.grid_x = grid_x;
    other.grid_y = grid_y;
}

var angle = 1;
var start = 1;
var _grid_x = grid_x;
var _grid_y = grid_y;
var shift = 0;
__dsDebuggerListClear(drawFogTiles);
ds_list_add(drawFogTiles, clamp(_grid_x, 0, room_width), clamp(_grid_y, 0, room_height));
ds_grid_clear(fogMask, 0);
ds_grid_set(fogMask, fogCenterX, fogCenterY, 1);
var _xxprevious = 0;
var _yyprevious = 0;

with (c_wall_bottom)
    inFog = 0;

var luft = 1;
var _xs = _grid_x * 26;
var _ys = _grid_y * 26;
var _dist = distance * 26;
var _fog_circle = global.fog_raycast.circle_get(distance);
var _fog_circle_count = array_length(_fog_circle);
var _wallGridWidth = ds_grid_width(o_controller.wallgrid);
var _wallGridHeight = ds_grid_height(o_controller.wallgrid);
fogExtraWidth = _wallGridWidth;
fogExtraHeight = _wallGridHeight;
ds_grid_clear(fogmap, 0);

if (instance_exists(o_player))
{
    var _player = 5376;
    var _x = o_player.grid_x;
    var _y = o_player.grid_y;
    var _swap_value;
    
    with (o_controller)
    {
        _swap_value = ds_grid_get_ext(wallgrid, _x, _y, 0);
        ds_grid_set_ext(wallgrid, _x, _y, 0);
    }
    
    floodfill_x = _x;
    floodfill_y = _y;
    event_user(10);
    
    with (o_controller)
        ds_grid_set_ext(wallgrid, _x, _y, _swap_value);
}

with (o_enemy)
    scr_enemy_fog_visible_update(id);

if (!surface_exists(fog))
{
    var _resolution = scr_cameraResolutionGet();
    var _width = _resolution[0];
    var _height = _resolution[1];
    var _scale = _resolution[2];
    fog = surface_create(FogWidth, FogHeight);
}

surface_set_target(fog);
draw_clear_alpha(c_white, 0);
var _fog_tiles_count = ds_list_size(drawFogTiles);

if (isFogAlternative)
{
    for (var i = 0; i < _fog_tiles_count; i += 2)
        draw_point_color(ds_list_find_value(drawFogTiles, i), ds_list_find_value(drawFogTiles, i + 1), c_black);
}
else
{
    for (var i = 0; i < _fog_tiles_count; i += 2)
        draw_sprite(s_fog, 0, ds_list_find_value(drawFogTiles, i) * 26, ds_list_find_value(drawFogTiles, i + 1) * 26);
}

__surface_reset_target();
event_user(0);
