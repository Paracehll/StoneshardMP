if (instance_exists(highsign) && !position_meeting(mouse_x, mouse_y, id))
    scr_draw_highlight(sprlight, image_index, global.attack_mode_on, true, 0.3);

scr_draw_highlight(selfSprite, 0);
