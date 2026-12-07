event_inherited();
var _owner = owner;
var _hp_previous_debuff = 0;
var _target = owner;

with (o_temp_incr_atr)
{
    if (target == _target && atr == "max_hp")
        _hp_previous_debuff = param;
}

with (scr_enemy_create(owner.x, owner.y, 3011, false))
{
    bHP = 0;
    scr_temp_incr_atr("max_hp", 0.5 * _owner.max_hp, -1, id, id, false, true);
    scr_temp_incr_atr("hp_previous_debuff", _hp_previous_debuff, -1, id, id, false, true);
    image_xscale = _owner.image_xscale;
    visible = _owner.visible;
}
