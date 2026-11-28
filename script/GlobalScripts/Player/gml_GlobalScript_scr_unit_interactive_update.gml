function scr_unit_interactive_update()
{
    if (isVisible && (fade_mouse_meeting || fade_unit_meeting))
    {
        if (fade_effect_id == -4)
        {
            fade_effect_id = scr_onUnitEffectCreate(id, 9371, -410);
            mask_index = sprite_index_mask_fade;
        }
    }
    else if (fade_effect_id != -4)
    {
        fade_effect_id = scr_onUnitEffectDestroy(fade_effect_id);
        mask_index = sprite_index_mask;
    }
}
