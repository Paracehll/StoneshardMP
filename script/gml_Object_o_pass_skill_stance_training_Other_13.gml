event_inherited();
var _hp = 0.5 * owner.Vitality;
var _mp = 5 + owner.WIL;
var _name = scr_actionsLogGetName(id);

with (owner)
{
    scr_restore_hp(id, (_hp * max_hp) / 100, _name);
    scr_restore_mp(id, (_mp * max_mp) / 100, _name);
}
