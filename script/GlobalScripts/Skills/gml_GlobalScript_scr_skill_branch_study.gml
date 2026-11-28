function scr_skill_branch_can_study(arg0)
{
    for (var i = 0; i < array_length(arg0); i++)
    {
        if (!is_string(arg0[i]))
        {
            with (arg0[i])
            {
                if (is_lock)
                    return true;
            }
        }
    }
    
    return false;
}

function scr_skill_branch_get_npc_line(arg0 = undefined)
{
    if (instance_is(self, 9661))
        arg0 = owner;
    
    var _story_text = "N/A";
    
    switch (arg0.object_index)
    {
        case o_npc_carpenter_osbrook:
            _story_text = "trainer_osbrook_carpenter";
            break;
        
        case o_npc_drunkard_osbrook:
            _story_text = "trainer_osbrook_drunkard";
            break;
        
        case o_npc_guard_sergeant:
            _story_text = "trainer_osbrook_sergeant";
            break;
        
        case o_npc_smith_osbrook:
            _story_text = "trainer_osbrook_smith";
            break;
        
        case o_npc_trapperA:
        case o_npc_trapperB:
            _story_text = "trainer_trapper";
            break;
        
        case o_npc_priest_mannshire:
            _story_text = "trainer_mannshire_priest";
            break;
        
        case o_npc_merchant_mannshire:
            _story_text = "trainer_mannshire_merchant";
            break;
        
        case o_npc_smith_mannshire:
            _story_text = "trainer_mannshire_smith";
            break;
        
        case o_npc_carpenter_mannshire:
            _story_text = "trainer_mannshire_carpenter";
            break;
        
        case o_npc_viceroy_mannshire:
            _story_text = "trainer_mannshire_emissar";
            break;
        
        case o_npc_guard_sergeant_mannshire:
            var _is_magistrate_armor = false;
            
            with (o_inv_armor)
            {
                with (children)
                {
                    if (idName == "Mail Magistrate")
                        _is_magistrate_armor = true;
                }
            }
            
            if (!_is_magistrate_armor)
                _story_text = "trainer_mannshire_sergeant1";
            else
                _story_text = "trainer_mannshire_sergeant2";
            
            break;
    }
    
    return _story_text;
}

function scr_skill_branch_study_answer(arg0)
{
    var _answer = [];
    
    if (__is_undefined(arg0))
        arg0 = owner.skill_branch_array;
    
    var _count = array_length(arg0);
    
    for (var i = 0; i < _count; i++)
    {
        var _skill = arg0[i];
        
        if (scr_skill_branch_can_study(_skill))
        {
            var _tier = "";
            
            switch (_skill)
            {
                case global.maces_tier1:
                    _tier = "learn_mace_t1";
                    break;
                
                case global.swords_tier1:
                    _tier = "learn_sword_t1";
                    break;
                
                case global.axes_tier1:
                    _tier = "learn_axe_t1";
                    break;
                
                case global.daggers_tier1:
                    _tier = "learn_dagger_t1";
                    break;
                
                case global.bows_tier1:
                    _tier = "learn_ranged_t1";
                    break;
                
                case global.polearms_tier1:
                    _tier = "learn_spear_t1";
                    break;
                
                case global.swords2h_tier1:
                    _tier = "learn_2hsword_t1";
                    break;
                
                case global.greataxes_tier1:
                    _tier = "learn_2haxe_t1";
                    break;
                
                case global.greatmaces_tier1:
                    _tier = "learn_2hmace_t1";
                    break;
                
                case global.shields_tier1:
                    _tier = "learn_shield_t1";
                    break;
                
                case global.staves_tier1:
                    _tier = "learn_staff_t1";
                    break;
                
                case global.athletics_tier1:
                    _tier = "learn_athletics_t1";
                    break;
                
                case global.combat_tier1:
                    _tier = "learn_combat_t1";
                    break;
                
                case global.dualwield_tier1:
                    _tier = "learn_dual_t1";
                    break;
                
                case global.pyromancy_tier1:
                    _tier = "learn_pyro_t1";
                    break;
                
                case global.geomancy_tier1:
                    _tier = "learn_geo_t1";
                    break;
            }
            
            array_push(_answer, _tier);
        }
    }
    
    return _answer;
}

function scr_skill_branch_study(arg0, arg1 = false)
{
    var j = 0;
    var _offsetLeft = (global.cameraWidth / 2) - 109;
    var _offsetTop = (global.cameraHeight / 2) - 140;
    var _size = array_length(arg0);
    
    for (var i = 0; i < _size; i++)
    {
        var _skill = -4;
        
        if (is_string(arg0[i]))
            continue;
        
        with (arg0[i])
        {
            if (is_enemy_skill)
                continue;
            
            _skill = id;
            break;
        }
        
        if (instance_exists(_skill) && _skill.is_lock)
        {
            with (arg0[i])
                is_lock = false;
            
            var _sprite = arg0[i].sprite_index;
            var _name = arg0[i].name;
            var _title = ds_list_find_value(global.other_hover, 23);
            var _delay = room_speed + (j * 10);
            
            with (scr_notificationCreate(_sprite, _title, _name, _delay, arg1))
            {
                var _px = (global.cameraWidth - sprite_width) / 2;
                var _py = ((global.cameraHeight / 2) - 140) + (j * (sprite_height + 2));
                scr_guiLayoutOffsetUpdate(id, _px, _py);
            }
            
            j++;
        }
    }
    
    with (o_skill_ico)
        event_user(1);
    
    audio_play_sound(snd_skill_book_use, 4, 0);
    
    if (j > 0)
        return true;
    
    return false;
}

function scr_skill_branch_study_dialogue(arg0 = -1)
{
    var _index = 0;
    var _skill_array = owner.skill_branch_array;
    var _skill_array_length = array_length(_skill_array);
    
    if (arg0 >= _skill_array_length)
        exit;
    
    if (arg0 == -1)
    {
        if (instance_number(o_contract_button) == 3)
            _index = o_dialogue.answer_number - 1;
        else if (!scr_skill_branch_can_study(_skill_array[_index]))
            _index = 1;
    }
    else
    {
        _index = arg0;
    }
    
    var _gold_amount = 250;
    var _success = false;
    
    while (_index < _skill_array_length)
    {
        var _skill = _skill_array[_index];
        
        if (scr_skill_branch_can_study(_skill) && scr_skill_branch_study(_skill))
        {
            _success = true;
            break;
        }
        
        _index++;
    }
    
    if (_success)
    {
        scr_gold_write_off(_gold_amount);
        scr_characterGoldSpend("spentDialogues", _gold_amount);
    }
}
