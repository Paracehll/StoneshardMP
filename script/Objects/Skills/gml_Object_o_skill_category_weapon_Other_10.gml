event_inherited();
var kd = KD;

for (var i = 0; i < array_length(skill); i++)
{
    if (!is_string(skill[i]))
    {
        with (skill[i])
        {
            if (!object_is_ancestor(object_index, o_skill_passive))
            {
                Cooldown_Reduction += kd;
                event_user(7);
                
                with (child_skill)
                {
                    event_user(7);
                    Cooldown_Reduction += kd;
                }
            }
        }
    }
}
