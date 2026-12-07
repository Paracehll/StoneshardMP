event_inherited();
is_execute = false;
fogBehaviourEnabled = false;
depth = -y + 18;
isQuestStuff = false;
placelist = [0, 0];
placelist_offset = [0, 0];
is_placelist_last_force = false;
drawdir = 0;
grid_x = x div 26;
grid_y = y div 26;
is_life = false;
haveTileCollision = true;
in_grid = true;
is_sleeping = false;
image_speed = 0;
hasCollision = false;
parameters = undefined;

customDestroy = function()
{
    scr_mp_clear_tiles(id);
};
