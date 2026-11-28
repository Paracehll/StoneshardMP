event_inherited();

if (image_index > 6 && !is_execute)
{
    if (is_player(owner) && instance_number(object_index) == 1)
        scr_allturn();
    
    is_execute = true;
}
