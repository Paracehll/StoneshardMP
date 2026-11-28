event_inherited();
isDoubleDoor = true;
is_lock = false;

with (instance_create_depth(x, y, mainDepth - 52, o_doubledoor_hor_up))
{
    parentDoorId = other.id;
    other.childDoorIdUp = id;
    imageIndex = 15141;
    sprlight = 14978;
}

with (instance_create_depth(x, y + 26, mainDepth - 52, o_doubledoor_hor_down))
{
    parentDoorId = other.id;
    other.childDoorIdDown = id;
    imageIndex = 3301;
    sprlight = 10570;
}

sprlight = 15830;
highsign = -4;
