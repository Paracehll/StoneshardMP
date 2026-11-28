event_inherited();
var _shacklesEquipped = false;

with (o_inv_slot)
{
    if (equipped)
    {
        if (ds_map_find_value(data, "idName") == "Shackles")
        {
            _shacklesEquipped = true;
            can_remove = false;
            break;
        }
    }
}

if (!_shacklesEquipped)
    instance_destroy();
