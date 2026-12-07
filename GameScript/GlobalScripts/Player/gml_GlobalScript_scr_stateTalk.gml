function scr_stateTalk(arg0)
{
    if (instance_exists(arg0))
    {
        var _target = arg0.dialog_npc_target;
        
        if (_target && instance_exists(_target) && state != "talk" && _target.state == "work")
        {
            state_kd = 60;
            scr_setside(_target);
            state = "talk";
            var _key = arg0.animation_speech_key;
            
            if (_key != "")
                scr_random_speech(_key, 100, id, true);
            
            with (_target)
            {
                if (arg0.change_target_state)
                {
                    state = "idle";
                    scr_update_FSM_NPC();
                    scr_setside(other.id);
                    state = "talk";
                    state_kd = 60;
                }
            }
        }
    }
}
