event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    unit_can_swap = !Move_Immunity;
    Knockback_Immunity = Move_Immunity;
    no_tp = false;
}

with (owner)
    ds_list_delete(lock_turn, 0);

scr_onUnitEffectDestroy(field_effect_id);
