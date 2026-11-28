var _target = other.id;
var _hp = 0;

with (o_temp_incr_atr)
{
    if (target == _target && atr == "hp_previous_debuff")
        _hp = param;
}

event_inherited();

if (is_full_destroy && create_unit)
{
    with (scr_enemy_summon(x, y, 1084, 6407, id, 0, false))
    {
        max_hp = _hp - (0.33 * other.max_hp * 2);
        
        post_create = function(arg0, arg1)
        {
            scr_temp_incr_atr("max_hp", arg1, -4, arg0, arg0, true, true);
            scr_temp_incr_atr("Healing_Received", 33, -4, arg0, arg0, true, true);
        };
    }
}

scr_corpseDestroy();
