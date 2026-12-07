function scr_tileclear()
{
    var height = room_height / 26;
    var width = room_width / 26;
    
    for (i = 0; i < width; i++)
    {
        for (j = 0; j < height; j++)
            tile_array[i][j] = 0;
    }
}
