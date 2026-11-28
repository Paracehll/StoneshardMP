event_inherited();

if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

var _count = 0;

if (!is_load)
{
    with (target)
    {
        scr_guiAnimation_ext(x, y, 2669);
        scr_audio_play_at(161);
        var _size = ds_list_size(buffs);
        var _duration = other.duration;
        
        with (o_state_negative)
            scr_psy_delay_imm(stateMacro, _duration + 1, _duration);
        
        var i = _size - 1;
        
        while (i >= 0)
        {
            with (ds_list_find_value(buffs, i))
            {
                if (instance_is(id, 5903) || instance_is(id, 5907) || instance_is(id, 6089) || instance_is(id, 5964))
                {
                    _count++;
                    instance_destroy();
                }
            }
            
            i--;
        }
    }
}

var _restore_value = math_round(owner.WIL + 5);
var _fortitude = math_round(0.5 * owner.Vitality);

with (target)
{
    if (!other.is_load)
    {
        scr_effect_create(6057, 60, id, id);
        _restore_value *= (max_hp * 0.01);
        scr_restore_hp(id, _restore_value, scr_actionsLogGetName(other.id));
    }
    
    ds_map_replace(other.data, "Damage_Received", -5 * min(5, _count));
    ds_map_replace(other.data, "Fortitude", _fortitude);
}
