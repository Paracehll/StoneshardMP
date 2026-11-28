if (instance_exists(owner))
{
    with (owner)
        scr_atr_calc();
    
    var _prr = math_round(0.4 * (owner.Mainhand_Efficiency + owner.Offhand_Efficiency));
    var _bp = math_round(owner.STR) * (owner.Block_PowerMax / 100);
    
    with (owner)
    {
        var _enemy_count;
        
        if (is_player())
            _enemy_count = scr_enemy_count_player(2);
        else
            _enemy_count = scr_enemy_count_around(2);
        
        ds_map_replace(other.data, "Block_Power", _bp * _enemy_count);
        ds_map_replace(other.data, "PRR", _prr);
        scr_block_restore(1);
    }
}
