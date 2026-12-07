function ctr_CartPathCaravan() : ctr_CartPath() constructor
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
        
        return math_round((10 + ((pointsCount * 0.5) + (1 + (scr_caravanUpgradeCount(true) * 1) + (ds_list_size(global.caravanFollowersList) * 4))) + ((_roads + (_fields * 2) + (_forests * 4)) / pointsCount)) * modifierPrice);
    };
    
    type = 0;
    timeRoad = 2;
    timeField = 20;
    timeForest = 40;
}
