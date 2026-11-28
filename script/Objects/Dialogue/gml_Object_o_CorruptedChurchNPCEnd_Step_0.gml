var _npc = instance_place(x, y, o_simple_NPC);

with (_npc)
{
    scr_collision_clear(o_controller.newgrid, xx / 26, yy / 26);
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    instance_destroy();
    
    if (instance_number(o_simple_NPC) == 1)
    {
        with (o_cutscene_controller)
            event_user(1);
        
        with (o_Doors_all_big_exit)
            image_xscale = 1;
    }
}
