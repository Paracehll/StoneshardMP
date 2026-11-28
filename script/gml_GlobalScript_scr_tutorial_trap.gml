function scr_tutorial_trap()
{
    scr_hintCreate(50, global.cameraHeight / 2, "traps", 1, scr_hint_traps, 1);
    scr_camera_set_target(5376);
    
    if (instance_exists(c_GUI))
    {
        if (!instance_exists(o_skill_trap_search))
        {
            scr_tier_free(5831);
            scr_tier_open("Basic Skills");
            var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
            var num = ds_list_find_index(list, -4);
            scr_create_skill_on_start(6319, num);
            
            with (scr_notificationCreate(232, ds_list_find_value(global.other_hover, 23), o_skill_trap_search.name, room_speed))
                scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - sprite_width) / 2, (global.cameraHeight / 2) - 140);
        }
    }
    
    return true;
}
