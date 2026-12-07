event_inherited();

if (spawn != 3781)
{
    var _skip_turn = false;
    
    with (o_player)
    {
        if (enemy_iteration <= ds_list_size(enemylist))
            _skip_turn = true;
    }
    
    with (scr_enemy_create(x, y, spawn, 0))
    {
        scr_agred(100);
        scr_enemy_registration();
        loadSelfBuffs(other.buff_list);
        is_cast_spell = _skip_turn;
    }
}

instance_destroy();
