event_inherited();
exit;
scr_drawText(x + (sprite_width / 2), y + (sprite_height / 2), number, 16777215, 1, 1);

if (keyboard_check(vk_space))
    scr_globalmapCacheDraw(keyPaperMask, x, y, drawScale, drawScale, 16777215, 0.5);
