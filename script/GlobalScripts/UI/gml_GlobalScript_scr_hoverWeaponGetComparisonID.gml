function scr_hoverWeaponGetComparisonID(arg0)
{
    var _comparsionID = -4;
    
    with (arg0)
    {
        if (!equipped)
        {
            var _comparisonsArray = [];
            var _comparisonsArrayLength = 0;
            var _otherSlot = slot;
            var _otherID = id;
            var _otherType = type;
            var _otherMetaType = ds_map_find_value(data, "Metatype");
            
            with (o_inv_weapon_slot)
            {
                if (slot == _otherSlot && children != _otherID)
                {
                    with (children)
                    {
                        if (ds_map_find_value(data, "identified"))
                        {
                            if (type == _otherType || (ds_map_find_value(data, "Metatype") == "Weapon" && _otherMetaType == "Weapon"))
                                array_push(_comparisonsArray, id);
                        }
                    }
                }
            }
            
            _comparisonsArrayLength = array_length(_comparisonsArray);
            
            if (_comparisonsArrayLength > 0)
            {
                if (hoverComparisonIndex < (_comparisonsArrayLength - 1))
                    hoverComparisonIndex++;
                else
                    hoverComparisonIndex = 0;
                
                _comparsionID = _comparisonsArray[hoverComparisonIndex];
            }
        }
    }
    
    return _comparsionID;
}
