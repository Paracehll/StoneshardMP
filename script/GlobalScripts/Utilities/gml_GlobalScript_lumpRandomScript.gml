function lumpRandomScript()
{
    var b = -1;
    var c = -1;
    var a = round(random(100));
    
    if (a >= 20 && a < 80)
    {
        b = 20 + round(random(60));
        
        if (b >= 40 && b < 60)
            c = 40 + round(random(20));
    }
    
    if (b == -1)
        return a;
    
    if (b != -1 && c == -1)
        return b;
    
    if (b != -1 && c != -1)
        return c;
}
