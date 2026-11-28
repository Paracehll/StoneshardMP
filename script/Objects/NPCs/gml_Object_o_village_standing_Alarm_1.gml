event_inherited();

if (global.floor_counter == 0 && state == "move_to_exit")
{
    if (instance_exists(o_NPC_target))
    {
        var _target = instance_find(o_NPC_target, 0);
        target_array = [_target, _target, _target, _target];
        is_single_animation = false;
        var _spr = __asset_get_index(sprite_get_name(sprite_index) + "_unjailed_idle");
        
        if (_spr != -1)
        {
            with (_target)
                npc_sprite = _spr;
        }
        
        scr_setside(5376);
    }
}
