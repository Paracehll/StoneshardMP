if (instance_exists(owner))
{
    if (object_is(owner.object_index, 3804) && owner.state == "attack")
        exit;
    
    visible = owner.visible;
    
    if (!visible)
        image_speed = 100;
}
