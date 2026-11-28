if (ownerObject != -4)
{
    if (instance_exists(ownerObject))
    {
        var _ownerAlpha = 0;
        
        with (ownerObject)
            _ownerAlpha = max(_ownerAlpha, image_alpha);
        
        image_alpha = _ownerAlpha >= 0.5;
    }
    else
    {
        instance_destroy();
    }
}
