if (scr_chance_value(25))
{
    var xx = global.cameraX + irandom(global.cameraWidth);
    var yy = global.cameraY + irandom(global.cameraHeight);
    
    if (scr_is_ground(xx, yy) == -1)
    {
        if (xx > 26 && xx < (room_width - 26))
        {
            if (yy > 26 && yy < (room_height - 26))
                instance_create_depth(xx, yy, 0, o_waterFlowSea);
        }
    }
}
