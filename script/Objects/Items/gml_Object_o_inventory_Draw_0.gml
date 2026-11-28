draw_self();
scr_drawMenuTitle(x + adaptiveTitleOffsetX + (sprite_width / 2), y + adaptiveTitleOffsetY, title);
scr_drawText(x + adaptiveOffsetX + 223, y + adaptiveOffsetY + 137, instance_exists(o_player) ? o_player.gold : -1);
