event_inherited();

with (owner)
{
    if (HP > 0 && !first_turn)
        scr_restore_hp(id, max_hp * 0.03, scr_actionsLogGetNameSkill(other.id));
}
