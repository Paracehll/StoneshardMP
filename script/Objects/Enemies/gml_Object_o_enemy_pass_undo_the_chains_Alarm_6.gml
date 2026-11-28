if (instance_exists(owner))
{
    var _id = -4;
    
    with (scr_enemy_create(owner.x, owner.y, 200, 0))
    {
        scr_enemy_registration();
        loadSelfBuffs(other.buff_list);
        HP = other.HP;
        scr_restore_hp(id, 0.33 * max_hp, scr_actionsLogGetName(other.id));
        scr_set_lt();
        scr_setside(other.owner.last_attacker);
        state = "attack";
        scr_stateAttackAbs(true);
        _id = id;
    }
    
    with (o_forceful_slam_mark)
    {
        if (target == other.owner)
        {
            target = _id;
            break;
        }
    }
    
    with (owner)
        instance_destroy_enemy_not_execute();
}
