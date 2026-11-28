imageIndex = min(imageNumber, imageIndex + imageSpeed);
image_index = imageIndex;
draw_self();
var _offsetY = (sprite_height / 2) + (textHeight / 2);

if (global.mainMenuRoom == 6)
{
    scr_drawGameVersion(x, y, _offsetY);
}
else
{
    prologueImageIndex += 0.25;
    draw_sprite_ext(s_prologue, prologueImageIndex, x, y + _offsetY, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
