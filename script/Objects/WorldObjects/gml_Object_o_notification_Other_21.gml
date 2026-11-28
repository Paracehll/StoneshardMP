event_inherited();
scr_hoversDrawBoard(contentX + frameTextOffsetX, contentY + frameTextOffsetY, frameTextWidth, frameTextHeight, surfaceScale);
draw_sprite_ext(s_notification_frame_icon, 0, contentX, contentY, surfaceScale, surfaceScale, 0, c_white, 1);
draw_sprite_ext(icon, 0, contentX + iconOffsetX, contentY + iconOffsetY, surfaceScale, surfaceScale, 0, c_white, 1);
scr_drawText(contentX + titleOffsetX, contentY + titleOffsetY, title, make_colour_rgb(157, 154, 154), 1, 1, global.f_digits, textScale);
scr_drawText(contentX + subtitleOffsetX, contentY + subtitleOffsetY, subtitle, 16777215, 1, 1, global.f_digits, textScale);
