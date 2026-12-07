if (instance_exists(parentDoorId))
{
    image_index = parentDoorId.image_index;
    image_alpha = scr_approach(image_alpha, 1 - (0.5 * unitMeeting), 0.1);
}
