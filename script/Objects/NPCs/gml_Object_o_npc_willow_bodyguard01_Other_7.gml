event_inherited();

if (sprite_index == work_spr)
{
    animation_turn = false;
    
    with (o_npc_willow_bodyguard02)
        animation_turn = true;
    
    do_animation_willow_knife();
}
