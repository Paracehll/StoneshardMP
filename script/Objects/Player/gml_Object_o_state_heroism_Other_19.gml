var _effect = scr_states_calc_psy_effect_multiplier(id);
scr_temp_incr_atr("Healing_Received", 10 * stage * _effect, 30);

with (target)
    scr_restore_mp(id, 0.04 * max_mp * _effect, scr_actionsLogGetName(other.id));
