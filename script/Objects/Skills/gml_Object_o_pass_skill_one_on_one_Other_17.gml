var count_enemy = 0;

with (o_enemy)
{
    if (is_visible())
        count_enemy++;
    
    if (count_enemy > 1)
        break;
}

if (count_enemy == 1)
{
    ds_map_replace(data, "Weapon_Damage", 10);
    ds_map_replace(data, "CRT", 2);
}
else
{
    ds_map_replace(data, "Weapon_Damage", 0);
    ds_map_replace(data, "CRT", 0);
}

event_inherited();
