if (skippable)
{
    if (keyboard_check_pressed(vk_anykey) || mouse_check_button_pressed(mb_any))
    {
        if (can_press_gui())
        {
            event_user(0);
            exit;
        }
    }
}

image_xscale = 40;
image_yscale = 40;
image_index = 0;

if (alarm[0] <= 0)
{
    if (koeficient)
    {
        if (image_alpha > 0.1)
            image_alpha -= animationSpeed;
        else
            koeficient -= 0.1;
    }
    else
    {
        image_alpha += animationSpeed;
    }
}

if (image_alpha > 1)
    event_user(0);
