function scr_globalmapStateUpdate(arg0)
{
    with (o_globalmap)
    {
        if (mapInteractiveState != arg0)
        {
            if (interactive != -4)
            {
                instance_destroy(interactive);
                interactive = -4;
            }
            
            mapInteractiveState = arg0;
            
            switch (mapInteractiveState)
            {
                case -1:
                    break;
                
                case 0:
                    interactive = scr_guiCreateInteractive(id, 4506, depth - 12);
                    break;
                
                case 1:
                case 2:
                    interactive = scr_guiCreateInteractive(id, 1483, depth - 12);
                    break;
                
                case 3:
                    interactive = scr_guiCreateInteractive(id, 9090, depth - 12);
                    break;
            }
        }
    }
}
