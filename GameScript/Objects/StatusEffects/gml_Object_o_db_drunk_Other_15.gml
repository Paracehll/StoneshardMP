event_inherited();
var _stage = 1;

if (duration < 120)
    _stage = 1;
else if (duration >= 120 && duration <= 239)
    _stage = 2;
else if (duration >= 240 && duration <= 299)
    _stage = 3;
else
    _stage = 4;

if (stage < _stage)
    stage = _stage;

if (is_player(target))
{
    if (!instance_exists(drunk_effect))
    {
        with (instance_create_depth(-50, -50, 0, o_drunk_effect))
        {
            owner = other.id;
            other.drunk_effect = id;
        }
    }
    
    with (drunk_effect)
        strengthMax = 0.5 * other.stage;
}

with (target)
{
    __dsDebuggerMapClear(other.data);
    
    if (other.stage == 1)
    {
        ds_map_add(other.data, "Weapon_Damage", 5);
        ds_map_add(other.data, "Morale_Change", 0.01);
        ds_map_add(other.data, "EVS", 1);
        ds_map_add(other.data, "Pain_Resistance", 5);
        ds_map_add(other.data, "Hit_Chance", -3);
        scr_random_speech("debuffAlco1", -4, id);
    }
    else if (other.stage == 2)
    {
        ds_map_add(other.data, "Weapon_Damage", 10);
        ds_map_add(other.data, "CRT", 3);
        ds_map_add(other.data, "Miracle_Chance", 3);
        ds_map_add(other.data, "Pain_Resistance", 15);
        ds_map_add(other.data, "EVS", -5);
        ds_map_add(other.data, "Hit_Chance", -5);
        ds_map_add(other.data, "FMB", 5);
        ds_map_add(other.data, "Miscast_Chance", 5);
        scr_random_speech("debuffAlco2", -4, id);
    }
    else if (other.stage == 3)
    {
        ds_map_add(other.data, "Weapon_Damage", 5);
        ds_map_add(other.data, "Pain_Resistance", 25);
        ds_map_add(other.data, "EVS", -15);
        ds_map_add(other.data, "Hit_Chance", -15);
        ds_map_add(other.data, "FMB", 15);
        ds_map_add(other.data, "Miscast_Chance", 15);
        scr_random_speech("debuffAlco3", -4, id);
    }
    else
    {
        ds_map_add(other.data, "Pain_Resistance", 33);
        ds_map_add(other.data, "EVS", -30);
        ds_map_add(other.data, "Hit_Chance", -30);
        ds_map_add(other.data, "FMB", 30);
        ds_map_add(other.data, "Miscast_Chance", 30);
        scr_random_speech("debuffAlco4", -4, id);
    }
}
