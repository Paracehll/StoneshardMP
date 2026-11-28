if (is_data_exist)
{
    event_inherited();
    
    if (instance_exists(owner))
    {
        var _evs = 0.4 * owner.PRC;
        var _dmg_received = -(0.2 * owner.Vitality);
        
        with (target)
        {
            __dsDebuggerMapClear(other.data);
            ds_map_add(other.data, "EVS", _evs * other.stage);
            ds_map_add(other.data, "Damage_Received", _dmg_received * other.stage);
        }
    }
}
