var _event_id = "";
var _event_npc = -4;
var _npc_target = -4;
var _time_period = o_time_controller.time_period;
var _target = -4;
var _target_rest = -4;
random_set_seed(seed);

with (o_NPC)
{
    if (!is_simple)
    {
        move_target = -4;
        time_period = _time_period;
    }
}

if (scr_caravanEventExists())
{
    _event_id = scr_caravanEventDataGet("id");
    _event_npc = __asset_get_index(scr_caravanEventDataGet("follower"));
    _npc_target = scr_caravanEventDataGet("npc_target");
}

if (_event_id != "")
{
    if (_npc_target)
    {
        with (_event_npc)
        {
            if (!instance_exists(_npc_target))
            {
                if (_npc_target == 3621)
                    _npc_target = 3740;
                else
                    break;
            }
            
            scr_npc_set_target(_npc_target);
            scr_caravanEventFollowerCheckActiveEvents(_npc_target, _event_id);
        }
    }
    
    var _additional_actor = scr_caravanEventGetAdditionalActor(_event_id);
    var _additional_npc, _additional_target;
    
    if (is_array(_additional_actor))
    {
        _additional_target = _additional_actor[0];
        _additional_npc = _additional_actor[1];
    }
    else
    {
        _additional_target = -4;
        _additional_npc = -4;
    }
    
    with (_additional_npc)
    {
        scr_caravanEventFollowerCheckActiveEvents(_additional_target, _event_id);
        scr_npc_set_target(_additional_target);
    }
}

with (o_verren_brynn)
{
    if (move_target == -4)
    {
        var _target_array = [9468, 1266, 3574, 7755];
        
        if (instance_exists(o_villagechicken))
            array_push(_target_array, 2746);
        
        _target = scr_npc_choose_target(_target_array);
        _target_rest = _target;
        scr_npc_set_target(_target, _target, _target_rest, _target_rest);
    }
}

with (o_npc_darrel_caravan)
{
    if (scr_caravanFollowerExists("o_npc_darrel_caravan"))
    {
        if (move_target == -4)
        {
            var _target_array = [9469, 9470, 9472, 9474, 9473];
            
            if (object_index != _event_npc)
                array_push(_target_array, 9477);
            
            _target = scr_npc_choose_target(_target_array);
            _target_rest = scr_npc_choose_target([9476, 3213]);
            
            if (_target_rest == -4)
                _target_rest = _target;
            else if (scr_npc_lines_caravan_check_location_nearby("Abbey"))
                _target = _target_rest;
            
            scr_npc_set_target(_target, _target, _target_rest, _target_rest);
        }
    }
}

with (o_npc_alda_caravan)
{
    if (scr_caravanFollowerExists("o_npc_alda_caravan"))
    {
        if (move_target == -4)
        {
            var _target_array = [1146, 3717, 6983, 2685, 3621, 186, 4640, 1250, 7457, 9460];
            _target = scr_npc_choose_target(_target_array);
            _target_rest = _target;
            scr_npc_set_target(_target, _target, _target_rest, _target_rest);
        }
    }
}

with (o_npc_leif_caravan)
{
    if (scr_caravanFollowerExists("o_npc_leif_caravan"))
    {
        if (move_target == -4)
        {
            var _target_array = [2064, 6603, 2414, 289, 6950, 1594, 3439, 2589];
            
            if (object_index != _event_npc)
                array_push(_target_array, 9404);
            
            _target = scr_npc_choose_target(_target_array);
            _target_rest = _target;
            scr_npc_set_target(_target, _target, _target_rest, _target_rest);
        }
    }
}

if (_event_id != "" && !_npc_target)
{
    with (_event_npc)
        scr_caravanEventFollowerCheckActiveEvents(move_target, _event_id);
}

randomize();
