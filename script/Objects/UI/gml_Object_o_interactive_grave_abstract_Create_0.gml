event_inherited();
name = ds_list_find_value(global.inv_text, 48);
stats_change = true;
HP = 100;
max_hp = HP;
loot_script = -4;
loot_script_key = "";
digged_object = 8550;
digged_sprite = 10100;

customDestroy = function()
{
    scr_mp_clear_tiles();
    scr_collision_add(o_controller.newgrid, x div 26, y div 26);
};

scr_cursorInteractionSpriteCrime(5269, 4964);
