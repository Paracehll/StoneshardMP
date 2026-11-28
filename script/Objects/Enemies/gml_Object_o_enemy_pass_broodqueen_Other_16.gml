event_inherited();

with (owner)
{
    var _spider_count = 0;
    
    with (o_spiderling)
    {
        if (scr_tile_distance(id, other.id) <= 12)
            _spider_count++;
    }
    
    if (_spider_count)
    {
        scr_temp_incr_atr("CRT", _spider_count * 4, 1, id, id);
        scr_temp_incr_atr("Lifesteal", _spider_count * 4, 1, id, id);
        var _max_kd = scr_get_value_Dmap("Lay_the_Eggs", "max_KD_default");
        var _kd = math_round(_max_kd + ((_max_kd * _spider_count * 33) / 100));
        scr_skill_set_value("Lay_the_Eggs", "max_KD", _kd);
    }
}
