event_inherited();

if (switching)
{
    var _spr = idle_spr;
    
    if (has_torch)
        _spr = sprite_get_index(sprite_get_name(default_sprite) + "_torch", idle_spr);
    
    scr_npc_change_sprite_idle(_spr);
}
