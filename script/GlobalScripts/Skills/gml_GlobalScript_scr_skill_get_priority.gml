function scr_skill_get_priority(arg0)
{
    var _default_point = 25;
    var _points = _default_point;
    var _skill_cd = 0;
    var _target;
    
    switch (arg0)
    {
        case "Cleave":
            var _target_aoe_point = 25;
            _points += _target_aoe_point;
            break;
        
        case "Keeping_Distance":
            _points += scr_skill_branch_points("sword", true);
            
            if (HP < (max_hp * 0.3))
                _points += 25;
            
            if (HP < (max_hp * 0.6))
                _points += 25;
            
            var _coordinate = scr_get_back_tiles(id, target, 1);
            
            if (is_array(_coordinate) && scr_path_filter_simple(x, y, _coordinate[0], _coordinate[1], id, 3))
            {
                var _priority = scr_enemy_tile_priority(id, _coordinate[0], _coordinate[1]);
                
                if (_priority < 0)
                    _points -= 100;
            }
            
            break;
        
        case "Advance":
            var _cleave_cd = scr_get_value_Dmap("Cleave", "KD");
            
            if (!__is_undefined(_cleave_cd))
            {
                if (!_cleave_cd)
                    _points += 25;
            }
            
            var _distance = scr_tile_distance(id, target);
            _points += (_distance * 25);
            var _coordinate = scr_path_to_target_exist(target, id);
            
            if (is_array(_coordinate))
            {
                var _priority = scr_enemy_tile_priority(id, _coordinate[0], _coordinate[1]);
                
                if (_priority < 0)
                    _points -= 100;
            }
            
            break;
        
        case "Fencer_Stance":
            _points += scr_skill_branch_points("sword");
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 1)
                _points -= 200;
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Crippling_Lunge":
            var _distance = scr_tile_distance(id, target);
            _points += (_distance * 25);
            var _coordinate = scr_path_to_target_exist(target, id);
            
            if (is_array(_coordinate))
            {
                var _priority = scr_enemy_tile_priority(id, _coordinate[0], _coordinate[1]);
                
                if (_priority < 0)
                    _points -= 100;
            }
            
            break;
        
        case "Cut_Through":
            _points = 0;
            var _wound_stage = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    _points = 30;
                    
                    if (!is_player())
                        _points += (ArmorDurability * 0.5);
                }
            }
            
            _points += (scr_wound_count() * 25);
            break;
        
        case "Massacre":
            _points += scr_skill_branch_points("axe", true);
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 1)
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Execution":
            _points = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    var _wound_stage = scr_wound_count();
                    var _bleed = scr_instance_in_list(6043, buffs, 0);
                    _points = 15;
                    _points += (_wound_stage * 25);
                    _points += (25 * _bleed);
                }
            }
            
            break;
        
        case "Onslaught":
            _points = 0;
            
            with (target)
            {
                _points = 30;
                
                if (!scr_instance_exists_in_list(3362))
                {
                    if (Knockback_Resistance > 0)
                        _points -= (Knockback_Resistance * 0.25);
                    
                    if (scr_collision_behind_target(id, other.id))
                        _points += 50;
                }
            }
            
            break;
        
        case "Armor_Break":
            _points = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    _points = 25;
                    
                    if (!is_player())
                        _points += (ArmorDurability * 0.5);
                    
                    var _daze = scr_instance_exists_in_list(5920);
                    var _stun = scr_instance_exists_in_list(5918);
                    
                    if (_daze)
                        _points += (_daze.duration * 20);
                    
                    if (_stun)
                        _points += (_stun.duration * 50);
                }
            }
            
            break;
        
        case "Hammer_and_Anvil":
            _points += scr_skill_branch_points("mace", true);
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 1)
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Knockout":
            _points = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    _points = 25;
                    var _daze = scr_instance_exists_in_list(5920);
                    var _stun = scr_instance_exists_in_list(5918);
                    
                    if (_daze)
                        _points += (_daze.duration * 50);
                    
                    if (_stun)
                        _points += (_stun.duration * 100);
                }
            }
            
            break;
        
        case "Feint_Swing":
            var _target_stats = 0;
            _points += (0.5 * FMB);
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                    _target_stats = (0.5 * EVS) + (0.5 * PRR) + (0.5 * CTA);
                else
                    _points = 0;
            }
            
            _points += _target_stats;
            break;
        
        case "Steel_Feast":
            _points += scr_skill_branch_points("2hsword", true);
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 1)
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Heroic_Charge":
            var _distance = scr_tile_distance(id, target);
            _points += (_distance * 25);
            var _coordinate = scr_path_to_target_exist(target, id);
            
            if (is_array(_coordinate))
            {
                var _priority = scr_enemy_tile_priority(id, _coordinate[0], _coordinate[1]);
                
                if (_priority < 0)
                    _points -= 100;
            }
            
            break;
        
        case "Riposte":
            _points += scr_skill_branch_points("2hsword", false, 10);
            
            if (HP < (0.6 * max_hp))
                _points += 25;
            
            if (HP < (0.3 * max_hp))
                _points += 50;
            
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 1)
                _points -= 200;
            
            break;
        
        case "Arc_Cleave":
            if (scr_tile_distance(id, target) == 1)
                _points += 30;
            
            break;
        
        case "Double_Jab":
            break;
        
        case "Gaping_Wound":
            with (target)
            {
                if (!is_player())
                {
                    _points += (15 * scr_skills_enemy_cd_count(id, true));
                }
                else
                {
                    with (o_skill)
                    {
                        if (!scr_get_value_Dmap(skill, "KD"))
                            _points += 15;
                    }
                }
                
                if (!scr_instance_exists_in_list(6043))
                    _points -= 75;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 200;
            }
            
            break;
        
        case "Painful_Stabs":
            _points += scr_skill_branch_points("dagger", true);
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 1)
                _points -= 200;
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Deadly_Trick":
            _points = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    _points = 25;
                    
                    if (scr_enemy_tile_priority(other.id, x, y) < 0)
                        _points = 0;
                }
            }
            
            break;
        
        case "Coup_de_Grace":
            _points = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    var _wound_stage = 0;
                    var _wound = scr_instance_in_list(5965, buffs, 1);
                    _points = 25;
                    
                    if (is_array(_wound))
                    {
                        var _length = array_length(_wound);
                        
                        for (var i = 0; i < _length; i++)
                            _wound_stage += _wound[i].form;
                    }
                    
                    _points += (_wound_stage * 25);
                    var _bleed = scr_instance_in_list(6043, buffs, 0);
                    _points += (25 * _bleed);
                    _points += (((max_hp - HP) / (max_hp / 100)) * 0.5);
                }
            }
            
            break;
        
        case "Hail_of_Blows":
            if (MP < (max_mp * 0.8))
                _points += 10;
            
            if (scr_collision_behind_target())
                _points += 35;
            
            break;
        
        case "Step_Aside":
            if (instance_exists(target))
            {
                var _priority = scr_enemy_tile_priority(id, target.x, target.y);
                
                if (_priority < 0)
                    _points -= 100;
            }
            
            var _distance = scr_tile_distance(id, target);
            _points += (_distance * 25);
            break;
        
        case "Unwavering_Stance":
            _points += scr_skill_branch_points("staff", true);
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 1)
                _points -= 200;
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Peacemaker":
            if (HP < (max_hp * 0.5))
                _points += 10;
            
            _points += (scr_enemy_count_around() * 20);
            break;
        
        case "Taking_Aim":
            if (!reload)
            {
                if ((crossbowIsLoaded && isCrossbowmanEnemy) || !isCrossbowmanEnemy)
                {
                    if ((Hit_Chance - target.EVS) <= 70)
                        _points += 50;
                    
                    if (scr_tile_distance(id, target) <= 1)
                        _points -= 100;
                }
                else
                {
                    _points -= 200;
                }
            }
            else
            {
                _points -= 200;
            }
            
            break;
        
        case "Distracting_Shot":
            if (scr_tile_distance(id, target) <= 1)
                _points += 100;
            
            break;
        
        case "Long_Range_Shot":
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 1)
                _points += (10 * _distance);
            else
                _points = 0;
            
            break;
        
        case "Suppression":
            _points = 0;
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            else if (scr_tile_distance(id, target) == 1)
                _points -= 200;
            else if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            if (_points == 0)
                _points += scr_skill_branch_points("ranged", true);
            
            break;
        
        case "Pierce_Through_Missile":
            if (scr_tile_distance(id, target) > 1)
            {
                _points += 25;
                _points += scr_checking_allies_on_trajectory(target);
            }
            else
            {
                _points = 0;
            }
            
            break;
        
        case "Headshot":
            if (scr_tile_distance(id, target) > 1)
            {
                with (target)
                {
                    if (!scr_instance_exists_in_list(3362))
                        _points += (((max_hp - HP) / (max_hp / 100)) * 0.5);
                    else
                        _points = 0;
                }
            }
            else
            {
                _points = 0;
            }
            
            break;
        
        case "Hunters_Mark":
            if (scr_tile_distance(id, target) > 1)
            {
                _points += 50;
                
                with (target)
                {
                    if (scr_instance_exists_in_list(5910))
                        _points -= 200;
                    else if (scr_instance_exists_in_list(3362))
                        _points -= 200;
                }
            }
            else
            {
                _points = 0;
            }
            
            break;
        
        case "Raise_Shield":
            _points += -25;
            var _distance_validate = scr_tile_distance(id, target) == 1;
            var _range_damage_validate = last_range_damage < 3;
            
            if (_distance_validate)
            {
                _points += 50;
                
                with (target)
                {
                    if (HP < (max_hp * 0.15))
                        _points -= 100;
                }
            }
            
            if (!_distance_validate && !_range_damage_validate)
                _points -= 100;
            
            if (is_damage_taken)
                _points += 50;
            
            _points += (((max_hp - HP) / (max_hp / 100)) * 0.75);
            break;
        
        case "Ram":
            _points += 5;
            _points += -(target.Stun_Resistance * 0.25);
            break;
        
        case "Defensive_Stance":
            _points += -(target.Stun_Resistance * 0.25);
            _points += scr_skill_branch_points("shield", true);
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            if (scr_tile_distance(id, target) > 1)
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Breakthrough":
            _points += 5;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                    _points += -(Knockback_Resistance * 0.25);
                else
                    _points = 0;
            }
            
            break;
        
        case "Fire_Barrage":
            with (target)
            {
                if (scr_instance_exists_in_list(5912))
                    _points += 50;
            }
            
            break;
        
        case "Flame_Ring":
            _points += (scr_enemy_count_around() * 25);
            var _target_array = scr_enemy_find_ally_target(true, false, 1);
            
            for (var i = 0; i < array_length(_target_array); i++)
            {
                var _ally = _target_array[i];
                _points -= 15;
            }
            
            break;
        
        case "Flame_Wave":
            _points += 5;
            _points += scr_skill_branch_points("pyromancy", true, 10);
            
            with (target)
                _points += (((max_mp - MP) / (max_mp / 100)) * 0.2);
            
            var _target_array = scr_enemy_find_ally_target(true, false, 3);
            
            for (var i = 0; i < array_length(_target_array); i++)
            {
                var _ally = _target_array[i];
                _points -= 15;
            }
            
            break;
        
        case "Incineration":
            _points -= 25;
            var _fire = scr_instance_exists_in_list(5912, target.buffs);
            
            if (_fire)
            {
                _points += (20 * _fire.duration);
                _points += (scr_enemy_count_around() * 25);
            }
            
            with (o_unit)
            {
                if (scr_tile_distance(id, other.target) <= 1 && faction_key == other.faction_key)
                    _points -= 25;
            }
            
            break;
        
        case "Melting_Ray":
            _points -= 5;
            _points += (scr_enemy_count_around(3) * 25);
            _points += 20;
            
            if (scr_tile_distance(id, target) <= 2)
                _points -= 200;
            
            with (o_unit)
            {
                if (scr_tile_distance(id, other.target) <= 2 && faction_key == other.faction_key)
                    _points -= 15;
            }
            
            break;
        
        case "Magma_Rain":
            _points -= 25;
            _points += (scr_enemy_count_around(3, true) * 25);
            var _target_array = scr_enemy_find_ally_target(true, false);
            var _length = array_length(_target_array);
            
            for (var i = 0; i < _length; i++)
            {
                var _ally = _target_array[i];
                
                if (scr_tile_distance(_ally, target) <= 2)
                    _points -= 50;
            }
            
            if (scr_tile_distance(id, target) <= 2)
                _points -= 200;
            
            break;
        
        case "Inferno":
            _points -= 25;
            _points += (scr_enemy_count_around(5, true) * 25);
            var _target_array = scr_enemy_find_ally_target(true, false);
            
            for (var i = 0; i < array_length(_target_array); i++)
            {
                var _ally = _target_array[i];
                
                if (scr_tile_distance(_ally, target) <= 3)
                    _points -= 50;
            }
            
            if (scr_tile_distance(id, target) <= 3)
                _points -= 200;
            
            break;
        
        case "Seize_the_Initiative":
            _points += 50;
            
            if (isCrossbowmanEnemy && !crossbowIsLoaded)
                _points = 0;
            
            with (o_unit)
            {
                if (scr_tile_distance(id, other.id) <= VSN)
                {
                    if (scr_instance_exists_in_list(6093))
                    {
                        _points -= 200;
                        break;
                    }
                }
            }
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 200;
            }
            
            break;
        
        case "Offensive_Tactics":
            break;
        
        case "Defensive_Tactics":
            break;
        
        case "War_Cry":
            _points -= 15;
            _points += (scr_enemy_count_around(9) * 20);
            break;
        
        case "Finisher":
            break;
        
        case "Thirst_for_Battle":
            _points -= 20;
            _points += (((max_hp - HP) / (max_hp / 100)) * 0.5);
            break;
        
        case "Against_the_Odds":
            _points -= 25;
            
            if (HP < (max_hp * 0.25))
                _points += 100;
            
            break;
        
        case "Power_Kick":
            _points = 10;
            
            if (scr_collision_behind_target())
                _points += 50;
            
            var _passive_is_open = scr_passive_skill_is_open(6596);
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    if (_passive_is_open)
                    {
                        if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(6043) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(5930))
                            _points += 150;
                    }
                    
                    if (Knockback_Resistance > 0)
                        _points -= (Knockback_Resistance * 0.75);
                }
                else
                {
                    _points = 0;
                }
            }
            
            break;
        
        case "Sweep":
            _points -= 25;
            
            if (scr_tile_distance(id, target) == 1)
                _points += 25;
            
            _points += (scr_enemy_count_around(1) * 25);
            var _coordinate = scr_path_to_target_exist(target, id);
            
            if (is_array(_coordinate))
            {
                var _priority = scr_enemy_tile_priority(id, _coordinate[0], _coordinate[1]);
                
                if (_priority < 0)
                    _points -= 100;
            }
            
            break;
        
        case "Sudden_Strike":
            _points -= 15;
            _points += scr_skill_branch_points("athletic", true, 10);
            break;
        
        case "Charge_Ram":
            _points = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                    _points += (scr_tile_distance(other.id, id) * 15);
            }
            
            break;
        
        case "Dash":
            _points = 0;
            var _distance = scr_tile_distance(id, target);
            
            if (_distance <= 2)
            {
                _points -= 200;
            }
            else
            {
                var _enemy_count = scr_enemy_count_around(1);
                _points += (_enemy_count * 15);
                _points += (_distance * 20);
                var _range = scr_get_value_Dmap("Dash", "Base_Range");
                
                if (scr_passive_skill_is_open(6587, id))
                    _range++;
                
                scr_skill_set_value("Dash", "Range", max(2, _range - _enemy_count));
            }
            
            break;
        
        case "Elusiveness":
            _points -= 25;
            _points += (scr_enemy_count_around() * 10);
            
            if (is_damage_taken)
                _points += 20;
            
            _points += (((max_hp - HP) / (max_hp / 100)) * 0.75);
            break;
        
        case "Adrenaline_Rush":
            _points = 0;
            
            if (Pain > 25)
                _points += 25;
            
            _points += (((max_hp - HP) / (max_hp / 100)) * 0.5);
            _points += (((max_mp - MP) / (max_mp / 100)) * 0.5);
            _points += (scr_enemy_count_around(2) * 10);
            
            if (scr_tile_distance(id, target) > 1)
                _points -= 50;
            
            _points += scr_skill_branch_points("all", false, 5);
            break;
        
        case "Series_of_Strikes":
            _points = 30;
            break;
        
        case "Enough_For_Everyone":
            break;
        
        case "Deflect":
            _points = 0;
            _points += (scr_enemy_count_around() * 10);
            _points += (((max_hp - HP) / (max_hp / 100)) * 1);
            
            if (scr_tile_distance(id, target) > 1)
                _points -= 100;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 200;
            }
            
            break;
        
        case "Whirlwind":
            break;
        
        case "Honed_Moves":
            _points += scr_skill_branch_points("all", true, 5);
            
            if (scr_tile_distance(id, target) > 1)
                _points -= 200;
            
            if (!scr_instance_exists_in_list(6062))
                _points += 50;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Nail_Down":
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points = 0;
            }
            
            if (_points > 0)
            {
                var _distance = scr_tile_distance(id, target);
                
                if (_distance == 1)
                {
                    if (scr_collision_behind_target())
                        _points += 50;
                }
                else if (instance_exists(target) && scr_path_filter(x, y, target.x, target.y, true, _distance))
                {
                    _points += 25;
                    var _cd = scr_get_value_Dmap("Piercing_Lunge", "KD");
                    
                    if (!__is_undefined(_cd) && _cd)
                        _points += 25;
                }
            }
            
            break;
        
        case "Piercing_Lunge":
            _points += 25;
            var _cd = scr_get_value_Dmap("Nail_Down", "KD");
            
            if (!__is_undefined(_cd) && _cd && scr_instance_exists_in_list(5922, target.buffs))
                _points += 25;
            
            break;
        
        case "Regroup":
            _points = 0;
            _points += (scr_enemy_count_around(5) * 10);
            _points += scr_skill_branch_points("spear", false, 20);
            var _coordinate = scr_path_to_target_exist(target, id);
            
            if (is_array(_coordinate))
            {
                var _priority = scr_enemy_tile_priority(id, _coordinate[0], _coordinate[1]);
                
                if (_priority < 0)
                    _points -= 100;
            }
            
            if (!scr_near_cells_free(grid_x, grid_y, true, false))
                _points -= 100;
            
            break;
        
        case "Intransigence":
            _points = 0;
            _points += (scr_enemy_count_around(2, true) * 25);
            break;
        
        case "Pikemans_Stance":
            _points += scr_skill_branch_points("spear", true);
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            if (scr_tile_distance(id, target) > 1)
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Darkbolt":
            _points = 25;
            _points += scr_percent_mp(0.01);
            break;
        
        case "Flesh_Explosion":
            _points = -100;
            break;
        
        case "Dark_Blessing":
            _points = 50;
            
            if (HP < (max_hp * 0.3) && scr_tile_distance(id, target) == 1)
            {
                _points -= 50;
            }
            else
            {
                _target = scr_enemy_find_ally_target();
                
                with (_target)
                {
                    if (HP < (max_hp * 0.5))
                        _points += 10;
                    
                    if (HP < (max_hp * 0.25))
                        _points += 15;
                    
                    with (scr_instance_exists_in_list(6120))
                    {
                        if (stage < 3)
                            _points += 15;
                    }
                }
            }
            
            break;
        
        case "Dark_Ressurection":
            _points = 0;
            _target = scr_enemy_find_corpse("can_resurrect", "undead");
            
            if (_target)
                _points += 50;
            
            break;
        
        case "Final_Stand":
            _points = 0;
            _target = scr_enemy_find_corpse("can_resurrect", "undead", 15, 3863);
            
            if (_target)
                _points += 25;
            else
                skill_target = -4;
            
            break;
        
        case "Elder_Ritual_of_Resurrection":
            _points = 0;
            
            with (o_corpse)
            {
                if (!is_busy && typeID == "undead" && can_resurrect && !scr_pat_prototype(x, y, 0, 0) && scr_tile_distance(id, other.id) <= 6)
                    _points += 25;
            }
            
            break;
        
        case "Sign_of_Darkness":
            _points = 30;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points = 0;
            }
            
            break;
        
        case "Life_Leech":
            _points = 25;
            
            if (HP < (max_hp * 0.75))
                _points += 25;
            
            _points += ((max_hp - HP) / (max_hp / 100));
            break;
        
        case "Sacrificial_blood":
            _points = 25;
            
            if (MP < (max_mp * 0.8))
                _points += 15;
            
            var _target_array = scr_enemy_find_ally_target(true, false);
            
            for (var i = 0; i < array_length(_target_array); i++)
            {
                var _ally = _target_array[i];
                
                if (scr_tile_distance(_ally, target) <= 1)
                    _points += 25;
            }
            
            break;
        
        case "Vampire_Rune":
            _points = 30;
            
            if (scr_tile_distance(target, id) == 1)
                _points -= 30;
            
            break;
        
        case "Mark_of_the_Feast":
            var _target_array = scr_enemy_find_ally_target(true, false);
            
            for (var i = 0; i < array_length(_target_array); i++)
            {
                var _ally = _target_array[i];
                
                if (scr_tile_distance(_ally, target) <= 1)
                    _points += 25;
            }
            
            break;
        
        case "Blood_Vow":
            break;
        
        case "Summon_Blood_Golem":
            _points = 0;
            var side = scr_tile_around_target(id, 2);
            
            if (array_length(side))
            {
                var _point_x = x + side[0];
                var _point_y = y + side[1];
                
                if (!scr_pat_prototype(_point_x, _point_y, 0, 0))
                    _points = 50;
            }
            
            break;
        
        case "Curse":
            _points = 30;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points = 0;
                else if (scr_instance_exists_in_list(5929))
                    _points += 25;
            }
            
            if (HP < (0.3 * max_hp))
                _points -= 25;
            
            break;
        
        case "Curse_of_Weakness":
            _points = 30;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points = 0;
                else if (is_player())
                    _points += scr_atr("Pain");
                else
                    _points += Pain;
            }
            
            if (HP < (0.3 * max_hp))
                _points -= 25;
            
            break;
        
        case "Bloodletting":
            _points = 50;
            _points -= (target.Bleeding_Resistance * 0.5);
            break;
        
        case "Crimson_Banner":
            _points = 25;
            break;
        
        case "Necrophagy":
            _points = 0;
            
            if (HP < (max_hp * 0.75))
                _points += 25;
            
            _target = scr_enemy_find_corpse("blood_ext", "", VSN, -4, true);
            
            if (!_target)
                _points -= 200;
            
            break;
        
        case "Cannibalistic_Craze":
            _points = 0;
            
            if (HP < (max_hp * 0.75))
                _points += 25;
            
            _target = scr_enemy_find_corpse("blood_ext");
            
            if (!_target)
                _points -= 200;
            else if (scr_pat_prototype(_target.x, _target.y, 0, 0))
                _points -= 200;
            
            break;
        
        case "Lacerate":
            _points = 25;
            break;
        
        case "Vampiric_Blood":
            _points = 0;
            
            if (HP < (max_hp * 0.85))
                _points = 50;
            
            break;
        
        case "Willing_Sacrifice":
            _points = 0;
            
            if (HP > (max_hp * 0.1))
                _points += 50;
            
            if (!is_damage_taken)
                _points -= 200;
            
            break;
        
        case "Chain_Strike":
            _points = 25;
            
            if (scr_collision_behind_target())
                _points += 50;
            
            if (scr_instance_exists_in_list(5918, target.buffs))
                _points -= 100;
            
            break;
        
        case "Scream_of_Doom":
            _points = 25;
            break;
        
        case "Lash_Blessing":
            _points = 25;
            
            if (scr_enemy_find_ally_target())
            {
                if (skill_target.HP < (skill_target.max_hp * 0.3) || scr_instance_exists_in_list(6107, skill_target.buffs))
                    _points -= 200;
            }
            
            break;
        
        case "Death_Touch":
            _points = 0;
            var _target_array = scr_enemy_find_ally_target(true, false);
            var _size = array_length(_target_array);
            
            if (_size == 0)
                _points += 25;
            
            for (var i = 0; i < _size; i++)
            {
                var _ally = _target_array[i];
                
                if (_ally.HP < (_ally.max_hp * 0.95))
                    _points += 25;
            }
            
            break;
        
        case "Soul_Sacrifice":
            _points = 0;
            var _target_array = scr_enemy_find_ally_target(true, false);
            var _size = array_length(_target_array);
            
            for (var i = 0; i < _size; i++)
            {
                var _ally = _target_array[i];
                
                if (_ally.HP < (_ally.max_hp * 0.2) && scr_tile_distance(_ally, target) == 1 && !scr_instance_exists_in_list(5944, _ally.buffs))
                {
                    _points += 100;
                    skill_target = _ally;
                }
            }
            
            break;
        
        case "Sigil_Of_Binding":
            _points = 0;
            
            if (!scr_instance_exists_in_list(6128))
            {
                var _target_array = scr_enemy_find_ally_target(true, false);
                var _size = array_length(_target_array);
                
                if (_size > 0)
                {
                    skill_target = _target_array[irandom(_size - 1)];
                    
                    for (var i = 0; i < _size; i++)
                    {
                        var _ally = _target_array[i];
                        
                        if (scr_tile_distance(_ally, target) == 1)
                        {
                            skill_target = _ally;
                            _points += 50;
                        }
                    }
                    
                    if (scr_tile_distance(id, target) == 1)
                        _points += 50;
                    
                    with (skill_target)
                    {
                        if (object_index == other.object_index)
                            _points = 0;
                        else if (scr_instance_exists_in_list(6128))
                            _points = 0;
                        else if (HP < (max_hp * 0.3))
                            _points = 0;
                    }
                    
                    if (HP < (max_hp * 0.25))
                        _points -= 100;
                }
            }
            
            break;
        
        case "Grab_Em":
            _points = 25;
            break;
        
        case "Loud_Barking":
            _points = 30;
            
            if (scr_tile_distance(id, target) == 1)
                _points = -200;
            
            break;
        
        case "Sic_Em":
            _points = 0;
            
            if (scr_instance_exists_in_list(5946, target.buffs))
            {
                _points = -200;
            }
            else
            {
                with (o_bandit_dog_parent)
                {
                    if (scr_tile_distance(id, other.target) <= 3 && faction_key == "Brigand")
                    {
                        _points += 50;
                        break;
                    }
                }
            }
            
            if (HP < (0.3 * max_hp))
                _points -= 100;
            
            break;
        
        case "Net_Throw":
            _points = 30;
            
            with (target)
            {
                if ((scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5928)) || scr_instance_exists_in_list(5926))
                    _points -= 100;
                
                if (typeID == "spawner")
                    _points -= 100;
            }
            
            break;
        
        case "Dissipation":
            _points = 0;
            
            if (HP < (0.5 * max_hp))
                _points += 30;
            
            break;
        
        case "Grave_Cold":
            _points = 25;
            break;
        
        case "Bone_Throw":
            _points = 25;
            
            if (scr_tile_distance(id, target) == 1)
                _points = -100;
            
            break;
        
        case "Corpse_Devourment":
            _points = 0;
            _target = scr_enemy_find_corpse("can_resurrect");
            
            if (!_target)
                _points -= 200;
            else if (HP < (max_hp * 0.85))
                _points = 100;
            
            break;
        
        case "Swipe":
            _points = 0;
            
            if (scr_tile_distance(id, target) == 1)
                _points = 30;
            
            if (scr_instance_exists_in_list(2928))
                _points = 0;
            
            break;
        
        case "Backwards_Dash":
            if (scr_chance_value(33) && scr_tile_distance(id, target) < 2)
            {
                _points += 50;
                jumpCoordsArray = scr_get_back_tiles(id, target, 2);
                
                if (is_array(jumpCoordsArray))
                {
                    if (jumpCoordsArray[0] == x && jumpCoordsArray[1] == y)
                        _points = 0;
                    else if (jumpCoordsArray[1] > 754)
                        _points = 0;
                }
                else
                {
                    _points = 0;
                }
            }
            
            break;
        
        case "Bestial_Charge":
            _points = 30;
            var _tile_inst = scr_bresenhams_line_get_collision(id, target);
            
            if (_tile_inst == 1)
            {
                _points -= 200;
            }
            else if (instance_exists(_tile_inst))
            {
                if (!object_is_ancestor(_tile_inst.object_index, o_unit))
                    _points -= 200;
            }
            
            break;
        
        case "Phantom_Bats":
            _points = 30;
            
            if (scr_tile_distance(id, target) == 1)
                _points -= 200;
            
            break;
        
        case "Troll_Clout":
            _points = 0;
            
            if (scr_tile_distance_min(target, id) <= 1)
                _points = 30;
            
            break;
        
        case "Shockwave":
            _points = 30;
            break;
        
        case "Troll_Regeneration":
            var _debuff_count = 0;
            var _debuff_duration = 0;
            var _id = id;
            
            with (o_debuff)
            {
                if (object_index != o_db_wet && object_index != o_db_soaked_alco)
                {
                    if (target == _id)
                    {
                        _debuff_count++;
                        _debuff_duration += duration;
                    }
                }
            }
            
            _points = 0;
            
            if ((HP < (max_hp * 0.75) || _debuff_count >= 3 || _debuff_duration >= 20) && target.HP > (target.max_hp * 0.1) && scr_tile_distance_min(target, id) >= 2)
                _points = 30;
            
            break;
        
        case "Deafening_Roar":
            _points = 0;
            var _distance = scr_tile_distance_min(target, id);
            
            if (_distance >= 2 && _distance <= 6)
                _points += 30;
            
            break;
        
        case "Rock_Toss":
            _points = 0;
            var _distance = scr_tile_distance_min(target, id);
            
            if (_distance >= 3 && _distance <= VSN)
                _points = 30;
            
            break;
        
        case "Mighty_Swing":
            if (scr_tile_distance(id, target) > 1)
                _points -= 200;
            else if (!scr_instance_exists_in_list(6084))
                _points += scr_skill_branch_points("all", true, 35);
            
            if (scr_instance_exists_in_list(6084))
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 200;
            }
            
            break;
        
        case "Unstoppable_Force":
            if (scr_instance_exists_in_list(6084))
                _points += 25;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    _points -= (0.25 * Knockback_Resistance);
                    
                    if (scr_collision_behind_target(id, other.id))
                        _points += 25;
                }
                else
                {
                    _points = 0;
                }
            }
            
            break;
        
        case "Skull_Crusher":
            if (scr_instance_exists_in_list(6084))
                _points += 25;
            
            _points += (25 * scr_tile_distance(id, target));
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points = 0;
            }
            
            break;
        
        case "Mayhem":
            _points = 25;
            _points += scr_skill_branch_points("2hmace", true);
            
            if (scr_instance_exists_in_list(6062) || scr_instance_exists_in_list(6084))
                _points -= 200;
            
            if (scr_tile_distance(id, target) > 1)
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Forceful_Slam":
            if (scr_instance_exists_in_list(6084))
                _points += 25;
            
            _points += (25 * scr_tile_distance(id, target));
            var _dur = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    var _daze = scr_instance_exists_in_list(5920);
                    var _stun = scr_instance_exists_in_list(5918);
                    var _immob = scr_instance_exists_in_list(5922);
                    
                    if (_daze)
                        _dur += (_daze.duration * 20);
                    
                    if (_stun)
                        _dur += (_stun.duration * 50);
                    
                    if (_immob)
                        _dur += (_immob.duration * 50);
                }
                else
                {
                    _points = 0;
                }
            }
            
            _points += _dur;
            break;
        
        case "Wide_Cut":
            _points = 0;
            
            if (instance_exists(target) && scr_can_interract_path(target, id, scr_get_value_Dmap("Wide_Cut", "Range")))
                _points = 75;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points = 0;
            }
            
            break;
        
        case "Dismember":
            var _wound_stage = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    var _wound = scr_instance_in_list(5965, buffs, 1);
                    
                    if (is_array(_wound))
                    {
                        var _length = array_length(_wound);
                        
                        for (var i = 0; i < _length; i++)
                            _wound_stage += _wound[i].form;
                    }
                }
                else
                {
                    _points = 0;
                }
            }
            
            _points += (_wound_stage * 25);
            break;
        
        case "Reign_in_Blood":
            _points = 10;
            var _wound_stage = 0;
            var _hp = 0;
            
            with (target)
            {
                if (!scr_instance_exists_in_list(3362))
                {
                    var _wound = scr_instance_in_list(5965, buffs, 1);
                    
                    if (is_array(_wound))
                    {
                        var _length = array_length(_wound);
                        
                        for (var i = 0; i < _length; i++)
                            _wound_stage += _wound[i].form;
                    }
                    
                    _hp = (max_hp - HP) / (max_hp * 0.2);
                }
                else
                {
                    _points = 0;
                }
            }
            
            _points += (_wound_stage * 25);
            _points += (_hp * 25);
            _skill_cd = 0;
            
            if (is_player(target))
            {
                with (o_skill)
                {
                    if (scr_get_value_Dmap(skill, "KD"))
                        _skill_cd += 15;
                }
            }
            else
            {
                with (target)
                    _skill_cd += (15 * scr_skills_enemy_cd_count());
            }
            
            _points += _skill_cd;
            break;
        
        case "Rampage":
            _points += scr_skill_branch_points("2haxe", true);
            
            if (scr_instance_exists_in_list(6062))
                _points -= 200;
            
            if (scr_tile_distance(id, target) > 1)
                _points -= 200;
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Killing_Swing":
            _points += 25;
            var _array = scr_enemy_find_ally_target(true, false);
            var _size = array_length(_array);
            _points -= (_size * 20);
            
            with (target)
                _points += scr_instance_in_list(5965, buffs, 2);
            
            break;
        
        case "Web_Spit":
            _points = 15 * scr_tile_distance(id, target);
            
            if (scr_instance_exists_in_list(9611, target.buffs))
                _points = -100;
            
            break;
        
        case "Murkwalk":
            _points = 0;
            
            if (!ds_list_empty(lock_turn))
                break;
            
            var _distance = scr_tile_distance(id, target);
            
            if (_distance <= 1)
            {
                if (target.HP < (target.max_hp * 0.35))
                    _points -= 50;
            }
            else if (HP > (max_hp * 0.4))
            {
                _points += (15 * _distance);
            }
            
            _points += scr_percent_hp(0.01);
            _skill_cd = scr_skills_enemy_cd_count();
            _points += (_skill_cd * 10);
            
            if (scr_instance_exists_in_list(1243))
                _points = -100;
            
            break;
        
        case "Rapid_Flight":
            _points = scr_tile_distance(id, target) * 10;
            break;
        
        case "Tentacle_Arm":
            _points = 25;
            _target = -4;
            var _id = id;
            
            with (o_proselyte_anmarrak_tentacle)
            {
                if (owner == _id)
                {
                    _target = id;
                    break;
                }
            }
            
            if (_target)
            {
                if (_target.HP > (_target.max_hp * 0.2))
                    _points -= 25;
                
                if (scr_tile_distance(_target, _target.target) > 1)
                    _points += 50;
            }
            
            break;
        
        case "Fling_Away":
            _points = 25;
            
            if (scr_tile_distance(id, target) == 1)
                _points = 150;
            
            if (HP < (max_hp * 0.4))
                _points += 50;
            
            if (scr_instance_exists_in_list(2928))
                _points = 0;
            
            break;
        
        case "Wormrot":
            _points = 0;
            _target = scr_enemy_find_corpse("can_resurrect");
            
            if (!_target)
                _points -= 200;
            else if (_target.size == "small" || _target.size == "tiny")
                _points = 25;
            else if (_target.size == "medium")
                _points = 50;
            else
                _points = 100;
            
            break;
        
        case "For_Whom_the_Bell_Tolls":
            _points = 25;
            var _array = scr_enemy_find_ally_target(true, false, 9);
            
            for (var i = 0; i < array_length(_array); i++)
            {
                if (_array[i].state == "idle")
                    _points += 50;
            }
            
            if (scr_tile_distance(id, target) <= 1)
                _points -= 25;
            
            break;
        
        case "Unholy_Anthems":
            _points = 0;
            var _id = id;
            
            if (scr_tile_distance(id, target) <= 1)
                _points -= 25;
            
            with (o_proselyte)
            {
                if (id != _id && scr_tile_distance(id, _id) <= 9)
                    _points += 25;
            }
            
            break;
        
        case "Tremor_Strike":
            _points = 25;
            var _id = id;
            
            with (o_unit)
            {
                if (id != _id && scr_tile_distance(id, _id) <= 2)
                    _points += 50;
            }
            
            break;
        
        case "Tremor_Strike_Troll":
            _points = 25;
            var _id = id;
            
            with (o_unit)
            {
                if (id != _id && scr_tile_distance(id, _id) <= 3)
                    _points += 50;
            }
            
            break;
        
        case "Tongue_Pull":
            _points = 0;
            var _distance = scr_tile_distance(id, target);
            _points += (_distance * 25);
            
            if (_distance == 1)
                _points = 0;
            
            break;
        
        case "Tongue_Push":
            _points = 0;
            var _distance = scr_tile_distance(id, target);
            _points += (_distance * 25);
            
            if (instance_exists(target))
            {
                if (target.HP < (target.max_hp * 0.35))
                    _points -= 100;
            }
            
            var side = scr_side_point_target(x div 26, y div 26, target.x div 26, target.y div 26);
            var point_x, point_y;
            
            with (target)
            {
                point_x = x - side[0];
                point_y = y - side[1];
            }
            
            if (scr_pat_prototype(point_x, point_y, 0, 0))
            {
                with (target)
                {
                    point_x = x + side[0];
                    point_y = y + side[1];
                }
                
                var _coord = scr_enemy_priority_grid_get_coordinate(point_x, point_y);
                
                if (is_array(_coord))
                    _points += 100;
            }
            
            var _count = 0;
            
            with (target)
            {
                _count += scr_instance_in_list(6043, buffs, 0);
                _count += scr_instance_in_list(5969, buffs, 0);
            }
            
            _points -= (_count * 20);
            break;
        
        case "Tongue_Leech":
            _points = 20;
            
            if (HP < (max_hp * 0.5))
                _points += 25;
            
            break;
        
        case "Embrace_the_Murk":
            _points = 0;
            
            if (!ds_list_empty(lock_turn))
                break;
            
            if (scr_tile_distance(id, target) <= 1 && target.HP < (target.max_hp * 0.35))
                _points -= 50;
            
            _points += scr_percent_hp(0.01);
            break;
        
        case "Murk_Strike":
            _points = 0;
            var _murk = scr_instance_exists_in_list(1243);
            
            if (_murk)
            {
                if (_murk.stage < choose(3, 4, 5))
                    _points -= 100;
                else
                    _points += (_murk.stage * 10);
                
                var _distance = scr_tile_distance(target, id);
                _points += (_distance * 10);
            }
            
            break;
        
        case "Blood_Spit":
            _points = 0;
            var _distance = scr_tile_distance(target, id);
            _points += (_distance * 20);
            
            if (HP < (max_hp * 0.15))
                _points -= 200;
            
            if (_distance == 1)
                _points = -100;
            
            break;
        
        case "Blister_Burst":
            _points = 0;
            var _distance = scr_tile_distance(target, id);
            _points += (_distance * 20);
            
            if (HP < (max_hp * 0.15))
                _points -= 200;
            
            break;
        
        case "Summon_the_Worm":
            _points = 0;
            
            if (HP < (max_hp * 0.15))
                _points = -200;
            
            if (instance_number(o_proselyte_worm) < 3)
                _points += 25;
            
            var _tile_array = scr_tile_around_target(target, 1);
            
            if (!array_length(_tile_array))
                _points = -200;
            
            break;
        
        case "Howl":
            _points = 0;
            var _id = id;
            
            with (o_wolf)
            {
                _skill_cd = 0;
                
                if (id != _id && scr_tile_distance(id, _id) <= _id.VSN)
                {
                    if (state != "attack" && state != "npc combat")
                    {
                        _points = 100;
                        break;
                    }
                    
                    _skill_cd += (15 * scr_skills_enemy_cd_count());
                    _points += _skill_cd;
                }
            }
            
            break;
        
        case "Deadly_Tail":
            _points = 0;
            
            if (scr_tile_distance_min(target, id) <= 1)
                _points = 50;
            
            break;
        
        case "Primal_Aether":
            _points = 0;
            
            if (instance_exists(target))
            {
                if (scr_instance_exists_in_list(5922, target.buffs) || scr_instance_exists_in_list(5925, target.buffs) || scr_instance_exists_in_list(5918, target.buffs))
                    _points = 200;
            }
            
            _points += (10 * scr_skills_enemy_cd_count(id, true));
            break;
        
        case "Vengeance_of_the_Dead":
            _points = 60;
            
            if (instance_exists(target))
            {
                if (scr_instance_exists_in_list(5922, target.buffs) || scr_instance_exists_in_list(5925, target.buffs) || scr_instance_exists_in_list(5918, target.buffs))
                    _points += 200;
            }
            
            break;
        
        case "Animated_Servant":
            _points = 80;
            
            if (scr_tile_distance_min(target, id) == 1)
                _points = 0;
            
            if (instance_number(o_skeleton_manticore) >= 4)
                _points = 0;
            
            break;
        
        case "Bone_Fires":
            _points = 0;
            
            if (!instance_exists(o_skeleton_manticore))
            {
                _points = 0;
            }
            else
            {
                var _count = 0;
                var _count_nearest = 0;
                
                with (o_skeleton_manticore)
                {
                    _count++;
                    
                    if (scr_tile_distance(id, 5376) == 1)
                        _count_nearest++;
                }
                
                if (_count_nearest >= 2)
                    _points += 100;
            }
            
            break;
        
        case "Lion_Charge":
            _points = 0;
            
            if (scr_tile_distance(id, target) > 2)
                _points = scr_tile_distance_min(target, id) * 15;
            
            var _back_points = 0;
            
            if (scr_get_value_Dmap("Primal_Aether", "KD") == 0)
                _back_points += 20;
            
            if (scr_get_value_Dmap("Vengeance_of_the_Dead", "KD") == 0)
                _back_points += 20;
            
            if (scr_get_value_Dmap("Animated_Servant", "KD") == 0)
                _back_points += 40;
            
            if (!ds_list_empty(lock_spells))
                _back_points = 0;
            
            if (_back_points > _points)
            {
                _points = _back_points;
                jumpCoordsArray = scr_get_back_tiles(id, target, 6);
                
                if (!is_array(jumpCoordsArray) || (jumpCoordsArray[0] == x && jumpCoordsArray[1] == y))
                    jumpCoordsArray = scr_get_back_tiles(id, target, 6, true);
            }
            else
            {
                var _jump = scr_tile_around_target(target, 2, 1, true, false, false, true);
                
                if (array_length(_jump))
                    jumpCoordsArray = [target.x + _jump[0], target.y + _jump[1]];
            }
            
            if (is_array(jumpCoordsArray))
            {
                if (jumpCoordsArray[0] == x && jumpCoordsArray[1] == y)
                {
                    _points = 0;
                }
                else if (jumpCoordsArray[1] > 860)
                {
                    _points = 0;
                }
                else
                {
                    var _placelist = placelist;
                    var _grid_x = jumpCoordsArray[0] div 26;
                    var _grid_y = jumpCoordsArray[1] div 26;
                    var _count = array_length(placelist);
                    
                    with (o_controller)
                    {
                        for (var i = 0; i < _count; i += 2)
                        {
                            if (astar_get_cell(newgrid, _placelist[i] + _grid_x, _placelist[i + 1] + _grid_y) == -1)
                            {
                                _points = -100;
                                break;
                            }
                        }
                    }
                }
            }
            else
            {
                _points = 0;
            }
            
            break;
        
        case "Seal_of_Cleansing":
            _points = 0;
            var _buff_count = 0;
            var _debuff_count = 0;
            var _target_points = 0;
            
            with (target)
            {
                _buff_count += scr_instance_in_list(6052, buffs, 0);
                _buff_count += scr_instance_in_list(6051, buffs, 0);
                _debuff_count += scr_instance_in_list(5904, buffs, 0);
                _debuff_count += scr_instance_in_list(5903, buffs, 0);
                _debuff_count += scr_instance_in_list(5907, buffs, 0);
                
                if (scr_instance_exists_in_list(3045))
                    _target_points -= 75;
                
                if (scr_instance_exists_in_list(3362))
                    _target_points += 200;
                
                if (scr_tile_distance(id, 5473) == 1)
                    _target_points += 200;
            }
            
            _target_points += ((30 * _buff_count) - (_debuff_count * 15));
            _points += (scr_instance_in_list(5904, buffs, 0) * 25);
            _points += (scr_instance_in_list(5903, buffs, 0) * 25);
            _points -= (scr_instance_in_list(6051, buffs, 0) * 30);
            _points -= (scr_instance_in_list(6052, buffs, 0) * 30);
            _points -= (scr_instance_in_list(6055, buffs, 0) * 30);
            
            with (o_mark_spell_damage)
            {
                if (scr_tile_distance(id, other.id) <= 1)
                    _points += 5;
            }
            
            if (_target_points >= _points)
                _points = _target_points;
            else
                skill_target = id;
            
            break;
        
        case "Seal_of_Reflection":
            _points = 0;
            
            if (scr_tile_distance(id, target) == 1)
                _points += 50;
            
            if (is_damage_taken)
                _points += 50;
            
            _points += (((max_hp - HP) / (max_hp / 100)) * 0.75);
            
            with (target)
            {
                if (HP < (max_hp * 0.15) && scr_tile_distance(id, other.id) == 1)
                    _points -= 200;
            }
            
            break;
        
        case "Seal_of_Shackles":
            _points = 20;
            
            if (is_player(target))
            {
                with (o_skill_ico)
                {
                    if (is_open)
                        _points += scr_skill_branch_points("all", false, 10);
                }
            }
            else
            {
                with (target)
                    _points += scr_skill_branch_points("all", false, 10);
            }
            
            with (target)
            {
                if (HP < (max_hp * 0.15) && scr_tile_distance(id, other.id) == 1)
                    _points -= 200;
                else if (scr_instance_exists_in_list(3362))
                    _points -= 200;
            }
            
            break;
        
        case "Seal_of_Power":
            _points = 0;
            
            if (!scr_instance_exists_in_list(7518))
            {
                _points = scr_skill_branch_points("all", true, 25) - 25;
                
                if (HP < (max_hp * 0.3))
                    _points -= 200;
                
                with (target)
                {
                    if (HP < (max_hp * 0.15) && scr_tile_distance(id, other.id) == 1)
                        _points -= 200;
                }
            }
            
            break;
        
        case "Runic_Boulder":
            _points = 50;
            
            if (MP < (max_mp * 0.4))
                _points = -50;
            
            if (HP < (max_hp * 0.35) && scr_tile_distance(id, target) == 1)
            {
                _points = -100;
            }
            else if (instance_exists(target))
            {
                with (target)
                {
                    if (scr_instance_exists_in_list(3362))
                        _points = 0;
                }
                
                if (_points > 0)
                {
                    jumpCoordsArray = scr_tile_around_target(target, 1);
                    
                    if (array_length(jumpCoordsArray) == 0)
                        _points = -100;
                }
            }
            
            break;
        
        case "Stone_Armor":
            _points = 0;
            
            if (scr_tile_distance(id, target) == 1)
                _points += 100;
            
            if (HP < (max_hp * 0.5))
                _points += 50;
            
            with (o_runic_boulder)
                _points += 10;
            
            break;
        
        case "Stone_Spikes":
            if (!scr_find_boulder())
            {
                _points = -100;
            }
            else
            {
                var _min_distance = 1000;
                _target = -4;
                
                with (o_runic_boulder)
                {
                    var _distance = scr_tile_distance(id, other.target);
                    
                    if (_distance < _min_distance)
                    {
                        _min_distance = _distance;
                        _target = id;
                    }
                }
                
                skill_target = _target;
                _points = 0;
                
                with (skill_target)
                    combat_array = other.combat_array;
                
                _points += (scr_enemy_count_around(1, false, false, false, skill_target) * 25);
                var _target_array = scr_enemy_find_ally_target(true, false);
                
                for (var i = 0; i < array_length(_target_array); i++)
                {
                    var _ally = _target_array[i];
                    
                    if (scr_tile_distance(_ally, target) <= 1)
                        _points -= 50;
                }
                
                if (scr_tile_distance(id, skill_target) == 1)
                    _points -= 25;
                
                var side = scr_side_point_target(x div 26, y div 26, target.x div 26, target.y div 26);
                var point_x, point_y;
                
                with (target)
                {
                    point_x = x - side[0];
                    point_y = y - side[1];
                }
                
                if (scr_pat_prototype(point_x, point_y, 0, 0) && scr_tile_distance(target, skill_target) == 1)
                    _points += 25;
            }
            
            break;
        
        case "Boulder_Toss":
            if (!scr_find_boulder())
            {
                _points = -100;
            }
            else
            {
                with (target)
                {
                    if (scr_instance_exists_in_list(3362))
                        _points = 0;
                }
                
                if (_points > 0)
                {
                    var _min_distance = 1000;
                    _target = -4;
                    
                    with (o_runic_boulder)
                    {
                        _distance = scr_tile_distance(id, other.id);
                        
                        if (_distance < _min_distance)
                        {
                            _min_distance = _distance;
                            _target = id;
                        }
                    }
                    
                    skill_target = _target;
                    _points = 25;
                    var _distance = scr_tile_distance(id, target);
                    
                    if (_distance > 5)
                    {
                        _points = 0;
                        break;
                    }
                    
                    _points += (_distance * 15);
                    var side = scr_side_point_target(x div 26, y div 26, target.x div 26, target.y div 26);
                    var point_x, point_y;
                    
                    with (target)
                    {
                        point_x = x - side[0];
                        point_y = y - side[1];
                    }
                    
                    if (scr_pat_prototype(point_x, point_y, 0, 0))
                        _points += 25;
                }
            }
            
            break;
        
        case "Discharge":
            _points = 25;
            
            if (instance_exists(target))
            {
                var _resonance = scr_instance_exists_in_list(4934, target.buffs);
                var _impulse = scr_instance_exists_in_list(9587, target.buffs);
                
                if (!_resonance && !_impulse)
                    _points += 25;
                else if (_resonance)
                    _points -= (_resonance.duration * 5);
                else if (_impulse)
                    _points -= (_impulse.duration * 5);
                
                _points += scr_skill_branch_points("electromancy", false, 25);
            }
            
            break;
        
        case "Impulse":
            _points = 0;
            _points += (scr_enemy_count_around(1, false) * 30);
            var _target_array = scr_enemy_find_ally_target(true, false);
            
            for (var i = 0; i < array_length(_target_array); i++)
            {
                var _ally = _target_array[i];
                
                if (scr_tile_distance(_ally, target) <= 1)
                    _points -= 15;
            }
            
            break;
        
        case "Short_Circuit":
            _points = 0;
            var _resonance = scr_instance_exists_in_list(4934, target.buffs);
            var _impulse = scr_instance_exists_in_list(9587, target.buffs);
            
            if (_resonance || _impulse)
                _points += 30;
            
            break;
        
        case "Chain_Lightning":
            _points = 25;
            var _resonance = scr_instance_exists_in_list(4934, target.buffs);
            var _impulse = scr_instance_exists_in_list(9587, target.buffs);
            
            if (_resonance || _impulse)
                _points += 50;
            
            var _target_array = scr_enemy_find_ally_target(true, false);
            
            for (var i = 0; i < array_length(_target_array); i++)
            {
                var _ally = _target_array[i];
                
                with (_ally)
                {
                    if (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587))
                        _points -= 40;
                }
            }
            
            if (HP < (max_hp * 0.4) && (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587)))
                _points -= 100;
            
            break;
        
        case "Tempest":
            _points = 25;
            var _resonance = scr_instance_exists_in_list(4934, target.buffs);
            var _impulse = scr_instance_exists_in_list(9587, target.buffs);
            
            if (_resonance)
                _points += (_resonance.duration * 5);
            else if (_impulse)
                _points += (_impulse.duration * 5);
            
            _resonance = scr_instance_exists_in_list(4934);
            _impulse = scr_instance_exists_in_list(9587);
            
            if (_resonance)
                _points -= (_resonance.duration * 10);
            else if (_impulse)
                _points -= (_impulse.duration * 10);
            
            var _target_array = scr_enemy_find_ally_target(true, false);
            
            for (var i = 0; i < array_length(_target_array); i++)
            {
                var _ally = _target_array[i];
                
                with (_ally)
                {
                    if (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587))
                        _points -= 30;
                }
            }
            
            break;
        
        case "Dead_or_Alive":
            _points = 100;
            
            with (target)
            {
                if (scr_instance_exists_in_list(7429))
                    _points = -100;
            }
            
            if (HP < (max_hp * 0.4))
                _points -= 200;
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 200;
            }
            
            break;
        
        case "Raise_the_Banner":
            _points = 0;
            
            with (o_Bandit)
            {
                if (id != other.id && scr_tile_distance(id, other.id) <= other.VSN)
                {
                    _points += 15;
                    
                    if (state == "flee")
                        _points += 50;
                }
            }
            
            break;
        
        case "Brace_For_Impact":
            _points = 0;
            
            if (instance_exists(target))
            {
                if (scr_tile_distance(id, target) == 1)
                {
                    if (target.CRT > 50)
                        _points += 25;
                }
                else
                {
                    _points = -200;
                }
                
                _points += (((max_hp - HP) / (max_hp / 100)) * 0.5);
                
                if (target.HP < (target.max_hp * 0.4))
                    _points -= 75;
            }
            
            break;
        
        case "Unyielding_Defence":
            _points = 0;
            
            if (HP < (max_hp * 0.6))
                _points += 30;
            
            _points += (25 * scr_tile_distance(id, target));
            
            with (target)
            {
                if (HP < (max_hp * 0.4))
                    _points -= 30;
            }
            
            var _coordinate = scr_path_to_target_exist(target, id);
            
            if (is_array(_coordinate))
            {
                var _priority = scr_enemy_tile_priority(id, _coordinate[0], _coordinate[1]);
                
                if (_priority < 0)
                    _points -= 100;
            }
            
            if (!scr_near_cells_free(grid_x, grid_y, true, false))
                _points -= 100;
            
            break;
        
        case "Active_Defence":
            _points = 25;
            
            with (target)
            {
                if (HP < (max_hp * 0.35))
                    _points -= 100;
            }
            
            var _count = scr_enemy_count_around(1, false, false, false);
            _points += (10 * _count);
            break;
        
        case "Battering_Ram":
            _points = 25;
            _points += (25 * scr_tile_distance(id, target));
            break;
        
        case "Grimace_of_Terror":
            _points = 0;
            _points += (25 * scr_tile_distance(id, target));
            
            if (instance_exists(target) && target.HP < (target.max_hp * 0.3))
                _points -= 50;
            
            if (HP < (max_hp * 0.25))
                _points -= 50;
            
            break;
        
        case "Destructive_Force":
            _points = 25;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(5930))
                    _points += 50;
                
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5918))
                    _points += 100;
                
                if (HP < (max_hp * 0.3))
                    _points -= 100;
            }
            
            if (HP < (max_hp * 0.25))
                _points -= 100;
            
            break;
        
        case "Herald_of_Ruination":
            _points = 25;
            _points += (25 * scr_tile_distance(id, target));
            _points += (15 * scr_skills_enemy_cd_count());
            break;
        
        case "Brand_of_Anguish":
            _points = 15;
            _points += (25 * scr_tile_distance(id, target));
            _points += (5 * scr_skills_enemy_cd_count());
            
            with (target)
            {
                var _buff_count = scr_instance_in_list(6050, buffs, 0);
                _points += (25 * _buff_count);
                var _maneuver = scr_instance_in_list(9092, buffs, 1);
                
                if (is_array(_maneuver))
                {
                    var _size = array_length(_maneuver);
                    
                    for (var i = 0; i < _size; i++)
                    {
                        with (_maneuver[i])
                            _points += (duration * 20);
                    }
                }
                
                var _stance = scr_instance_in_list(6062, buffs, 1);
                
                if (is_array(_stance))
                {
                    var _size = array_length(_stance);
                    
                    for (var i = 0; i < _size; i++)
                    {
                        with (_stance[i])
                            _points += (duration * 25);
                    }
                }
            }
            
            break;
        
        case "Coals_and_Embers":
            _points = 25;
            var _distance = scr_tile_distance(id, target);
            
            if (_distance == 1)
            {
                _points = -100;
            }
            else
            {
                _points += (25 * _distance);
                
                if (instance_exists(target) && target.HP < (target.max_hp * 0.3))
                    _points -= 100;
                
                if (HP < (max_hp * 0.25))
                    _points -= 100;
            }
            
            break;
        
        case "Burning_Offering":
            _target = scr_enemy_find_corpse("can_resurrect");
            
            if (!_target || _target == id)
            {
                _points -= 200;
            }
            else
            {
                _points = 50;
                
                if (scr_tile_distance(id, target) == 1)
                    _points -= 35;
                
                if (instance_exists(target) && target.HP < (target.max_hp * 0.3))
                    _points -= 100;
                
                var _hp = scr_percent_hp(0.01);
                _points += (_hp * 0.5);
                var _count = 0;
                
                with (o_p_fire_burning_offering)
                    _count++;
                
                if (_count >= 6)
                    _points = -200;
            }
            
            break;
        
        case "Strangling_Grasp":
            _points = 25;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5929))
                    _points += 50;
            }
            
            break;
        
        case "Deadly_Premonition":
            _points = 25;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5405))
                    _points = -200;
            }
            
            if (_points > 0)
            {
                with (target)
                {
                    if (!is_player())
                    {
                        var key = ds_map_find_first(map_skills);
                        var _size = ds_map_size(map_skills);
                        
                        for (var i = 0; i < _size; i++)
                        {
                            if (!scr_get_value_Dmap(key, "KD"))
                            {
                                var _category = scr_get_value_Dmap(key, "Category");
                                
                                if (_category != 0 && ds_list_find_index(_category, "Attack"))
                                    _points += 5;
                            }
                            
                            key = ds_map_find_next(map_skills, key);
                        }
                    }
                    else
                    {
                        with (o_skill)
                        {
                            if (!scr_get_value_Dmap(skill, "KD"))
                            {
                                var _category = scr_get_value_Dmap(skill, "Category");
                                
                                if (_category != 0 && ds_list_find_index(_category, "Attack"))
                                    _points += 5;
                            }
                        }
                    }
                }
            }
            
            break;
        
        case "Wraith_Summoning":
            _points = 0;
            
            with (scr_instance_exists_in_list(8820))
                _points += (25 * stage);
            
            if (!scr_enemy_find_ally_target(false, false, VSN))
                _points += 50;
            else if (!scr_get_value_Dmap("Essence_Leech", "KD"))
                _points -= 50;
            
            break;
        
        case "Befoul_the_Remains":
            _points = 30;
            var _tile = scr_tile_around_target(target, 1, 1, true, false, true);
            
            if (!array_length(_tile))
            {
                _points -= 200;
            }
            else
            {
                if (!scr_get_value_Dmap("Dark_Ressurection", "KD"))
                    _points += 25;
                
                if (!scr_get_value_Dmap("Elder_Ritual_of_Resurrection", "KD"))
                    _points += 25;
                
                if (scr_tile_distance(id, target) == 1 && HP < (max_hp * 0.3))
                    _points -= 50;
            }
            
            break;
        
        case "Baleful_Glow":
            _points = 50;
            skill_target = -4;
            var _target_array = scr_enemy_find_ally_target(true, false, VSN);
            
            if (array_length(_target_array) == 0)
            {
                _points = -200;
            }
            else
            {
                var _length = array_length(_target_array);
                
                for (var i = 0; i < _length; i++)
                {
                    with (_target_array[i])
                    {
                        if (!scr_instance_exists_in_list(2029))
                        {
                            other.skill_target = id;
                            break;
                        }
                    }
                }
                
                if (!skill_target)
                    _points = -200;
            }
            
            break;
        
        case "Essence_Leech":
            _points = 50;
            
            if (!scr_enemy_find_ally_target(false, true, 7))
                _points = -200;
            
            if (skill_target == id)
            {
                _points = -200;
                skill_target = -4;
            }
            
            with (scr_instance_exists_in_list(8820))
            {
                if (stage >= 3)
                    _points = -200;
            }
            
            with (skill_target)
            {
                if (HP <= (max_hp * 0.06))
                    _points = -200;
            }
            
            if (state != "attack" && state != "npc combat")
                _points = -200;
            
            if (_points)
            {
                if (!scr_get_value_Dmap("Wraith_Summoning", "KD"))
                    _points += 75;
                
                var _hp = scr_percent_hp(0.01);
                _points += (0.5 * _hp);
            }
            
            break;
        
        case "Drink_Potion":
            _points = 50;
            
            if (HP < (max_hp * 0.5))
                _points -= 25;
            
            if (scr_tile_distance(id, target) == 1)
                _points -= 25;
            
            break;
        
        case "Throw_Dagger":
        case "Throw_Axe":
        case "Throw_Caltrop":
        case "Throw_Fire_Bomb":
        case "Throw_Acid_Bomb":
        case "Throw_Bee_Bomb":
            _points = 50;
            
            if (HP < (max_hp * 0.5))
                _points -= 25;
            
            var _distance = scr_tile_distance(id, target);
            
            if (_distance == 1)
            {
                _points -= 50;
            }
            else
            {
                _points += (5 * _distance);
                _points += scr_checking_allies_on_trajectory(target);
                
                if (instance_exists(target) && arg0 == "Throw_Caltrop")
                {
                    if (scr_instance_exists_in_list(3362, target.buffs))
                    {
                        _points = 0;
                    }
                    else
                    {
                        var _tile = scr_get_back_tiles(id, target, 2, true);
                        
                        if (x != _tile[0] || y != _tile[1])
                            skill_target = instance_create_depth(_tile[0], _tile[1], 0, o_attacked_target);
                    }
                }
            }
            
            break;
        
        case "False_Promises":
            _points = 0;
            _target = scr_enemy_find_ally_target(false, true, VSN, true);
            
            if (_target && _target != id)
            {
                _points = 50;
                
                if (HP < (max_hp * 0.25))
                    _points -= 25;
                
                if (scr_tile_distance(skill_target, target) == 1)
                    _points += 50;
            }
            
            break;
        
        case "Instigate":
            _points = 0;
            _target = scr_enemy_find_ally_target(false, true, VSN, true);
            
            if (scr_tile_distance_min(id, target) == 1)
                _points -= 50;
            
            if (_target && _target != id)
            {
                if (_target.HP < (_target.max_hp * 0.9))
                    _points += 25;
                
                if (_target.MP < (_target.max_mp * 0.8))
                    _points += 25;
                
                var _size = ds_list_size(_target.buffs);
                
                for (var i = 0; i < _size; i++)
                {
                    with (ds_list_find_value(buffs, i))
                    {
                        if (object_is_ancestor(object_index, o_buff_maneuver) || object_is_ancestor(object_index, o_buff_stance))
                            _points += 15;
                    }
                }
                
                _points += (25 * scr_skills_enemy_cd_count());
            }
            
            break;
        
        case "Drums_Of_War":
            _points = 0;
            var _target_array = scr_enemy_find_ally_target(true);
            var _length = array_length(_target_array);
            _points += (25 * _length);
            
            for (var i = 0; i < _length; i++)
            {
                with (_target_array[i])
                    _points += (25 * scr_skills_enemy_cd_count());
            }
            
            break;
        
        case "Torch_Strike":
            _points = 50;
            break;
        
        case "Tunnel_Through":
            _points = 0;
            
            if (ds_list_empty(lock_turn))
            {
                var _distance = scr_tile_distance(id, target);
                
                if (Pattern == "Melee")
                {
                    if (_distance == 1)
                    {
                        _points = 0;
                    }
                    else
                    {
                        _points += (_distance * 20);
                        var _range = scr_get_value_Dmap("Tunnel_Through", "Base_Range");
                        _points += (scr_enemy_count_around(_range) * 15);
                        _points += scr_skillval_dash("Tunnel_Through", id, target);
                    }
                }
                else
                {
                    if (_distance == 1)
                        _points += 25;
                    
                    if (HP < (max_hp * 0.75))
                        _points += 25;
                }
            }
            
            break;
        
        case "Predigest":
            _points = 25;
            break;
        
        case "Regurgitate":
            _points = 0;
            _target = scr_enemy_find_ally_target(false);
            
            if (_target != id && instance_exists(_target))
            {
                if (_target.HP < (_target.max_hp * 0.75))
                    _points += 25;
                
                if (_target.HP < (_target.max_hp * 0.5))
                    _points += 25;
                
                if (_target.HP < (_target.max_hp * 0.25))
                    _points += 25;
                
                if (!scr_instance_exists_in_list(6118, _target.buffs))
                {
                    if (object_index == o_rockeater_queen)
                    {
                        if (!scr_get_value_Dmap("Motherly_Blessing", "KD"))
                            _points += 15;
                        
                        _points += 35;
                    }
                    else
                    {
                        _points += 5;
                    }
                }
                
                _points += (scr_skills_enemy_cd_count() * 5);
                _points += (scr_skills_enemy_cd_count(_target) * 5);
            }
            
            break;
        
        case "Venomous_Salvo":
            _points = 25;
            break;
        
        case "Dig_In":
            _points = 0;
            
            if (ds_list_empty(lock_turn))
            {
                if (HP < (max_hp * 0.5))
                    _points = 25;
                
                if (HP < (max_hp * 0.25))
                    _points = 50;
                
                if (instance_exists(target) && HP < (max_hp * 0.75) && scr_instance_exists_in_list(6118) && target.HP > (target.max_hp * 0.5))
                    _points += 25;
            }
            
            break;
        
        case "Protect_the_Hive":
            _points = 25;
            var _target_array = scr_enemy_find_ally_target(true, false);
            var _target_count = array_length(_target_array);
            _points += _target_count;
            break;
        
        case "Summon_the_Hive":
            _points = 200;
            break;
        
        case "Motherly_Blessing":
            _points = 0;
            var _target_array = scr_enemy_find_ally_target(true, false);
            var _target_count = array_length(_target_array);
            var _max_points = 0;
            
            if (_target_count)
            {
                _target = _target_array[0];
                skill_target = _target;
                
                for (var i = 0; i < _target_count; i++)
                {
                    _target = _target_array[i];
                    
                    if (scr_instance_exists_in_list(6118))
                        _points += 40;
                    
                    _points += (scr_skills_enemy_cd_count() * 25);
                    
                    if (_points > 25)
                    {
                        skill_target = _target;
                        break;
                    }
                }
            }
            
            break;
        
        case "Planar_Exchange":
            _points = 0;
            var _distance = scr_tile_distance(id, target);
            var _id = id;
            var _target1 = id;
            var _target2 = target;
            var _points_action1 = 0;
            var _points_action2 = 0;
            var _points_action3 = 0;
            var _best_points = 0;
            _points_action1 += (_distance * 10);
            
            if (_distance == 1)
                _points_action1 += 10;
            
            with (o_summoned_entity)
            {
                if (owner == _id && scr_tile_distance(id, _id.target) <= range)
                    _points_action1 -= 50;
            }
            
            _best_points = _points_action1;
            var _ally_array = scr_enemy_find_ally_target(true, false);
            var _length = array_length(_ally_array);
            var _ally = -4;
            
            if (_distance == 1 && _length)
            {
                for (var i = 0; i < _length; i++)
                {
                    _ally = _ally_array[i];
                    var _ally_target_distance = scr_tile_distance(_ally, target);
                    var _ally_owner_distance = scr_tile_distance(_ally, id);
                    
                    if (_ally.Pattern == "Melee" && _ally_target_distance > 1)
                    {
                        _points_action2 = 75;
                        
                        if (!instance_is(_ally, 1409))
                        {
                            _points_action2 -= (_ally_target_distance * 5);
                            _points_action2 -= (_ally_owner_distance * 5);
                            _points_action2 -= (scr_percent_hp(0.01, _ally) * 1);
                        }
                        else if (owner == _id)
                        {
                            _points_action2 += 50;
                        }
                        else
                        {
                            _points_action2 = 0;
                        }
                        
                        if (_points_action2 > _best_points)
                        {
                            _target2 = _ally;
                            _best_points = _points_action2;
                            break;
                        }
                    }
                }
            }
            
            if (_length >= 2)
            {
                var _is_break = false;
                
                for (var i = 0; i < _length; i++)
                {
                    var ally1 = _ally_array[i];
                    
                    if (ally1.Pattern != "Ranged" && ally1.Pattern != "Mage")
                        continue;
                    
                    for (var j = 0; j < _length; j++)
                    {
                        var ally2 = _ally_array[j];
                        
                        if (ally1.id == ally2.id)
                            continue;
                        
                        if (ally2.Pattern != "Melee")
                            continue;
                        
                        var _ally_target_distance = scr_tile_distance(ally2, target);
                        
                        if (_ally_target_distance > 1)
                        {
                            _points_action3 = 75;
                            
                            if (!instance_is(ally1, 1409))
                            {
                                _points_action3 -= (scr_percent_hp(0.01, ally1) * 1);
                                _points_action3 -= (scr_tile_distance(ally2, ally1) * 5);
                            }
                            else if (owner == _id)
                            {
                                _points_action2 += 50;
                            }
                            else
                            {
                                _points_action2 = 0;
                            }
                            
                            if (_points_action3 > _best_points)
                            {
                                _is_break = true;
                                _target1 = ally1;
                                _target2 = ally2;
                                _best_points = _points_action3;
                                break;
                            }
                        }
                    }
                    
                    if (_is_break)
                        break;
                }
            }
            
            _points = _best_points;
            target_array = [_target1, _target2];
            skill_target = _target2;
            break;
        
        case "Aether_Shield":
            _points = 0;
            
            if (HP < (max_hp * 0.75))
                _points = 50;
            
            if (scr_tile_distance(id, target) == 1)
                _points += 50;
            
            if (last_skill_damage >= 5)
                _points += 100;
            
            break;
        
        case "Mana_Crystal":
            _points = 0;
            
            if (!instance_is(target, 1409))
            {
                var _tile = scr_tile_around_target(target, 3, 1, false, false, false, false, true, true);
                var _length = array_length(_tile);
                
                if (_length)
                {
                    var _x = target.x + _tile[0];
                    var _y = target.y + _tile[1];
                    
                    if (_x != x || _y != y)
                    {
                        _points = 100;
                        skill_target = instance_create_depth(_x, _y, depth, o_move_target);
                        dash_temp_target = skill_target;
                    }
                }
            }
            
            break;
        
        case "Astral_Phantasm":
            _points = 0;
            
            if (!instance_is(target, 1409))
            {
                var _tile = scr_tile_around_target(target, 3, 1, false, false, false, false, false, true);
                var _length = array_length(_tile);
                
                if (_length)
                {
                    var _x = target.x + _tile[0];
                    var _y = target.y + _tile[1];
                    
                    if (_x != x || _y != y)
                    {
                        _points = 100;
                        skill_target = instance_create_depth(_x, _y, depth, o_move_target);
                        dash_temp_target = skill_target;
                    }
                }
            }
            
            break;
        
        case "Lay_the_Eggs":
            _points = 0;
            
            if (instance_exists(target) && target.HP >= (target.max_hp * 0.2))
            {
                var _back_x = x - (26 * -image_xscale);
                
                if (!scr_pat_prototype(_back_x, y))
                {
                    var _distance = scr_tile_distance(id, target);
                    
                    if (_distance > 1)
                    {
                        var _array = scr_get_back_tiles(id, target, 1, 1);
                        
                        if (_array != -4)
                            _points = 200;
                    }
                }
            }
            
            break;
        
        case "Leap_Forward":
            _points = 0;
            var _distance = scr_tile_distance(id, target);
            
            if (_distance > 2)
            {
                var _tile = scr_get_back_tiles(id, target, 4, true);
                var _x = _tile[0];
                var _y = _tile[1];
                
                if (x != _x || y != _y)
                {
                    skill_target = instance_create_depth(_x, _y, depth, o_move_target);
                    dash_temp_target = skill_target;
                    _points = _distance * 15;
                    
                    if (scr_get_value_Dmap("Lay_the_Eggs", "KD"))
                        _points += 25;
                }
            }
            
            break;
        
        case "Mana_Siphoning":
            _points = 25;
            break;
        
        case "Arcane_Tether":
            _points = 0;
            
            if (instance_exists(target) && instance_exists(owner))
            {
                var _distance = scr_tile_distance(id, target);
                
                if (_distance > 1)
                {
                    if ((100 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100) * (1 - (target.Knockback_Resistance / 100))) > 0)
                        _points += (25 * _distance);
                }
            }
            
            break;
        
        case "Vengeful_Whiplash":
            _points = 40;
            break;
        
        case "Symphony_of_Pain":
            _points = 40;
            break;
        
        case "Ripper_Claws":
            _points = 40;
            break;
        
        case "Oath_of_Protection":
            _points = 0;
            _target = scr_enemy_find_ally_target(false, false);
            
            if (_target)
            {
                _points = 30;
                skill_target = _target;
            }
            
            break;
        
        case "Oath_of_Retribution":
            _points = 30;
            break;
        
        case "Oath_of_Guidance":
            _points = 0;
            _target = scr_enemy_find_ally_target(false, false);
            
            if (_target)
            {
                _points = 30;
                skill_target = _target;
            }
            
            break;
        
        case "Sickening_Vapours":
            _points = 30;
            var _ally_target = scr_enemy_find_ally_target(false, false);
            
            if (_ally_target)
            {
                if (scr_tile_distance(id, _ally_target) < scr_tile_distance(id, target))
                    skill_target = _target;
            }
            
            break;
    }
    
    return _points;
}
