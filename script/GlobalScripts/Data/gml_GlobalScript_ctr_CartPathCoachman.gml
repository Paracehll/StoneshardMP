function ctr_CartPathCoachman() : ctr_CartPath() constructor
{
    static getPrice = function()
    {
        var _roads = 0;
        var _forests = 0;
        var _fields = 0;
        
        for (var _i = 0; _i < pointsCount; _i++)
        {
            switch (getPointWeight(_i))
            {
                case 1:
                    _roads++;
                    break;
                
                case 12:
                    _fields++;
                    break;
                
                case 24:
                    _forests++;
                    break;
            }
        }
        
        return math_round(min(power(10 + _roads + _fields + _forests, min(0.8 + (0.01 * (_roads + _fields + _forests)), 1.15)), 500));
    };
    
    type = 1;
    timeRoad = 2;
    timeField = 20;
    timeForest = 40;
}
