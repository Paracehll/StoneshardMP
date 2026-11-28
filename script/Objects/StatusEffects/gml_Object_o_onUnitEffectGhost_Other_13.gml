event_inherited();
image_alpha = scr_approach(image_alpha, 1, ghostEffectAlphaStep);

with (owner)
    shadow_spr_alpha_multiplier = other.image_alpha;

if (image_alpha == 1)
    instance_destroy();
