if (instance_exists(o_inv_right_hand) && instance_exists(o_inv_left_hand))
{
    if (!o_inv_right_hand.children || !o_inv_left_hand.children)
    {
        instance_destroy();
        exit;
    }
    else if (instance_exists(o_inv_right_hand.children) && instance_exists(o_inv_left_hand.children))
    {
        if (o_inv_right_hand.children.type == "arrows" || o_inv_left_hand.children.type == "arrows" || o_inv_right_hand.children.type == "shield" || o_inv_left_hand.children.type == "shield" || o_inv_right_hand.children.hands != 1 || __is_undefined(ds_map_find_value(o_inv_left_hand.children.data, "DMG")) || __is_undefined(ds_map_find_value(o_inv_right_hand.children.data, "DMG")))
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
