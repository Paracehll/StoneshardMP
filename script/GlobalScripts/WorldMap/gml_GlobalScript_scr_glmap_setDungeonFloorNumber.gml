function scr_glmap_getDungeonFloorNumber(arg0)
{
    switch (arg0)
    {
        case 1:
        case 2:
            return 1;
            break;
        
        default:
            return 2;
            break;
    }
}
