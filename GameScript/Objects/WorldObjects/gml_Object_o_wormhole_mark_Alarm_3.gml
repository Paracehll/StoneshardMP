if (teleport_delayed_via_cutscene)
    exit;

var _x = x;
var _y = y;
target_x = _x;
target_y = _y;
tile_instance = scr_tile_get_instance(_x, _y);

if (tile_instance == -4)
    tile_instance = scr_tile_mark_get_instance(_x div 26, _y div 26);

var _is_damage = false;

if (tile_instance && (scr_pat_prototype(_x, _y) || (instance_exists(o_controller) && astar_get_weight(o_controller.newgrid, _x div 26, _y div 26) == 999)))
{
    if (tile_instance != target)
    {
        var _array = scr_free_tile_array(_x, _y, 1, true, true, false, false, false);
        
        if (array_length(_array) > 0)
        {
            target_x += _array[0];
            target_y += _array[1];
            cell_is_busy = true;
        }
    }
    else
    {
        coord_is_change = false;
    }
}

var _owner = owner;

with (target)
{
    if (is_player())
        scr_stop_player();
    
    with (scr_instance_exists_in_list(5204))
        effect_id = scr_onUnitEffectDestroy(effect_id);
    
    scr_unitRenderHiddenUpdate(id, true);
    scr_arcane_particles_spawn(13);
    scr_animationCreate(x, y, 941, -y - 20, true, true);
    scr_shockwaveCreate(x - 1, y - 11, 70, 30);
    scr_audio_play_at(700);
    scr_change_coordinat(_x, _y, id, true, true, true);
    scr_teleportation_calls(id, _owner);
    
    if (is_o_NPC_ancestor && image_yscale == 0)
    {
        state = "idle";
        scr_update_FSM_NPC();
    }
    else if (state == "transition")
    {
        state = "idle";
        scr_enemy_stop_animation();
        is_life = true;
        is_use_skill = true;
    }
    
    image_yscale = 1;
}

if (sprite_index != s_wormhole_rune_activate)
{
    sprite_index = s_wormhole_rune_activate;
    scr_set_lt();
}
