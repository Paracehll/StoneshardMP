event_inherited();

if (is_open)
{
    if (target.typeID == "beast")
    {
        with (o_player)
        {
            Hit_Chance += 15;
            Weapon_Damage += 15;
        }
    }
}
