event_inherited();
var _min_duration = 1;
var _metatype = "Armor";

if (instance_exists(parent))
{
    if (parent.object_index == o_inv_repkit)
        _metatype = "Any";
}

with (o_inv_slot)
{
    var _success = false;
    var _slot_metatype = ds_map_find_value(data, "Metatype");
    
    if (instance_exists(owner) && owner.object_index != o_trade_inventory && is_weapon && ds_map_find_value_ext(data, "identified", false) && (_slot_metatype == _metatype || ((_metatype == "Any" && _slot_metatype == "Weapon") || _slot_metatype == "Armor")) && type != "Ring" && type != "Amulet")
    {
        var max_dur = scr_inv_atr("MaxDuration");
        var _dur = math_round(scr_inv_atr("Duration"));
        var _mat = ds_map_find_value(data, "Material");
        
        if (__is_undefined(max_dur) || max_dur == 0)
            _success = false;
        else if (_dur != max_dur && (_dur >= (max_dur * _min_duration) || !other.check_duration) && (other.material == "all" || other.material == _mat))
            _success = true;
    }
    
    image_alpha = _success ? 1 : 0.25;
    can_pick = false;
}
