with (o_npc_priest_RC)
{
    scr_camera_set_target(id);
    
    if (sprite_index == s_RC_Priest_tablet_ritual_loop)
    {
        scr_npc_persistent_animation_enable(false);
        scr_npc_change_animation(2886);
    }
    
    scr_npc_delete_global_info("ritual_active");
}

alarm[2] = 133;
