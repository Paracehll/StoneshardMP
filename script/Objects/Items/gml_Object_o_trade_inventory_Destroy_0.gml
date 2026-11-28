event_inherited();
instance_destroy(block_gui);
instance_destroy(inventoryCategories);
instance_destroy(itemsContainerHidden);

if (!audio_is_playing(snd_ui_close_window_st))
    audio_play_sound(snd_ui_close_window_st, 1, 0);

with (o_skill_ico)
    event_user(15);

with (o_modificatorsMenu)
{
    tradeMenuActive = false;
    event_user(1);
}

with (o_inventory)
{
    image_index = 0;
    event_user(2);
}

with (o_stash_inventory_right)
    event_user(2);

scr_escapeButtonListRemove();
scr_camera_set_target(5376);

with (owner)
    is_dialog = false;
