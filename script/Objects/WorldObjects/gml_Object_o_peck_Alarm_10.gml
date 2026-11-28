var _owner = owner;

with (scr_guiAnimation(3061, 1, 1, 0))
{
    if (instance_exists(_owner))
    {
        scale_update = false;
        image_xscale = _owner.image_xscale;
    }
    
    scr_set_lt();
}

event_inherited();
