if (instance_exists(o_inv_right_hand) && instance_exists(o_inv_left_hand))
{
    if (!o_inv_right_hand.children || !o_inv_left_hand.children)
    {
        instance_destroy();
        exit;
    }
    else if (instance_exists(o_inv_right_hand.children) && instance_exists(o_inv_left_hand.children))
    {
        if (o_inv_right_hand.children.type != "shield" || o_inv_left_hand.children.type != "shield")
        {
            instance_destroy();
            exit;
        }
    }
}
else
{
    instance_destroy();
    exit;
}

if (instance_exists(o_inv_right_hand.children))
{
    if (o_inv_right_hand.children.type == "shield")
    {
        var _shield = o_inv_right_hand.children;
        var _blockPower, _blockChance, _blockRecovery;
        
        with (_shield)
        {
            _blockPower = scr_inv_atr("Block_Power");
            _blockChance = scr_inv_atr("PRR");
            _blockRecovery = scr_inv_atr("Block_Recovery");
        }
        
        if (!__is_undefined(_blockPower))
            ds_map_replace(data, "Block_Power", -_blockPower * 0.9);
        
        if (!__is_undefined(_blockChance))
            ds_map_replace(data, "PRR", -_blockChance * 0.9);
        
        if (!__is_undefined(_blockRecovery))
            ds_map_replace(data, "Block_Recovery", -100);
    }
}
