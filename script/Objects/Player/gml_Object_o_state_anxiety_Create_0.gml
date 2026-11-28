event_inherited();
scr_states_atr("o_state_anxiety");
need_info = 0;
actionsLogType = "anxiety";
actionsLogDrop = false;
stage = 0;
save_counter = 0;
value = 0;
triggerMacro = "TrigHighHP";
stateMacro = "Anxiety";
stateMoraleSanity = "LowMoraleHighSanity";

anxietyChanceUpdate = function()
{
    var _fmb = stage * 3;
    _fmb = min(_fmb, 15);
    ds_map_set(data, "FMB", _fmb);
    var _hit = stage * -3;
    _hit = max(_hit, -15);
    ds_map_set(data, "Hit_Chance", _hit);
    var _miscast = save_counter * 6;
    _miscast = min(_miscast, 30);
    ds_map_set(data, "Miscast_Chance", _miscast);
};
