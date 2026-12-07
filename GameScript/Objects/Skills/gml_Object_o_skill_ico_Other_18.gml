if (is_enemy_skill)
    exit;

with (owner_creator)
{
    learning_skill = other.id;
    event_user(0);
    learning_skill = -4;
}

if (instance_is(id, 6381))
    exit;

if (class == "spell")
{
    if (passive)
    {
        global.open_spells_passive++;
    }
    else
    {
        global.open_spells++;
        
        if (branch == "arcanistics")
            global.open_spells_arcane++;
    }
    
    if (category != "utility")
        global.open_spells_sorcery++;
    
    var _tags = scr_get_value_Dmap(skill, "Tags");
    
    if (string_count("offensive", _tags) > 0)
        global.open_spells_offensive++;
}

if (scr_get_value_Dmap(skill, "Metacategory") == "weapon" || category == "weapon")
{
    global.open_weapon_skills++;
    
    if (branch == "swords" || branch == "maces" || branch == "daggers" || branch == "axes")
        global.open_weapon_one_hand_skills++;
}

if (!created_on_start)
{
    if (category == "utility")
        global.open_utility_skills++;
    
    if (branch == "survival")
        global.open_survival_skill++;
    
    scr_perkTriggerCall(UnknownEnum.Value_13, id);
}

if (branch == "bows")
    global.open_ranged_skill++;

if (branch == "dual wielding")
    global.open_dual_skill++;

if (branch == "armor")
    global.open_armor_skill++;

enum UnknownEnum
{
    Value_13 = 13
}
