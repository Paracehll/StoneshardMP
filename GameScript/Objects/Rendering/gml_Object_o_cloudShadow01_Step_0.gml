if (y > room_height)
{
    repeat (100)
    {
        x = irandom(room_width * 1.8);
        y = 1;
        
        if (!place_meeting(x, y, o_cloudShadow01))
            break;
    }
    
    image_alpha = 0;
}

image_alpha = lerp(image_alpha, 1, 0.05);
visible = scr_isInBoundsSprite(global.cameraX, global.cameraY, global.cameraX + global.cameraWidth, global.cameraY + global.cameraHeight);
