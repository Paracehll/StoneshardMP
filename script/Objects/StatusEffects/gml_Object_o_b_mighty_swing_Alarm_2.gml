event_inherited();

if (!is_load)
{
    scr_skill_call_buff(6085, target);
    
    with (owner)
    {
        with (scr_guiAnimation_ext(x, y, 425, 1, 1))
            isBlockActions = false;
    }
}

ds_map_add(data, "Weapon_Damage", 40);
ds_map_add(data, "Stun_Chance", 20);
ds_map_add(data, "Bodypart_Damage", 40);
ds_map_add(data, "Armor_Damage", 40);
ds_map_add(data, "Stagger_Chance", 40);
ds_map_add(data, "CTA", -200);
