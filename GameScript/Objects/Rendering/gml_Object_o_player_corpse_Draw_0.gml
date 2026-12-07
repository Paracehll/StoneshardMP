if (sprite_exists(sprite_index))
    event_inherited();

if (sprite_exists(helm))
    draw_sprite_ext(helm, 0, x, y, image_xscale, image_yscale, 0, c_white, 1);

if (sprite_exists(armor))
    draw_sprite_ext(armor, 0, x, y, image_xscale, image_yscale, 0, c_white, 1);

if (sprite_exists(arms))
    draw_sprite_ext(arms, 0, x, y, image_xscale, image_yscale, 0, c_white, 1);

if (sprite_exists(boots))
    draw_sprite_ext(boots, 0, x, y, image_xscale, image_yscale, 0, c_white, 1);
