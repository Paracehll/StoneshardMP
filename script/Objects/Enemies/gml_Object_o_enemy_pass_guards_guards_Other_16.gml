event_inherited();

with (owner)
{
    if (state == "attack")
    {
        var _count = 0;
        var _hp = scr_percent_hp(0.01);
        var _id = id;
        
        with (o_Rockeater_parent)
        {
            if (id != _id)
            {
                morale_k = 0;
                _count++;
                scr_temp_incr_atr("Weapon_Damage", _hp, 1, id, id);
                scr_temp_incr_atr("CRT", 0.3 * _hp, 1, id, id);
                
                if (state != "attack")
                    scr_stateAttackAbs(true);
            }
        }
        
        scr_temp_incr_atr("Damage_Received", _count, 1, id, id);
        scr_temp_incr_atr("Healing_Received", 3 * _count, 1, id, id);
    }
}
