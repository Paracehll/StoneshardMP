function scr_tutorial_cutscene_2()
{
    print("scr_tutorial_cutscene_2 called");
    
    with (o_tverren_sleep)
        state++;
    
    scr_camera_set_target(5376);
    
    with (o_screenshake)
        alarm[1] = 20;
    
    scr_cutscene_start();
    var _hint = scr_hintCreate(50, global.cameraHeight - 55, "shackles", 1, -4, false, 0, 2, false);
    scr_hintArrowCreate(_hint, 4723, 0, -15);
    return true;
}
