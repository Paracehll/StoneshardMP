event_inherited();

customDestroy = function()
{
    var _id = id;
    scr_mp_clear_tiles(id);
    
    with (o_candlefire)
    {
        if (place_meeting(x, y, _id))
            instance_destroy();
    }
};
