function scr_backfire_damage_change(arg0, arg1, arg2 = false)
{
    var _can_change = true;
    
    if (_can_change)
    {
        with (arg0)
        {
            if (is_player())
            {
                var _backfire_damage = max(0, arg1 + scr_atr("Backfire_Damage"));
                
                if (arg2)
                    _backfire_damage = clamp(arg1 + scr_atr("Backfire_Damage"), 5, 200);
                
                ds_map_replace(global.characterDataMap, "Backfire_Damage", _backfire_damage);
                Backfire_Damage = _backfire_damage;
            }
            else
            {
                Backfire_Damage = max(0, arg1 + Backfire_Damage);
                
                if (arg2)
                    Backfire_Damage = clamp(Backfire_Damage, 5, 200);
            }
        }
    }
}
