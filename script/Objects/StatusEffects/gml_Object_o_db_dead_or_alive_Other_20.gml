event_inherited();

with (attacker)
{
    if (object_is_ancestor(object_index, o_Bandit) && scr_tile_distance(id, other.owner) <= VSN)
    {
        Hit_Chance += 10;
        Armor_Piercing += 15;
        Bodypart_Damage += 20;
    }
}
