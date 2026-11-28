if (checkWoodWall)
{
    var _x = x;
    var _y = y + 26;
    
    if (place_meeting(_x, _y, o_wood_surface))
    {
        sprite_index = s_churchdungeon_wall_wood;
        
        if (image_index == 2)
            image_index = 13;
        
        if (image_index == 1)
            image_index = 14;
        
        if (image_index == 9)
            image_index = 19;
        
        if (image_index == 10)
            image_index = 20;
    }
}

event_inherited();
