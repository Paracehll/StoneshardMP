event_inherited();

if (is_open)
{
    if (object_is_ancestor(target.object_index, o_enemy))
    {
        if (target.ArmorDurability >= 1)
        {
            with (owner)
            {
                Armor_Piercing += 10;
                Armor_Damage += 50;
            }
        }
    }
}
