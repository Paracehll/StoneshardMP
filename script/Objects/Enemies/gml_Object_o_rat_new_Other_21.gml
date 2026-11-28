if (scr_ratDangerCheck(detectRadius))
{
    state = 13;
    exit;
}

if (image_index >= (image_number - 1))
{
    image_index = image_number - 1;
    image_speed = 0;
    state = 12;
    exit;
}
