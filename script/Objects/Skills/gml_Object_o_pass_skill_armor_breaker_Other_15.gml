event_inherited();

if (object_is_ancestor(target.object_index, o_enemy))
{
    if (attack_result != "miss")
    {
        if (target.ArmorDurability <= 0)
            scr_temp_effect_update(object_index, target, "Damage_Received", 10, 5, 3);
    }
    
    if (attack_result == "block" || attack_result == "fumbleBlock" || attack_result == "critBlock")
        scr_temp_effect_update(object_index, owner, "CRT", 5, 5, 3);
}
