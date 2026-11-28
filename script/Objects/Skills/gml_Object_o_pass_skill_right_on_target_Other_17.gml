__dsDebuggerMapClear(data);
var _hand_eff = 2 + global.open_weapon_skills;
var _WD = 0.5 * owner.AGL;
var _armor_piercing = 0.5 * owner.STR;
var _FMB = -(0.5 * owner.PRC);
var _damage_received = -(0.5 * owner.Vitality);
var _skills_cost = -(0.5 * owner.WIL);
ds_map_replace(text_map, "HE", _hand_eff);
ds_map_replace(text_map, "WD", _WD);
ds_map_replace(text_map, "AP", _armor_piercing);
ds_map_replace(text_map, "FMB", _FMB);
ds_map_replace(text_map, "DR", _damage_received);
ds_map_replace(text_map, "SEC", _skills_cost);

if (is_open)
{
    var _count = 0;
    var _is_correct_type = false;
    
    with (o_weapon_slot_parent)
    {
        if (instance_exists(children))
        {
            if (children.equipped)
            {
                _count++;
                
                with (children)
                {
                    if (type == "sword" || type == "axe" || type == "dagger" || type == "mace")
                        _is_correct_type = true;
                }
            }
        }
    }
    
    if (_count == 1 && _is_correct_type)
    {
        ds_map_add(data, "Mainhand_Efficiency", _hand_eff);
        ds_map_add(data, "Weapon_Damage", _WD);
        ds_map_add(data, "Armor_Piercing", _armor_piercing);
        ds_map_add(data, "FMB", _FMB);
        ds_map_add(data, "Damage_Received", _damage_received);
        ds_map_replace(data, "Abilities_Energy_Cost", _skills_cost);
    }
}

event_inherited();
