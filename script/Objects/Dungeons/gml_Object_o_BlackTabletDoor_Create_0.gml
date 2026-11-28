event_inherited();
fogBehaviourEnabled = true;
culling = 2;
is_broke = false;
is_lock = false;
is_enemy = false;
depth = -y;
scr_set_hl();
sound_open = 2319;
image_speed = 0;
grid_x = round(x div 26);
grid_y = round(y div 26);
is_vision_blocking = true;
in_grid = true;
can_broke = false;
event_user(10);
name = ds_list_find_value(global.inv_text, 92);
highsign = -4;
scr_cursorInteractionSpriteGeneric(2124);

blackTabletDoorClear = function()
{
    grid_x = x div 26;
    grid_y = y div 26;
    scr_door_grid_remove(grid_x - 2, grid_y - 2);
    scr_door_grid_remove(grid_x - 1, grid_y - 2);
    scr_door_grid_remove(grid_x, grid_y - 2);
    scr_door_grid_remove(grid_x + 1, grid_y - 2);
    wallgrid_remove(grid_x - 2, grid_y - 1, 2);
    wallgrid_remove(grid_x - 1, grid_y - 1, 2);
    wallgrid_remove(grid_x, grid_y - 1, 2);
    wallgrid_remove(grid_x + 1, grid_y - 1, 2);
};

_customDestroy = customDestroy;

customDestroy = function()
{
    blackTabletDoorClear();
    _customDestroy();
};
