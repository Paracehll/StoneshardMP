if (sprite_index == s_MainCharacterStandup)
{
    scr_classInit("parameters");
    instance_create_depth(x - 26, y, 0, global.player_class);
    scr_camera_set_target(4578, false);
    scr_camera_set_target(5376);
    
    if (global.prologueTransition)
    {
        scr_slotDelete(ds_map_find_value(global.slotsMap, "lastCharacter"));
        global.prologueTransition = false;
    }
    
    scr_smoothSaveAuto();
    image_speed = 0;
    image_index = image_number - 1;
    alarm[1] = 3;
}
