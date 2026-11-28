function scr_createPlayer()
{
    if (!instance_exists(global.player_class))
    {
        with (instance_create_depth(x, y, 0, global.player_class))
        {
            image_xscale = other.image_xscale;
            first_turn = true;
        }
    }
}
