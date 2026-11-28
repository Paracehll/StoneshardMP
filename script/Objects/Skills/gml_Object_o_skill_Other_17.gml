if (!instance_exists(owner))
    exit;

if (!instance_exists(owner_skill))
{
    show_message_async(object_get_name(object_index));
    exit;
}

if (is_range)
    base_range = max(1, owner.range / ((100 + owner.Bonus_Range) / 100));

if (is_enemy_skill)
    base_range = scr_get_value_Dmap(skill, "Range");

var _bonus = Bonus_Range;
var _cd_reduct = Cooldown_Reduction;

if (!object_is_ancestor(object_index, o_skill_ico) && !object_is_ancestor(object_index, o_skills_like))
{
    _bonus = owner_skill.Special_Bonus_Range + (owner_skill.Bonus_Range * can_scale_range);
    _cd_reduct = owner_skill.Cooldown_Reduction;
}
else
{
    _bonus = Special_Bonus_Range + (Bonus_Range * can_scale_range);
}

if (class == "spell")
    MPcost = math_round(scr_get_value_Dmap(skill, "MP") * ((owner.Spells_Energy_Cost / 100) + (owner.Abilities_Energy_Cost / 100)) * MPcostBonus);
else
    MPcost = math_round(scr_get_value_Dmap(skill, "MP") * ((owner.Skills_Energy_Cost / 100) + (owner.Abilities_Energy_Cost / 100)) * MPcostBonus);

var _maxCD = scr_get_value_Dmap(skill, "max_KD");
range = can_scale_range ? math_round((base_range * ((100 + owner.Bonus_Range) / 100)) + _bonus) : math_round(base_range + _bonus);
maxKD = math_round((_maxCD * (owner.Cooldown_Reduction - _cd_reduct)) / 100);
var _category = scr_get_value_Dmap(skill, "Category");

if (_category != 0)
{
    if (scr_stance_training(owner.id))
    {
        if (ds_list_find_index(_category, "Maneuver") >= 0 || ds_list_find_index(_category, "Stance") >= 0)
        {
            MPcost = math_round(MPcost * 0.85);
            maxKD = math_round(maxKD * 0.85);
        }
    }
    
    if (ds_list_find_index(_category, "Charge") >= 0)
    {
        if (can_scale_range)
            range += owner.Charge_Distance;
        
        if (scr_passive_skill_is_open(6587, owner.id))
        {
            MPcost = math_round(MPcost * 0.67);
            maxKD = math_round(maxKD * 0.67);
        }
    }
}

if (maxKD < (_maxCD * 0.25))
    maxKD = math_round(_maxCD * 0.25);

if (maxKD <= 0)
    maxKD = 1;

if (_maxCD == 0)
    maxKD = 0;

var _power = 1;
var _skill_count = 0;
var _skill_is_open = 0;

if (class == "spell")
{
    _power = owner.Magic_Power / 100;
    
    if (MPcost > 0)
    {
        _skill_is_open = scr_passive_skill_is_open(1024, owner);
        var _wet_fmb = 0;
        var _miscast_branch = 0;
        
        if (_skill_is_open)
        {
            with (o_skill_ico)
            {
                if (is_open && branch == other.branch)
                    _skill_count++;
            }
        }
        
        if (branch == "electromancy")
        {
            var _wet = scr_instance_exists_in_list(5933, owner.buffs);
            
            with (_wet)
            {
                if (stage > 1)
                    _wet_fmb = -10 + (10 * stage);
            }
        }
        
        if (owner_skill != -1 && instance_exists(owner_skill))
            FMB = owner_skill.FMB;
        
        if (Miscast_Type != "")
            _miscast_branch = variable_instance_get(owner, Miscast_Type);
        
        with (owner)
        {
            other.Miscast_Chance = clamp(Miscast_Chance + _miscast_branch + scr_real(other.FMB) + _wet_fmb + (_skill_is_open * -0.5 * _skill_count), 0, 100);
            other.Backfire_Damage = math_round((Backfire_Damage * other.MPcost) / 100);
        }
    }
    
    if (Miscast_Chance >= 0)
    {
        var _damage_type = scr_skill_get_backfire_damage_type(branch);
        var _color_type = scr_hoversGetDamageAttributeColor(_damage_type);
        var num = ds_list_find_index(mid_text, ds_map_find_value(global.attribute, "Miscast_Chance"));
        
        if (num >= 0)
            ds_list_replace(mid_text, num + 1, scr_hoversGetAttributeValueString("Miscast_Chance", Miscast_Chance, false));
        else
            ds_list_add(mid_text, ds_map_find_value(global.attribute, "Miscast_Chance"), scr_hoversGetAttributeValueString("Miscast_Chance", Miscast_Chance, false), make_colour_rgb(158, 27, 49));
        
        num = ds_list_find_index(mid_text, ds_map_find_value(global.attribute, "Backfire_Damage"));
        
        if (num >= 0)
            ds_list_replace(mid_text, num + 1, scr_hoversGetAttributeValueString("Backfire_Damage", Backfire_Damage, false, false));
        else
            ds_list_add(mid_text, ds_map_find_value(global.attribute, "Backfire_Damage"), scr_hoversGetAttributeValueString("Backfire_Damage", Backfire_Damage, false, false), _color_type);
    }
    
    var _ap;
    
    if (!is_player(owner))
    {
        _ap = owner.bArmor_Piercing;
    }
    else
    {
        with (owner)
            _ap = -15 + (1.5 * PRC);
    }
    
    _ap += (_skill_count * _skill_is_open);
    
    if (bArmor_Piercing != "x")
    {
        bArmor_Piercing = string_to_real(bArmor_Piercing);
        Armor_Piercing = max(0, bArmor_Piercing + _ap);
        Spell_Armor_Piercing = Armor_Piercing;
        var _num = ds_list_find_index(mid_text, ds_map_find_value(global.attribute, "Armor_Piercing"));
        
        if (_num >= 0)
            ds_list_replace(mid_text, _num + 1, scr_hoversGetAttributeValueString("Armor_Piercing", Armor_Piercing, false));
        else
            ds_list_add(mid_text, ds_map_find_value(global.attribute, "Armor_Piercing"), scr_hoversGetAttributeValueString("Armor_Piercing", Armor_Piercing, false), 16777215);
    }
}

MPcostBonus = 1;
