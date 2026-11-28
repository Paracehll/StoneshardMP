event_inherited();
var _is_effect = false;

with (target)
{
    if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5930) || scr_instance_exists_in_list(6043) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5917))
        _is_effect = true;
}

if (_is_effect)
{
    with (owner)
    {
        Hit_Chance += 4;
        CRT += 4;
        FMB -= 4;
    }
}
