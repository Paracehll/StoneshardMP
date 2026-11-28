var _state = scr_array_get_index(spriteArray, sprite_index);
_state++;

if (array_length(spriteArray) > _state)
{
    image_speed = 0;
    sprite_index = spriteArray[_state];
    hp = 30;
}
else
{
    image_speed = 0;
    image_index = image_number - 1;
    is_execute = true;
}
