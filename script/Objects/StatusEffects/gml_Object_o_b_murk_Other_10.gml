stage++;
event_inherited();
var _name = scr_actionsLogGetName(id);

with (target)
{
    scr_restore_hp(id, 0.03 * max_hp, _name);
    scr_restore_mp(id, 0.03 * max_hp, _name);
}
