event_inherited();

with (owner)
{
    scr_restore_hp(id, 0.06 * max_hp, scr_actionsLogGetName(other.id));
    scr_temp_incr_atr("Cooldown_Reduction", -6, -4, id, id);
}
