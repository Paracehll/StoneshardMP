with (instance_create_depth(x, y, mainDepth - 52, o_doubledoor_hor_up))
{
    parentDoorId = other.id;
    other.childDoorIdUp = id;
    sprite_index = s_doubledoor02_hor_up;
    sprlight = 9455;
}

with (instance_create_depth(x, y + 26, mainDepth - 52, o_doubledoor_hor_down))
{
    parentDoorId = other.id;
    other.childDoorIdDown = id;
    sprite_index = s_doubledoor02_hor_down;
    sprlight = 6053;
}

sprlight = 5766;
highsign = -4;
