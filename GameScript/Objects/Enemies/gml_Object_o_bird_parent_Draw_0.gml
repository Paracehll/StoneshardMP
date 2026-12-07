if (shadowScale > 0)
    draw_sprite_ext(spriteShadow, 0, x, y + ((1 - shadowScale) * shadowHeight), image_xscale * shadowScale, shadowScale, 0, c_black, 0.4 * shadowScale);

if (is_flying)
{
    draw_self();
    shadowScale = scr_approach(shadowScale, 0, 0.01);
}
else
{
    event_inherited();
}
