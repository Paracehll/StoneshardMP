event_inherited();

if (instance_exists(target) && ds_exists(data, ds_type_map))
{
    var _is_player = is_player(target);
    
    if (_is_player)
    {
        with (slot)
            is_injured = true;
    }
    
    if (!is_load)
    {
        if (!object_is_ancestor(object_index, o_db_deep_wound))
        {
            with (o_enemy_pass_tis_but_a_scratch)
            {
                if (owner == other.target)
                {
                    wound_key = other.Body_Part;
                    event_user(2);
                }
            }
        }
        
        with (o_restless_hero)
        {
            if (id == other.target)
            {
                var _max_kd = scr_get_value_Dmap("Final_Stand", "max_KD");
                var _current_kd = scr_get_value_Dmap("Final_Stand", "KD");
                var _delta_kd = -_max_kd * 0.25 * other.form;
                scr_set_kd("Final_Stand", "KD", _current_kd + _delta_kd, true);
            }
        }
    }
}
else
{
    instance_destroy();
}
