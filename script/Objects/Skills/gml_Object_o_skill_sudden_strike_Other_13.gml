var _cd = maxKD;
var _mp = MPcost;
var _id = id;

if (scr_passive_skill_is_open(6595, owner))
{
    with (target)
    {
        if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5930) || scr_instance_exists_in_list(6043) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5917))
        {
            _id.MPcost *= 0.5;
            _id.maxKD *= 0.5;
        }
    }
}

event_inherited();
maxKD = _cd;
MPcost = _mp;
