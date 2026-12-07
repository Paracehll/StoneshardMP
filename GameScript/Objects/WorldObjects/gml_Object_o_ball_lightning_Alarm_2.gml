var _radius = 2;
var i = -_radius;

while (i <= _radius)
{
    var j = -_radius;
    
    while (j <= _radius)
    {
        if (i == 0 && j == 0)
        {
        }
        else
        {
            var _x = x + (26 * i);
            var _y = y + (26 * j);
            
            if (!scr_pat_prototype(_x, _y, 0, 0))
            {
                with (instance_create_depth(_x, _y, -y - 12, o_ballighting_impact))
                    owner = other.id;
            }
        }
        
        j += 1;
    }
    
    i += 1;
}
