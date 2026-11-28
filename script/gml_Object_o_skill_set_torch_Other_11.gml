if (interact_id == -4)
    interact_id = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 1711);

if (interact_id != -4 && interact_id.image_alpha == 1)
{
    var _durability = 0;
    var _is_fire = false;
    
    with (interact_id)
    {
        _durability = scr_inv_atr("Duration");
        _is_fire = ds_map_find_value(data, "is_fire") == true;
    }
    
    with (parent)
    {
        is_execute = _durability;
        scr_torch_stuff_next_state_prepare(id, _is_fire ? 12289 : 15051, "hangTorch", false);
        event_user(11);
        
        if (sprite_index != s_torch_lit && scr_instance_exists_in_list(3234, o_player.buffs))
        {
            scr_torch_stuff_next_state_prepare(id, 12289, "N/A", false);
            event_user(11);
        }
        
        is_lock = sprite_index == s_torch_lit;
    }
    
    instance_destroy(interact_id);
    interact_id = -4;
    event_user(0);
}
