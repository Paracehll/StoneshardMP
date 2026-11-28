event_inherited();
var _enemy_range = value;
var _damage = damage;
var _name = scr_actionsLogGetName(id);

with (o_player)
{
    var _restore_value = (scr_atr("Pain") + (100 - (100 * (HP / max_hp)))) * max(0.1, 1 - (_enemy_range * 0.1)) * (_damage / 100);
    scr_restore_hp(id, _restore_value, _name);
    scr_restore_mp(id, _restore_value, _name);
}
