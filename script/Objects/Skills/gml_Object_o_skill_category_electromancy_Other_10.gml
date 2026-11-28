event_inherited();

if (!instance_exists(o_b_electro))
{
    scr_effect_create(352, 0);
}
else
{
    with (o_b_electro)
    {
        stage++;
        event_user(5);
    }
}

Bonus_Damage += 0.035;

for (var i = 0; i < array_length(skill); i++)
{
    if (!is_string(skill[i]))
    {
        with (skill[i])
        {
            if (!object_is_ancestor(object_index, o_skill_passive))
            {
                event_user(7);
                
                with (child_skill)
                    event_user(7);
            }
        }
    }
}
