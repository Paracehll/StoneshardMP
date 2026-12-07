scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);

with (instance_create_depth(x, y, 0, digged_object))
{
    hasOwner = other.hasOwner;
    
    if (other.loot_script_key != "")
    {
        loot_script_key = other.loot_script_key;
        loot_script = scr_loot_from_tables;
    }
    else if (other.loot_script != -4)
    {
        loot_script = other.loot_script;
    }
}

scr_locationRoomEntityInitDataResetPrevious();
instance_destroy();
