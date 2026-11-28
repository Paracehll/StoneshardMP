function ctr_SkillConnection(arg0, arg1, arg2) constructor
{
    static update = function()
    {
    };
    
    static draw = function(arg0, arg1)
    {
    };
    
    static addConnectedPoints = function()
    {
        for (var _i = 0; _i < argument_count; _i++)
            array_push(pointsArray, argument[_i]);
    };
    
    static addConnectedLines = function()
    {
        for (var _i = 0; _i < argument_count; _i++)
            array_push(linesArray, argument[_i]);
    };
    
    static checkConnected = function(arg0)
    {
        var _arrayLength = array_length(arg0);
        var _finished = false;
        
        if (_arrayLength)
        {
            for (var _i = 0; _i < _arrayLength; _i++)
            {
                var _partArray = arg0[_i];
                var _partArrayLength = array_length(_partArray);
                var _partFinished = true;
                
                for (var _j = 0; _j < _partArrayLength; _j++)
                {
                    with (_partArray[_j])
                    {
                        if (!active)
                        {
                            _partFinished = false;
                            break;
                        }
                    }
                }
                
                if (_partFinished)
                {
                    _finished = true;
                    break;
                }
            }
        }
        else
        {
            _finished = true;
        }
        
        return _finished;
    };
    
    offsetX = arg1;
    offsetY = arg2;
    active = false;
    pointsArray = [];
    linesArray = [];
}
