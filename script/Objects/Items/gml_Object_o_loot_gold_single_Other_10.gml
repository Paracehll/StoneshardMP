var _item = scr_loot(4560, x, y, 100, true, type, tag, presetTag);

with (_item)
{
    ds_map_delete(data, "Timestamp");
    x = other.x;
    y = other.y;
    image_angle = other.image_angle;
    stack = 1;
    event_user(2);
}

array_push(entitiesIDsArray, _item);
