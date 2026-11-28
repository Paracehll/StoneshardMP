function scr_dungeonResetModification(arg0, arg1)
{
    if (arg0.Type == "south" || arg0.Type == "north")
    {
        if (arg0.Modified)
        {
            if (arg1.Type != "bastion_StolenGoods")
                arg0.X -= 1;
            
            arg0.Modified = false;
        }
    }
    
    if (arg0.Type == "east" || arg0.Type == "west")
    {
        if (arg0.Modified)
        {
            arg0.Y -= 1;
            arg0.Modified = false;
        }
    }
}
