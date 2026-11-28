switch (secretType)
{
    case "SecretNorthExit":
        scr_dust_emition(10, 3, 90, 20, x + 13, y + 26);
        scr_dust_emition(10, 3, 45, 20, x + 13, y + 26);
        scr_dust_emition(10, 3, 134, 20, x, y + 26);
        scr_dust_emition(10, 3, 90, 20, x, y + 26);
        scr_dust_emition(10, 3, 45, 20, x, y + 26);
        scr_dust_emition(10, 3, 134, 20, x, y + 26);
        scr_dust_emition(10, 3, 90, 20, x + 26, y + 26);
        scr_dust_emition(10, 3, 45, 20, x + 26, y + 26);
        scr_dust_emition(10, 3, 134, 20, x + 26, y + 26);
        wallgrid_remove(grid_x, grid_y + 1, 1);
        wallgrid_remove(grid_x, grid_y + 2, 1);
        break;
    
    case "SecretSouthExit":
        scr_dust_emition(10, 3, 90, 20, x + 13, y + 26);
        scr_dust_emition(10, 2, 45, 20, x + 2 + 13, y + 26);
        scr_dust_emition(10, 1, 134, 20, (x - 2) + 13, y + 26);
        scr_dust_emition(11, 2, 90, 20, x + 26, y + 26);
        scr_dust_emition(11, 3, 45, 20, x + 2 + 26, y + 26);
        scr_dust_emition(11, 2, 134, 20, (x - 2) + 26, y + 26);
        scr_dust_emition(9, 2, 90, 20, x, y + 26);
        scr_dust_emition(9, 1, 45, 20, x + 2, y + 26);
        scr_dust_emition(9, 3, 134, 20, x - 2, y + 26);
        wallgrid_remove(grid_x, grid_y - 1, 1);
        wallgrid_remove(grid_x, grid_y, 1);
        break;
    
    case "SecretWestExit":
        scr_dust_emition(10, 3, 90, 20, x + 26, y + 26);
        scr_dust_emition(10, 2, 45, 20, x + 26, y);
        scr_dust_emition(10, 1, 134, 20, x + 26, y + 13);
        wallgrid_remove(grid_x, grid_y, 1);
        wallgrid_remove(grid_x - 1, grid_y, 1);
        break;
    
    case "SecretEastExit":
        scr_dust_emition(10, 3, 90, 20, x - 26, y + 26);
        scr_dust_emition(10, 2, 45, 20, x - 26, y);
        scr_dust_emition(10, 1, 134, 20, x - 26, y + 13);
        wallgrid_remove(grid_x, grid_y, 1);
        wallgrid_remove(grid_x + 1, grid_y, 1);
        break;
}

with (o_fogrender)
    event_user(2);

alarm[3] = 2;
