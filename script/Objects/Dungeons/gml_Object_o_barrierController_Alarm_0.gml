var _instancesList = global.instancesList;
var _instancesListSize = 0;
event_user(0);

with (c_barrierTree)
    mouseMeeting = false;

if (global.hover_hide_trees && !position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
{
    _instancesListSize = collision_circle_list(mouse_x, mouse_y, 52, c_barrierTree, false, false, _instancesList, false);
    
    for (var _i = 0; _i < _instancesListSize; _i++)
    {
        with (ds_list_find_value(_instancesList, _i))
            mouseMeeting = true;
    }
    
    __dsDebuggerListClear(_instancesList);
}

with (o_barrierFadeCollision)
{
    _instancesListSize = collision_ellipse_list(x, y, x + sprite_width, y + sprite_height, 6994, false, false, _instancesList, false);
    
    for (var _i = 0; _i < _instancesListSize; _i++)
    {
        with (ds_list_find_value(_instancesList, _i))
            mouseMeeting = true;
    }
    
    __dsDebuggerListClear(_instancesList);
}

var _playerGridX = -1;
var _playerGridY = -1;
var _mouseGridX = mouse_x div 26;
var _mouseGridY = mouse_y div 26;
var _skillIsActivate = global.skill_activate;

with (o_unit)
{
    if (visible)
        fade_mouse_meeting = false;
}

_instancesListSize = collision_circle_list(mouse_x, mouse_y, 78, o_unit, false, false, _instancesList, false);

with (o_player)
{
    _playerGridX = grid_x;
    _playerGridY = grid_y;
}

for (var _i = 0; _i < _instancesListSize; _i++)
{
    with (ds_list_find_value(_instancesList, _i))
    {
        if (sprite_index_mask_fade != -1)
        {
            if (grid_y > _mouseGridY && (_skillIsActivate || _playerGridY <= grid_y))
                fade_mouse_meeting = true;
        }
    }
}

__dsDebuggerListClear(_instancesList);
event_user(1);
alarm[0] = mouseDelay;
