event_inherited();
name = ds_map_find_value_ext(global.skill_name_text, "Wormhole", "");
duration = 3;
visible = true;
image_speed = 1;
force = false;
target = -4;
restore_target = true;
restore_owner = true;
coord_is_change = true;
scr_set_lt();
tile_instance = -4;
scr_arcane_particles_spawn(13);
target_x = x;
target_y = y;
cell_is_busy = false;
tile_grid_weight = 2;
teleport_delayed_via_cutscene = false;

__check_for_cutscene_blocker = function()
{
    if (instance_exists(o_dialogue))
        return true;
    
    with (o_cutscene_controller)
    {
        if (cutscene_on)
            return true;
    }
    
    return false;
};

can_work = true;
is_delete = false;
