head_sprite = -1;
event_inherited();

if (is_full_destroy)
{
    if (instance_exists(owner))
    {
        var _id = id;
        var _is_player = is_player(owner);
        
        with (o_enemy)
        {
            if (target == _id && (state == "attack" || state == "npc combat"))
            {
                target = owner;
                
                if (_is_player)
                {
                    scr_stateAttackLogic();
                    skip_turn = false;
                }
                else
                {
                    scr_stateNPCCombat();
                }
            }
        }
    }
}
