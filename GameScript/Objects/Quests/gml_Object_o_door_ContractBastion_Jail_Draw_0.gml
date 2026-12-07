scr_draw_self_stuff();
scr_draw_self_effect_hit();

if (image_index == 0 && !bugsSpawned)
    draw_sprite_ext(s_door_ContractBastion_bar, 0, stX, stY, stScaleX, stScaleY, image_angle, image_blend, image_alpha);

if (mask_index != s_empty)
{
    if (is_allow_actions() && alarm[1] <= 0)
        scr_highlight_ext(sprlight, global.attack_mode_on);
}
