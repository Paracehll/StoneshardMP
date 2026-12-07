event_inherited();

with (o_debuff)
{
    if (target == other.target)
    {
        if (alarm[2] == -1 && is_data_exist)
            instance_destroy();
    }
}

ghost_effect = scr_onUnitEffectCreate(target, 7343, -400);
ghost_mask_effect = scr_onUnitEffectCreate(target, 728, -401);
embrace_murk_effect = scr_onUnitEffectCreate(target, 5392, -402, 0, 0, true);

with (target)
    spr = sprite_get_index(sprite_get_name(sprite_index) + "_murk");

alarm[5] = 25;
