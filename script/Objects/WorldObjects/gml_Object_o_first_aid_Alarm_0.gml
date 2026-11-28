var _is_fresh = -4;
var _restore = math_round(owner.Vitality);

with (o_player)
{
    scr_guiAnimation(10975);
    scr_audio_play_at(292);
    _is_fresh = scr_instance_exists_in_list(6057);
    scr_restore_hp(id, _restore * (max_hp / 100), scr_actionsLogGetNameSkill(other.id));
}

var _stage = 0;
var _add_condition = 1;

if (_is_fresh)
    _add_condition = math_round((0.5 * owner.Vitality) + (0.5 * owner.PRC));

with (o_player)
{
    if (_is_fresh)
    {
        var key = ds_map_find_first(Body_Parts_map);
        
        repeat (ds_map_size(Body_Parts_map))
        {
            var _conditions_restore = ds_map_find_value(Body_Parts_map, key) + _add_condition;
            ds_map_replace(Body_Parts_map, key, min(_conditions_restore, 100));
            key = ds_map_find_next(Body_Parts_map, key);
        }
        
        _add_condition = 1;
    }
}

with (o_wound)
{
    if (is_player(target))
    {
        _stage += form;
        var _conditions_restore = stability_value + _add_condition;
        ds_map_replace(o_player.Body_Parts_map, Body_Part, min(100, _conditions_restore));
        event_user(0);
    }
}

var _dur = math_round(6 * owner.WIL);
scr_temp_incr_atr("Healing_Received", math_round(30 + (3 * owner.PRC)), _dur);
scr_temp_incr_atr("Health_Restoration", math_round(5 + (0.5 * owner.AGL)), _dur);

if (!_is_fresh)
    scr_atr_incr("Pain", 4 * _stage);

instance_destroy();
