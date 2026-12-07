event_inherited();
var _material_spec = master_npc.Material_Spec;

with (o_inv_slot)
{
    if (owner.object_index != o_trade_inventory && object_index != o_inv_torch)
    {
        var full_dur = false;
        var _max_dur = ds_map_find_value(data, "MaxDuration");
        
        if (__is_undefined(_max_dur) || _max_dur == 0)
            full_dur = true;
        else if (math_round(ds_map_find_value(data, "Duration")) == _max_dur)
            full_dur = true;
        else if (object_index == o_inv_repkit || object_index == o_inv_wineskin || object_index == o_inv_caltrop)
            full_dur = true;
        
        var _is_material = false;
        var _material = ds_map_find_value(data, "Material");
        var _len = array_length(_material_spec);
        var i = 0;
        
        while (i < _len)
        {
            if (_material_spec[i] == _material)
            {
                _is_material = true;
                break;
            }
            else
            {
                i++;
            }
        }
        
        if (!ds_map_find_value(data, "identified") || full_dur || !_is_material || scr_npc_check_item_stolen_location(o_trade_inventory.owner))
            image_alpha = 0.25;
        else
            image_alpha = 1;
    }
    else
    {
        image_alpha = 0.25;
    }
    
    if (variable_instance_exists(id, "data") && is_numeric(data) && ds_exists(data, ds_type_map) && ds_map_find_value_ext(data, "bounty_equipment", false) && instance_exists(owner) && owner.object_index != o_trade_inventory)
    {
        var _bounty_max_dur = ds_map_find_value_ext(data, "MaxDuration", 0);
        var _bounty_dur = math_round(ds_map_find_value_ext(data, "Duration", _bounty_max_dur));
        var _bounty_material = ds_map_find_value_ext(data, "Material", "");
        var _bounty_material_ok = false;
        
        for (var _bounty_mat_i = 0; _bounty_mat_i < array_length(_material_spec); _bounty_mat_i++)
        {
            if (_material_spec[_bounty_mat_i] == "all" || _material_spec[_bounty_mat_i] == _bounty_material)
            {
                _bounty_material_ok = true;
                break;
            }
        }
        
        if (_bounty_max_dur > 0 && _bounty_dur < _bounty_max_dur && _bounty_material_ok && !scr_npc_check_item_stolen_location(o_trade_inventory.owner))
            image_alpha = 1;
    }
    
    can_pick = false;
}
