function scr_locationRoomEntitySpawnerTrigger(arg0)
{
    switch (arg0)
    {
        case "static":
            with (o_locationRoomEntitySpawnerStatic)
            {
                event_user(0);
                instance_destroy();
            }
            
            break;
        
        case "dynamic":
            with (o_locationRoomEntitySpawnerDynamic)
            {
                event_user(0);
                instance_destroy();
            }
            
            break;
    }
}
