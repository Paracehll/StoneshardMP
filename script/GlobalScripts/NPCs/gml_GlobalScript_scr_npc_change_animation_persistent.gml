function scr_npc_change_persistent_animation(arg0)
{
    var _name = sprite_get_name(arg0);
    scr_npc_set_global_info("persistent_animation_active", true);
    scr_npc_set_global_info("persistent_animation_sprite", _name);
    scr_npc_change_animation(arg0);
}

function scr_npc_persistent_animation_enable(arg0)
{
    if (scr_npc_get_global_info("persistent_animation_active", -4, arg0) != arg0)
        scr_npc_set_global_info("persistent_animation_active", arg0);
}

function scr_npc_persistent_animation_reset()
{
    scr_npc_delete_global_info("persistent_animation_active");
    scr_npc_delete_global_info("persistent_animation_sprite");
}

function scr_npc_persistent_animation_is_active()
{
    return scr_npc_get_global_info("persistent_animation_active", -4, false);
}

function scr_npc_animation_animation_try_activate()
{
    if (!scr_npc_persistent_animation_is_active())
        exit;
    
    var _sprite_name = scr_npc_get_global_info("persistent_animation_sprite");
    
    if (is_string(_sprite_name))
    {
        var _sprite_index = __asset_get_index(_sprite_name);
        
        if (sprite_exists(_sprite_index))
            scr_npc_change_animation(_sprite_index);
    }
}
