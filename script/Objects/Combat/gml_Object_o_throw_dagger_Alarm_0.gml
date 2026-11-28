if (instance_exists(owner))
{
    Hit_Chance = 70 + owner.PRC;
    CRT = 1 + (0.25 * owner.PRC) + (0.25 * owner.AGL);
    var _params_array = scr_skill_throw_dagger_get_params(owner);
    damage = _params_array[0];
    Armor_Piercing = _params_array[1];
    loot_object = _params_array[2];
}

event_inherited();
