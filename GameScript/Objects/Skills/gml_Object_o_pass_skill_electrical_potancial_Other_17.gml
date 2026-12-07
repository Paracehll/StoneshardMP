if (is_open)
{
    var bonus = (o_player.MP / o_player.max_mp) * 100 * 0.3;
    ds_map_replace(data, "Magic_Power", bonus);
    ds_map_replace(data, "MP", 2);
}

event_inherited();
