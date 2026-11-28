is_neutral = true;
event_inherited();

if (instance_exists(target))
{
    if (image_speed > 0)
        scr_npc_change_sprite_idle();
    
    scr_turn_npc(target.x, target.y);
}
else
{
    scr_npc_change_animation(__asset_get_index(sprite_get_name(idle_spr) + "_idle"), 1);
}
