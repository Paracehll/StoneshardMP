event_inherited();

with (target)
    scr_restore_hp(id, 0.05 * max_hp, scr_actionsLogGetName(other.id));
