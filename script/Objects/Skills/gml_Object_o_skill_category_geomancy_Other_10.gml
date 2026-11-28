event_inherited();

if (!instance_exists(o_b_geo))
{
    scr_effect_create(2966, 0);
}
else
{
    with (o_b_geo)
    {
        stage++;
        event_user(5);
    }
}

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
