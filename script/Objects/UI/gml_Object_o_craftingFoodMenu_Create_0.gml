event_inherited();

with (mask)
    title = ds_list_find_value(global.inv_text, 68);

with (craftButton)
    text = scr_stringTransform(ds_list_find_value(global.context_menu, 73), true);

rightContainerBG = 5141;
is_static_pot = false;
have_pot = false;
water_change = false;
foodSpriteIndex = -1;
cookEffectID = -4;

if (!scr_dialogue_complete("cooking2"))
{
    scr_dialogue_complete("cooking2", true);
    scr_hintCreate(sprite_width + 10, global.cameraHeight / 2, "cooking", 3, -4, 1);
}
