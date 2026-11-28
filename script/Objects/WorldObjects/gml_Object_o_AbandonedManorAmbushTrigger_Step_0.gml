if (is_activate && instance_exists(o_player))
{
    is_activate = false;
    scr_cutscene_start();
    
    with (o_player)
        scr_setside(other.id);
    
    alarm[0] = 5;
}
