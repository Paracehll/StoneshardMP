event_inherited();

if (sprite_index == s_RC_Priest_shoot)
{
    scr_npc_change_animation(6961, 0);
    is_life = true;
}
else if (sprite_index == s_RC_Priest_tablet_ritual_start)
{
    scr_npc_change_persistent_animation(12965);
    scr_npc_set_global_info("ritual_active", true);
    ai_is_on = false;
    Knockback_Immunity = true;
}
else if (sprite_index == s_RC_Priest_tablet_ritual_end)
{
    scr_npc_change_persistent_animation(14792);
    scr_npc_delete_global_info("ritual_active");
    ai_is_on = true;
}
