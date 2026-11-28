var _shacklesEquipped = false;

with (o_inv_slot)
{
    if (equipped)
    {
        if (ds_map_find_value(data, "idName") == "Rusted Shackles")
        {
            _shacklesEquipped = true;
            break;
        }
    }
}

if (_shacklesEquipped)
{
    shine = 200;
    diss = 2;
    scr_dbImmobilizedImpact();
}
else
{
    instance_destroy();
}
