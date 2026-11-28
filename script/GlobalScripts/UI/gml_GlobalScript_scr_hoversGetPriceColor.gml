function scr_hoversGetPriceColor(arg0, arg1, arg2 = false)
{
    return (instance_exists(o_player) && o_player.all_money < arg1 && (arg2 || arg0.object_index == o_trade_inventory)) ? make_colour_rgb(158, 27, 49) : 16777215;
}
