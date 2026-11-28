event_inherited();

with (owner)
    scr_restore_hp(id, 0.33 * max_hp, scr_actionsLogGetNameSkill(other.id));
