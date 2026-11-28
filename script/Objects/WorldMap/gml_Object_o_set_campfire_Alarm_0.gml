with (instance_create_depth(scr_round_cell(mouse_x) + 13, scr_round_cell(mouse_y) + 13, 0, o_campfire_crafted))
{
    image_speed = 0;
    scr_audio_play_at(458);
}

scr_actionsLog("setCampfire", [scr_actionsLogGetName(5376)]);
instance_destroy();
