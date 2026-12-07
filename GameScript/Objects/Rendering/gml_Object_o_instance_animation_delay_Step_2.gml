if (instance_exists(target))
{
    target.image_index = imageIndex;
    
    if (set_image_xscale != undefined)
        target.image_xscale = set_image_xscale;
}
else
{
    instance_destroy();
}
