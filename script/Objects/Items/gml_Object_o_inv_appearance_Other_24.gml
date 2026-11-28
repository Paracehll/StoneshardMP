if (scr_caravanPositionGetDistance() == 0)
{
    event_inherited();
    scr_caravanAppearanceAdd(partKey, skinKey);
    
    with (scr_notificationCreate(1135, ds_list_find_value(global.other_hover, 91), name, room_speed * 2))
        scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - sprite_width) / 2, (global.cameraHeight / 2) - 140);
    
    audio_play_sound(snd_add_to_collection, 3, 0);
}
