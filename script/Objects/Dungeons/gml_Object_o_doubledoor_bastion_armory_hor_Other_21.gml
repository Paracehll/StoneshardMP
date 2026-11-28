with (instance_create_depth(x, y, mainDepth - 52, o_doubledoor_hor_up))
{
    parentDoorId = other.id;
    other.childDoorIdUp = id;
    sprite_index = s_doubledoor03_hor_up;
    sprlight = 7927;
}

with (instance_create_depth(x, y + 26, mainDepth - 52, o_doubledoor_hor_down))
{
    parentDoorId = other.id;
    other.childDoorIdDown = id;
    sprite_index = s_doubledoor03_hor_down;
    sprlight = 3887;
}

sprlight = 13834;
highsign = -4;
