event_inherited();

if (attack_count == 0 && attack_result != "miss")
{
    with (o_proselyte)
    {
        if (id != other.owner)
            scr_effect_create(6123, 3, id, id);
    }
}
