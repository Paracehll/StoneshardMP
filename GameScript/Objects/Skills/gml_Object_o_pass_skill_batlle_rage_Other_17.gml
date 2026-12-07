var armor_n = 0;

with (o_inv_weapon_slot)
{
    if (object_index != o_inv_right_hand && object_index != o_inv_left_hand && object_index != o_inv_ring_1 && object_index != o_inv_ring_2 && object_index != o_inv_neck)
    {
        if (children == -4)
            armor_n++;
    }
}

with (o_player)
{
    ds_map_replace(other.data, "CRT", scr_atr("Pain") * 7.5);
    ds_map_replace(other.data, "Weapon_Damage", 15 * armor_n);
    ds_map_replace(other.data, "EVS", 4 * armor_n);
}

event_inherited();
