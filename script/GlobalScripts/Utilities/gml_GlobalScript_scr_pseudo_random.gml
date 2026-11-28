function scr_pseudo_random(arg0, arg1)
{
    var res = 0;
    
    while (true)
    {
        res = irandom(arg0);
        
        if (res != arg1)
            return res;
    }
}
