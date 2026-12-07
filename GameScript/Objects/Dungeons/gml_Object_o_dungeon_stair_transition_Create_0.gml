event_inherited();

with (o_trap)
{
    if (point_distance(x, y, other.x, other.y) < 260)
        instance_destroy();
}

scr_set_hl(sprite_index);
alarm[6] = 5;
depth = -y - 1;
image_speed = 0;
cursor = 2145;
exit_text = ds_list_find_value(global.context_menu, 51);
transition_sound_array = [285, 2322];

stairsDown = function()
{
    var list = scr_globaltile_dungeon_get("dungeon_levels");
    target_room = undefined;
    
    if (ds_exists(list, ds_type_list))
        target_room = ds_list_find_value(list, global.floor_counter);
    
    if (__is_undefined(target_room))
        target_room = 188;
};

stairsUp = function()
{
    var list = scr_globaltile_dungeon_get("dungeon_levels");
    
    if (!list)
        exit;
    
    var _roomListSize = ds_list_size(list);
    var _room = ds_list_find_value(list, _roomListSize - 2);
    
    if (_roomListSize < 2)
        _room = undefined;
    
    if (list)
    {
        if (!__is_undefined(_room))
            target_room = _room;
        else
            target_room = 188;
        
        if (!(global.floor_counter > 1))
            target_room = scr_globaltile_get_room();
        
        if (global.floor_counter == 1 && global.position_tag == "dungeonExit")
            global.enemyChasePattern = "vertical";
    }
};

stairsTransition = function(arg0)
{
    var _tag = "";
    _tag = (arg0 < 0) ? "dungeonExit" : "dungeonEnter";
    global.floor_counter += arg0;
    target = target_room;
    global.position_tag = _tag;
    position_tag = _tag;
};

scr_barrier_fill_cells_simple(0, 0);

if (!instance_exists(o_dungeon_controller))
{
    isDestroy = true;
    exit;
}
