function scr_attack_result_crit(arg0, arg1, arg2, arg3, arg4)
{
    var _id = id;
    
    with (arg0)
    {
        ediss -= 200;
        is_last_damage_crit = true;
        last_attacker = _id.id;
        
        if (arg4)
            scr_blood_emit(blood_counter + random(blood_counter * 2), 5 + random(10), point_direction(_id.x, _id.y, x, y) + 90, part_order);
    }
    
    diss -= 200;
    
    if (arg3)
    {
        scr_skill_call_passive(6484, id);
        
        if (!arg1 && arg2 && scr_atr("classKey") == "Agemon")
        {
            scr_random_speech("critLeo");
        }
        else if (arg4)
        {
            if (faction_key == "Vampire")
            {
                if (Tier <= 2)
                    scr_random_speech("critProselyteHuman", -4, id);
                else if (Tier > 2)
                    scr_random_speech("critProselyteMonster", -4, id);
            }
            else
            {
                with (arg0)
                {
                    if (faction_key == "Vampire")
                    {
                        if (Tier <= 2)
                            scr_random_speech("critTakenProselyteHuman", -4, id);
                        else if (Tier > 2)
                            scr_random_speech("critTakenProselyteMonster", -4, id);
                    }
                }
            }
        }
    }
}

function scr_attack_result_crit_post_damage(arg0, arg1, arg2, arg3, arg4)
{
    if (arg3)
    {
        if (arg0.HP < 1)
        {
            var _slayHead = DamageType == "Slashing_Damage";
            var _id = id;
            
            with (arg0)
                scr_crit_death(_id.id);
            
            if (arg2)
            {
                with (o_inv_weapon_slot)
                {
                    with (children)
                    {
                        if (equipped)
                        {
                            if (type == "sword" || type == "axe" || type == "2hsword" || type == "2haxe")
                                _slayHead = true;
                        }
                    }
                }
            }
            
            if (_slayHead)
            {
                arg0.corpse_image_index = 1;
                
                if (arg2)
                    scr_random_speech("killCritBlade");
            }
            else if (arg2)
            {
                if (arg1)
                {
                    if (scr_atr("classKey") == "Agemon")
                        scr_random_speech("counterCritLeo");
                    else
                        scr_random_speech("counterCrit");
                }
                else if (arg0.typeID != "beast" && arg0.typeID != "spawner")
                {
                    switch (scr_atr("classKey"))
                    {
                        case "Reaver":
                            scr_random_speech("killCrit_Jorgrim");
                            break;
                        
                        case "Revenger":
                            scr_random_speech("killCrit_Velmir");
                            break;
                        
                        default:
                            scr_random_speech("killCrit");
                    }
                }
            }
        }
    }
}
