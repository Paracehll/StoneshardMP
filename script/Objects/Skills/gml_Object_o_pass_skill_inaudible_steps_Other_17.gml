if (is_open)
{
    ds_map_replace(data, "Noise_Produced", -15);
    ds_map_replace(data, "STL", 2);
    
    with (o_player)
        Avoiding_Trap = 15;
}
else
{
    ds_map_replace(data, "Noise_Produced", 0);
    ds_map_replace(data, "STL", 0);
    
    with (o_player)
        Avoiding_Trap = 7.5;
}

event_inherited();
