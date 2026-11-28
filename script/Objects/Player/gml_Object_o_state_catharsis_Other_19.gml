save_counter++;
var _tier = 1;

with (attacker_target)
    _tier = Tier;

var _lvl = 1;

with (o_player)
    _lvl = LVL;

var _factor = _tier / (_lvl / 6);
var _name = scr_actionsLogGetName(id);

with (o_player)
{
    scr_restore_hp(id, max_hp * ((5 * _factor) / 100), _name);
    scr_restore_mp(id, max_mp * ((8 * _factor) / 100), _name);
}

scr_psy_change("MoraleSituational", 8 * _factor, "state_catharsis");
scr_psy_change("SanitySituational", 5 * _factor, "state_catharsis");
