event_inherited();
animation_turn = false;

if (sprite_index == work_spr)
{
    with (o_npc_willow_bodyguard01)
        animation_turn = true;
    
    do_animation_willow_knife();
}
