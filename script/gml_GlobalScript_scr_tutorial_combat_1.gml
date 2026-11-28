function scr_tutorial_combat_1()
{
    scr_hintCreate(50, global.cameraHeight / 2, "combat", 1, scr_hint_battle2, 1);
    scr_camera_set_target(5376);
    
    with (o_cutscene_controller)
        event_user(1);
    
    return true;
}
