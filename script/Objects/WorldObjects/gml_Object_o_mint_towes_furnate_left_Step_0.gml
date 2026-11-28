depth = -y + startdepth;
light.alpha = image_alpha * lightIntencivity;
light.lumalpha = lumIntencivity * image_alpha;
light.light_scale_x = 1;
light.light_scale_y = light.light_scale_x;
light.k_size = 0.2;
var _image_alpha = image_alpha;
image_alpha = 0;

with (mySmoke)
    can_work = false;

if (myNpc)
{
    if (instance_exists(myNpc))
    {
        if (scr_tile_distance(myNpc, myNpc.target_array[1]) == 0)
        {
            image_alpha = 1;
            
            with (mySmoke)
                can_work = true;
        }
    }
    
    if (_image_alpha != image_alpha)
        audio_sound_gain(snd, image_alpha, 1000);
}

event_inherited();
