if (instance_exists(owner))
{
    var _block_power = (6 + (0.25 * owner.Block_PowerMax)) * scr_surprice_on_rush();
    
    with (owner)
        Block_Power -= _block_power;
}

if (is_player(owner))
    scr_allturn();
