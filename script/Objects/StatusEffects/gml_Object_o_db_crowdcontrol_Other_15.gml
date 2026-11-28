event_inherited();

if (instance_exists(owner))
{
    var _cta = 0.5 * owner.AGL;
    var _evs = 0.5 * owner.PRC;
    var _dmg_rec = -0.5 * owner.Vitality;
    
    with (owner)
    {
        var _enemy_count = 0;
        
        if (is_player())
            _enemy_count = scr_enemy_count_player(1);
        else
            _enemy_count = scr_enemy_count_around(1, false, false, false);
        
        if (_enemy_count >= 2)
        {
            scr_temp_incr_atr("Mainhand_Efficiency", 5, 1, id, id);
            scr_temp_incr_atr("Offhand_Efficiency", 5, 1, id, id);
            scr_temp_incr_atr("CTA", _cta, 1, id, id);
            scr_temp_incr_atr("EVS", _evs, 1, id, id);
            scr_temp_incr_atr("Damage_Received", _dmg_rec, 1, id, id);
        }
    }
}
