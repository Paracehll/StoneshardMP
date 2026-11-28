event_inherited();

if (target.ai_is_on)
{
    if (target.state == "idle" || target.state == "search" || target.state == "alarm")
    {
        with (o_player)
            Weapon_Damage += 33;
    }
}
