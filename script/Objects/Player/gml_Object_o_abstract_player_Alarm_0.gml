if (0 || global.playerGridX == -4)
{
    scr_createPlayer();
}
else
{
    with (instance_create_depth(x, y, 0, o_fastTurnController))
        image_xscale = other.image_xscale;
}

instance_destroy();
