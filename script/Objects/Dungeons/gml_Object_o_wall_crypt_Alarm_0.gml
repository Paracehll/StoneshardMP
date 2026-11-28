event_inherited();

if (image_index == 7)
    depth = -y + 18;

if (image_index == 8 || image_index == 1 || image_index == 2)
    wallgrid_add(x div 26, (y div 26) + 1, 5);
else
    wallgrid_add(x div 26, y div 26, 5);

if (image_index == 5 || image_index == 6)
    depth = -y - 104;

if (image_index == 10)
{
    with (collision_point(x - 26, y + 26, c_wall_bottom, 0, 0))
        fogCornerMod = 1;
}
else if (image_index == 12)
{
    with (collision_point(x + 26, y + 26, c_wall_bottom, 0, 0))
        fogCornerMod = 2;
}

switch (image_index)
{
    case 0:
        wallgrid_add(x div 26, y div 26, 5);
        depth = -y - 52;
        break;
    
    case 1:
    case 2:
    case 5:
    case 6:
    case 8:
    case 9:
    case 10:
    case 11:
    case 12:
    case 13:
    case 14:
        var roomHeight = room_height div 26;
        depth = -(roomHeight * 26) - 10;
        break;
    
    case 3:
    case 4:
    case 15:
    case 16:
        depth = -y - 5 - 26;
        break;
    
    default:
        break;
}
