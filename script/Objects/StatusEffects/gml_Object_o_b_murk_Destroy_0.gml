event_inherited();

with (target)
{
    ds_list_delete(lock_attack, 0);
    is_mage = false;
}

__show_debug_message("destroy");
ghost_effect = scr_onUnitEffectDestroy(ghost_effect);
ghost_mask_effect = scr_onUnitEffectDestroy(ghost_mask_effect);
embrace_murk_effect = scr_onUnitEffectDestroy(embrace_murk_effect);

with (target)
{
    shadow_spr = 9849;
    spr = default_sprite;
}
