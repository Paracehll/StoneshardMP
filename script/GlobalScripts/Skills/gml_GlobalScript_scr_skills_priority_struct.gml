function scr_skills_priority_struct()
{
    var _skills_ai_map = 
    {
        Cleave: function()
        {
            var _points = 0;
            _points += 1;
            
            with (scr_instance_exists_in_list(6064))
                _points += 1;
            
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Cleave") * 1);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Cleave") * 2);
            
            return _points;
        },
        
        Keeping_Distance: function()
        {
            var _points = 0;
            var _target_exists = instance_exists(target);
            _points += 1;
            
            with (scr_instance_exists_in_list(6064))
                _points += 1;
            
            if (_target_exists)
            {
                var _distance = scr_tile_distance(id, target);
                
                if (_distance > 2)
                    _points -= 2;
                else if (_distance == 2)
                    _points += 4;
            }
            
            var _points2 = 0;
            _points2 += scr_enemy_skill_hp_points(20);
            
            with (scr_instance_exists_in_list(6064))
                _points2 += 1;
            
            if (scr_unit_skill_cd("Advance", false, id))
                _points2 += 4;
            
            if (_points > _points2)
            {
                skill_move_coords = scr_get_back_tiles(id, target, 1, true);
                skill_target = instance_create_depth(skill_move_coords[0], skill_move_coords[1], depth, o_move_target);
            }
            else
            {
                skill_move_coords = scr_get_back_tiles(id, target, 1, false);
                _points = _points2;
            }
            
            if (skill_move_coords[0] == x && skill_move_coords[1] == y)
                _points -= 20;
            
            return _points;
        },
        
        Fencer_Stance: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("sword");
            return _points;
        },
        
        Advance: function()
        {
            var _points = 0;
            var _target_exists = instance_exists(target);
            _points += 2;
            
            with (scr_instance_exists_in_list(6064))
                _points += 1;
            
            if (_target_exists)
            {
                var _distance = scr_tile_distance(id, target);
                
                if (_distance > 1)
                    _points += _distance;
            }
            
            return _points;
        },
        
        Crippling_Lunge: function()
        {
            var _points = 0;
            var _target_exists = instance_exists(target);
            _points += 2;
            
            if (_target_exists)
            {
                var _distance = scr_tile_distance(id, target);
                
                if (_distance > 1)
                    _points += (_distance * 2);
            }
            
            with (scr_instance_exists_in_list(6067))
                _points += 1;
            
            return _points;
        },
        
        Cut_Through: function()
        {
            var _points = 0;
            _points = 2;
            
            with (scr_instance_exists_in_list(6067))
                _points += 1;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
                
                _points += (scr_wound_count() * 1);
                _points += (scr_bleed_count() * 1);
            }
            
            return _points;
        },
        
        Massacre: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("axe");
            return _points;
        },
        
        Execution: function()
        {
            var _points = 0;
            _points += 1;
            
            with (target)
            {
                _points += scr_enemy_skill_hp_points(25, id);
                _points += (scr_bleed_count() * 2);
                _points += (scr_wound_count() * 2);
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            with (scr_instance_exists_in_list(6067))
                _points += 1;
            
            _points -= scr_skill_branch_points("axe", true, 1);
            return _points;
        },
        
        Onslaught: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_instance_exists_in_list(6068))
                _points += 2;
            
            with (target)
            {
                if (scr_collision_behind_target(id, other.id))
                    _points += 2;
                
                var owner = other.id;
                var _skill_knockback_chance = 40 + (3 * owner.STR);
                
                if (Knockback_Resistance > (other.Knockback_Chance + _skill_knockback_chance))
                    _points -= 1;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Armor_Break: function()
        {
            var _points = 0;
            _points += 4;
            _points += scr_skill_branch_points("mace", false, 2);
            
            with (scr_instance_exists_in_list(6068))
                _points += 1;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918))
                    _points += 1;
            }
            
            return _points;
        },
        
        Hammer_and_Anvil: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("mace");
            return _points;
        },
        
        Knockout: function()
        {
            var _points = 0;
            _points += 1;
            
            with (target)
            {
                if (Head_DEF < 10)
                    _points += 2;
                
                _points += scr_unit_skill_count(id, false);
                
                if (scr_instance_exists_in_list(5920))
                    _points += 2;
                
                if (scr_instance_exists_in_list(5918))
                    _points += 4;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            if (scr_instance_exists_in_list(6068))
                _points += 1;
            
            return _points;
        },
        
        Feint_Swing: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_unit_skill_cd("Arc_Cleave", false, id) || scr_unit_skill_cd("Heroic_Charge", false, id))
                _points += 2;
            
            if (scr_instance_exists_in_list(6074))
                _points += 1;
            
            if (scr_instance_exists_in_list(6082))
                _points += 1;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5917))
                    _points += 2;
                
                if (scr_wound_part_exists("lhand") || scr_wound_part_exists("rhand"))
                    _points += 1;
                
                if (Arms_DEF < 10)
                    _points += 2;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Riposte: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_enemy_skill_block_power_points(25) * 2);
            _points += (scr_unit_skill_count(target, false, -4, "Attack") * 1);
            
            if (scr_instance_exists_in_list(6082))
                _points += 1;
            
            if (scr_enemy_count_around(1) == 0)
                _points -= 20;
            
            return _points;
        },
        
        Steel_Feast: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("2hsword");
            return _points;
        },
        
        Arc_Cleave: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Arc_Cleave") * 1);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Arc_Cleave") * 2);
            
            if (scr_instance_exists_in_list(6082))
                _points += 1;
            
            _points += scr_skill_branch_points("2hsword", false, 1);
            return _points;
        },
        
        Heroic_Charge: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 2);
            }
            
            if (scr_instance_exists_in_list(6082))
                _points += 1;
            
            return _points;
        },
        
        Double_Jab: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_instance_exists_in_list(6069))
                _points += 1;
            
            return _points;
        },
        
        Gaping_Wound: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(6043))
                    _points += 2;
                
                if (scr_instance_exists_in_list(5964))
                    _points += 2;
                
                if (scr_instance_exists_in_list(5948))
                    _points -= 10;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Painful_Stabs: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("dagger");
            return _points;
        },
        
        Deadly_Trick: function()
        {
            var _points = 0;
            _points += 2;
            
            if (MP < (max_mp * 0.5))
                _points += 1;
            
            if (scr_unit_skill_cd("Gaping_Wound", false, id))
                _points += 2;
            
            if (scr_instance_exists_in_list(6069))
                _points += 1;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Coup_de_Grace: function()
        {
            var _points = 0;
            _points += 1;
            
            if (scr_instance_exists_in_list(6069))
                _points += 1;
            
            with (target)
            {
                _points += (scr_bleed_count() * 1);
                _points += (scr_enemy_skill_hp_points(33) * 2);
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Hail_of_Blows: function()
        {
            var _points = 0;
            _points += 2;
            _points += scr_enemy_skill_mp_points(33);
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            return _points;
        },
        
        Step_Aside: function()
        {
            var _points = 0;
            _points += 1;
            var _target_x = x;
            var _target_y = y;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 2);
                
                if (scr_collision_behind_target(id, other.id, true))
                    _points += 2;
            }
            
            _points += (scr_enemy_skill_category_count("Spell", true) * 1);
            _points += scr_skill_branch_points("staff", false, 1);
            
            if (!isUndead)
            {
                var _range = scr_enemy_skill_range_get("Step_Aside", id);
                var _tile = scr_unit_dash_get_point_range(id, _target_x, _target_y, _range, astar_grid_path_skill, 2);
                
                if (_tile != -4)
                {
                    var _ally_tile_near = scr_unit_near_count(_tile[0], _tile[1]);
                    _points -= (_ally_tile_near * 2);
                }
            }
            
            return _points;
        },
        
        Unwavering_Stance: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("staff");
            return _points;
        },
        
        Peacemaker: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Peacemaker") * 2);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Peacemaker") * 2);
            
            _points += scr_enemy_skill_hp_points(25);
            
            if (scr_enemy_skill_bleed_bandage())
                _points += 3;
            
            if (scr_enemy_skill_wound_splint())
                _points += 3;
            
            if (scr_enemy_skill_hp_essence())
                _points += 6;
            
            if (scr_unit_pattern_shoot_mage(target))
                _points -= 20;
            
            skill_peacemaker_coords = scr_get_back_tiles(id, target, 1);
            
            if (skill_peacemaker_coords == -4)
            {
                _points = -20;
            }
            else
            {
                var _x = skill_peacemaker_coords[0];
                var _y = skill_peacemaker_coords[1];
                
                if ((_x div 26) == grid_x && (_y div 26) == grid_y)
                    _points = -20;
            }
            
            return _points;
        },
        
        Taking_Aim: function()
        {
            var _points = 0;
            
            if (!reload)
            {
                if ((crossbowIsLoaded && isCrossbowmanEnemy) || !isCrossbowmanEnemy)
                {
                    with (target)
                    {
                        if ((other.Hit_Chance - EVS) <= 70)
                            _points += 3;
                        
                        if (scr_tile_distance(id, other.id) == 1)
                            _points -= 20;
                    }
                    
                    _points += (scr_enemy_skill_category_count("Attack", false) * 2);
                    
                    if (scr_instance_exists_in_list(6091))
                        _points -= 20;
                }
                else
                {
                    _points -= 20;
                }
            }
            else
            {
                _points -= 20;
            }
            
            return _points;
        },
        
        Distracting_Shot: function()
        {
            var _points = 0;
            var _target_x = x;
            var _target_y = y;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1)
                    _points += 20;
                
                if (_distance == 2 || _distance == 3)
                    _points += 6;
            }
            
            if (scr_instance_exists_in_list(6091))
                _points += 1;
            
            if (scr_instance_exists_in_list(6071))
                _points += 2;
            
            _points += scr_enemy_skill_hp_points(20);
            
            if (scr_enemy_skill_bleed_bandage())
                _points += 3;
            
            if (scr_enemy_skill_wound_splint())
                _points += 3;
            
            if (scr_enemy_skill_hp_essence())
                _points += 6;
            
            skill_move_coords = scr_get_back_tiles(id, target, 2);
            var _x = skill_move_coords[0];
            var _y = skill_move_coords[1];
            
            if (scr_tile_distance_xy(x, y, _x, _y) > range)
                _points -= 20;
            
            if (_x == x && _y == y)
            {
                _points = 0;
            }
            else
            {
                skill_target = instance_create_depth(_x, _y, depth, o_move_target);
                dash_temp_target = skill_target;
            }
            
            return _points;
        },
        
        Pierce_Through_Missile: function()
        {
            var _points = 0;
            
            if (scr_instance_exists_in_list(6091))
                _points += 2;
            
            if (scr_instance_exists_in_list(6071))
                _points += 1;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance >= 4 && _distance <= 6)
                    _points += 4;
            }
            
            return _points;
        },
        
        Suppression: function()
        {
            var _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 4)
                    _points += (_distance * 2);
                
                if (_distance == 1)
                    _points -= 20;
            }
            
            _points += scr_skill_branch_points("bow", true, 2);
            
            if (scr_instance_exists_in_list(6091))
                _points -= 20;
            
            if (scr_enemy_skill_is_stance_effect())
                _points -= 2;
            
            _points -= (scr_enemy_skill_hp_points(25) * 1);
            
            with (target)
            {
                if (HP < (max_hp * 0.5))
                    _points -= 2;
            }
            
            return _points;
        },
        
        Long_Range_Shot: function()
        {
            var _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 2)
                    _points += (_distance * 1);
                
                if (_distance == (range + 1))
                    _points += 3;
            }
            
            if (scr_instance_exists_in_list(6071))
                _points += 1;
            
            if (scr_instance_exists_in_list(6091))
                _points += 2;
            else
                _points -= 20;
            
            return _points;
        },
        
        Hunters_Mark: function()
        {
            var _points = 0;
            _points += 4;
            
            if (scr_instance_exists_in_list(6091))
                _points += 2;
            
            if (scr_instance_exists_in_list(6071))
                _points += 1;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5910))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Headshot: function()
        {
            var _points = 0;
            
            if (scr_instance_exists_in_list(6091))
                _points += 2;
            else
                _points -= 20;
            
            if (scr_instance_exists_in_list(6071))
                _points += 2;
            
            with (target)
            {
                _points += (scr_enemy_skill_hp_points(20) * 2);
                
                if (Head_DEF < 10)
                    _points += 2;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Raise_Shield: function()
        {
            var _points = 0;
            _points = 0;
            
            with (target)
            {
                if (scr_tile_distance(id, other.id) == 1)
                {
                    _points += 1;
                    _points += (scr_enemy_skill_category_count("Attack", false) * 1);
                }
            }
            
            if (scr_instance_exists_in_list(6106))
                _points -= 10;
            
            var _hp_points = scr_enemy_skill_hp_points(20) * 1;
            
            if (scr_enemy_count_around(1) > 0)
                _points += (_hp_points * 1);
            
            if (scr_unit_pattern_shoot_mage(target))
                _points += (_hp_points * 1);
            
            if (last_range_damage <= 1)
                _points += 2;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 8;
            }
            
            return _points;
        },
        
        Breakthrough: function()
        {
            var _points = 0;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Breakthrough") * 2);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Breakthrough") * 2);
            
            _points += (scr_unit_skill_count(id, true, "shield") * 2);
            return _points;
        },
        
        Ram: function()
        {
            var _points = 0;
            _points += 1;
            _points += scr_enemy_skill_block_power_points(25);
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Defensive_Stance: function()
        {
            var _points = 0;
            var _target_exists = instance_exists(target);
            
            if (_target_exists)
            {
                var _distance = scr_tile_distance(id, target);
                
                if (_distance > 2 && _distance <= 4)
                    _points += 3;
                
                if (_distance > 4)
                    _points -= 6;
                
                if (_distance < 7 && scr_unit_pattern_shoot_mage(target))
                    _points += 5;
                
                _points -= (scr_enemy_skill_hp_points(25) * 1);
                
                if (_distance == 1)
                {
                    if (target.HP < (target.max_hp * 0.5))
                        _points -= 4;
                }
            }
            
            _points += (scr_enemy_skill_category_count("Charge", false) * 1);
            _points += scr_skill_branch_points("shield", true, 2);
            return _points;
        },
        
        Fire_Barrage: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5912))
                    _points += 8;
            }
            
            return _points;
        },
        
        Flame_Ring: function()
        {
            var _points = 0;
            _points += (scr_enemy_count_around() * 2);
            _points -= (scr_unit_near_count(x, y) * 2);
            return _points;
        },
        
        Flame_Wave: function()
        {
            var _points = 0;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Flame_Wave") * 2);
            _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Flame_Wave") * 2);
            _points += (scr_enemy_skill_mp_points(33) * 1);
            _points += (scr_unit_skill_count(id, false, -4, -4, "spell") * 1);
            return _points;
        },
        
        Magma_Rain: function()
        {
            var _points = 0;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Magma_Rain") * 2);
            _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Magma_Rain") * 2);
            
            if (scr_unit_skill_aoe_zone_caster(id, target, "Magma_Rain") > 0)
                _points -= 8;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(5916))
                    _points += 4;
            }
            
            return _points;
        },
        
        Incineration: function()
        {
            var _points = 0;
            var _x = x;
            var _y = y;
            
            with (target)
            {
                var _db_fire = scr_instance_exists_in_list(5912);
                
                if (_db_fire)
                    _points += (_db_fire.duration * 2);
                
                _x = x;
                _y = y;
            }
            
            _points += (scr_unit_near_count(_x, _y, false, id, false) * 2);
            _points -= (scr_unit_near_count(_x, _y, false, id, true) * 2);
            _points -= (scr_unit_skill_aoe_zone_caster(id, target, "Incineration") * 10);
            return _points;
        },
        
        Melting_Ray: function()
        {
            var _points = 0;
            _points += 1;
            var _target_x = x;
            var _target_y = y;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
                var _mark_tile = scr_tile_mark_get_instance(x, y, false);
                
                with (_mark_tile)
                {
                    if (object_is(object_index, 5415))
                        _points += 4;
                }
            }
            
            _points += (scr_unit_on_segment_count(x, y, _target_x, _target_y, false, false) * 1);
            _points -= (scr_unit_on_segment_count(x, y, _target_x, _target_y, true, false) * 1);
            _points += (scr_unit_near_count(x, y, false, id, false) * 1);
            _points -= (scr_unit_near_count(x, y, false, id, true) * 1);
            _points -= (scr_unit_skill_aoe_zone_caster(id, target, "Melting_Ray") * 10);
            return _points;
        },
        
        Inferno: function()
        {
            var _points = 0;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Inferno") * 2);
            _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Inferno") * 2);
            _points -= (scr_unit_skill_aoe_zone_caster(id, target, "Inferno") * 10);
            var _target_x = x;
            var _target_y = y;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
                var _mark_tile = scr_tile_mark_get_instance(x, y, false);
                
                with (_mark_tile)
                {
                    if (object_is(object_index, 5415))
                        _points += 2;
                }
                
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(5916))
                    _points += 2;
            }
            
            return _points;
        },
        
        Seize_the_Initiative: function()
        {
            var _points = 0;
            _points += 2;
            _points += (scr_enemy_skill_category_count("Attack", false) * 2);
            
            with (target)
            {
                if (EVS > 25 || PRR > 25)
                    _points += 4;
                
                if (scr_instance_exists_in_list(6092))
                    _points += 10;
                
                if (scr_instance_exists_in_list(6093))
                    _points -= 20;
            }
            
            if (isCrossbowmanEnemy && !crossbowIsLoaded)
                _points = 0;
            
            return _points;
        },
        
        War_Cry: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_enemy_count_around(VSN, false, false, false, id, false, true) * 1);
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 2 && _distance < 6)
                    _points += 4;
                
                if (HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 4;
            
            if (HP < (max_hp * 0.5))
                _points -= 4;
            
            return _points;
        },
        
        Defensive_Tactics: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 4)
                    _points -= 8;
                else if (_distance > 2 && _distance <= 4)
                    _points += 4;
                
                if (HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            _points += (scr_enemy_skill_category_count("Attack", false) * 2);
            _points += (scr_enemy_count_around(VSN, false, false, false, id, false, true) * 1);
            _points += (scr_enemy_skill_hp_points(20) * 1);
            return _points;
        },
        
        Offensive_Tactics: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 4)
                    _points -= 8;
                else if (_distance > 2 && _distance <= 4)
                    _points += 4;
                
                if (HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            _points += (scr_enemy_skill_category_count("Attack", false) * 2);
            _points += (scr_enemy_count_around(VSN, false, false, false, id, false, true) * 1);
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 10;
            
            return _points;
        },
        
        Finisher: function()
        {
            var _points = 0;
            return _points;
        },
        
        Against_the_Odds: function()
        {
            var _points = 0;
            
            if (HP < (max_hp * 0.6))
                _points += 6;
            
            if (HP < (max_hp * 0.3))
                _points += 12;
            
            return _points;
        },
        
        Thirst_for_Battle: function()
        {
            var _points = 0;
            _points += 1;
            var _distance_4_tile = false;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 2 && _distance < 4)
                    _points += 4;
                
                if (HP < (max_hp * 0.3))
                    _points -= 20;
                
                _distance_4_tile = _distance < 4;
            }
            
            if (HP < (max_hp * 0.3))
                _points -= 10;
            
            if (scr_unit_pattern(target) == 2 && _distance_4_tile)
            {
                _points += (scr_enemy_skill_hp_points(20) * 2);
                _points += (scr_enemy_skill_mp_points(33) * 1);
            }
            
            return _points;
        },
        
        Power_Kick: function()
        {
            var _points = 0;
            _points = 1;
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            _points += (scr_enemy_skill_category_count("Attack", false, ["mace", "2hmace", "2hsword", "staff", "spear"]) * 1);
            var owner = id;
            var _knockback_chance = 60 + (2 * owner.STR);
            var _passive_is_open = scr_passive_skill_is_open(6596);
            
            with (target)
            {
                if (_passive_is_open)
                {
                    if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(6043) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(5930))
                        _points += 6;
                }
                
                if (Knockback_Resistance > _knockback_chance)
                    _points -= 4;
                
                if ((Block_Power / max(1, Block_PowerMax)) > 0.5 && Block_Power > (5 * other.Tier))
                    _points += 2;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Sweep: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Sweep") * 1);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Sweep") * 1);
            
            if (scr_enemy_skill_bleed_bandage())
                _points += 3;
            
            if (scr_enemy_skill_wound_splint())
                _points += 3;
            
            if (scr_enemy_skill_hp_essence())
                _points += 6;
            
            if (weapon == "spear")
                _points += 3;
            
            if (scr_unit_pattern(id) == 0 && scr_enemy_count_around(1))
                _points += 10;
            
            if (scr_unit_pattern_shoot_mage(target))
                _points -= 20;
            
            var _tiles = scr_get_back_tiles(id, target, 1);
            
            if (_tiles != -4)
            {
                if (scr_grid_next_validate(grid_x, grid_y, _tiles[0] div 26, _tiles[1] div 26))
                {
                    skill_sweep_coords[0] = _tiles[0];
                    skill_sweep_coords[1] = _tiles[1];
                }
                else
                {
                    _tiles = scr_free_tile_array(x, y, 1, true, true, true, true, true);
                    
                    if (_tiles != -4)
                    {
                        skill_sweep_coords[0] = x + _tiles[0];
                        skill_sweep_coords[1] = y + _tiles[1];
                    }
                    else
                    {
                        _points = -20;
                    }
                }
            }
            else
            {
                _points = -20;
            }
            
            return _points;
        },
        
        Sudden_Strike: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_enemy_skill_AI_count(target, false) * 1);
            _points += (scr_enemy_skill_AI_count(id, true) * 1);
            return _points;
        },
        
        Dash: function()
        {
            var _points = 0;
            _points = 0;
            var _distance = 0;
            var _dash_range = scr_enemy_skill_range_get("Dash", id);
            var _is_melee = scr_unit_pattern(id) == 2;
            
            with (target)
            {
                _distance = scr_tile_distance(id, other.id);
                
                if (_is_melee)
                {
                    if (_distance > 2)
                        _points += (_distance * 2);
                }
                
                if (_distance == 2)
                    _points -= 4;
                
                var _tile = scr_unit_dash_get_point_range(other.id, x, y, _dash_range);
                
                if (_tile != -4)
                {
                    if (_is_melee)
                    {
                        var _near_count = scr_unit_near_count(_tile[0], _tile[1], false, other.id, false);
                        _points += (_near_count * 1);
                    }
                }
            }
            
            var _sub_points = 0;
            var _owner_hp_low = HP < (max_hp * 0.5);
            var _target_hp_high = false;
            
            with (target)
                _target_hp_high = HP > (max_hp * 0.3);
            
            if (HP < (max_hp * 0.6) && _target_hp_high)
            {
                var _bandage = scr_instance_exists_in_list(6185, consum_list);
                
                if (_bandage)
                {
                    var _bleed_count = scr_bleed_count();
                    var _bandage_count = _bandage.charge;
                    _sub_points += (min(_bleed_count, _bandage_count) * 4);
                }
            }
            
            if (_owner_hp_low && _target_hp_high)
            {
                var _splint = scr_instance_exists_in_list(6186, consum_list);
                
                if (_splint)
                {
                    var _wound_count = scr_wound_count();
                    var _splint_count = _splint.charge;
                    _sub_points += (min(_wound_count, _splint_count) * 4);
                }
            }
            
            if (_owner_hp_low && _target_hp_high)
            {
                var _essence = scr_instance_exists_in_list(6187, consum_list);
                
                if (_essence)
                    _sub_points += 10;
            }
            
            if (scr_unit_pattern(id) == 0)
            {
                var _near = scr_enemy_count_around(1);
                var _far = scr_enemy_count_around(2);
                
                if (_near > 0)
                    _sub_points += 10;
                
                if ((_far - _near) > 0)
                    _sub_points += 10;
            }
            
            if (scr_unit_pattern_shoot_mage(target))
                _sub_points -= 10;
            
            var _enemy_count = scr_enemy_count_around(1);
            var _range = scr_get_value_Dmap("Dash", "Base_Range");
            
            if (scr_passive_skill_is_open(6587, id))
                _range++;
            
            scr_skill_set_value("Dash", "Range", max(2, _range - _enemy_count));
            skill_move_coords = -4;
            
            if (_points > _sub_points)
            {
                skill_move_coords = -4;
            }
            else
            {
                _range = scr_enemy_skill_range_get("Dash", id);
                _points = _sub_points;
                skill_move_coords = scr_get_back_tiles(id, target, _range, false);
            }
            
            return _points;
        },
        
        Elusiveness: function()
        {
            var _points = 0;
            var _target_near = false;
            
            with (target)
                _target_near = scr_tile_distance(id, other.id) == 1;
            
            _points += (scr_enemy_count_around() * 2);
            var _attack_skills = scr_unit_skill_count(target, false, -4, "Attack");
            
            if (_target_near)
                _points += (_attack_skills * 1);
            
            if (scr_unit_pattern(target) == 0)
                _points += (_attack_skills * 1);
            
            _points += (scr_enemy_skill_hp_points(20) * 1);
            
            if (HP < (max_hp * 0.2))
                _points -= 6;
            
            if (last_range_damage <= 1)
                _points += 2;
            
            return _points;
        },
        
        Adrenaline_Rush: function()
        {
            var _points = 0;
            _points += (scr_enemy_skill_hp_points(20) * 1);
            _points += (scr_enemy_skill_mp_points(33) * 1);
            _points += (floor(Pain / 25) * 1);
            _points += (scr_enemy_count_around(VSN, false, false, false, id, false, true) * 1);
            _points += (scr_enemy_count_around() * 1);
            
            if (HP > (max_hp * 0.8))
                _points -= 10;
            
            return _points;
        },
        
        Series_of_Strikes: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_instance_exists_in_list(6077))
                _points += 2;
            
            return _points;
        },
        
        Deflect: function()
        {
            var _points = 0;
            var _near_enemy_count = scr_enemy_count_around();
            _points += (_near_enemy_count * 1);
            _points += (scr_unit_skill_count(target, false, -4, "Attack") * 1);
            _points += (scr_enemy_skill_hp_points(25) * 1);
            _points += (scr_unit_skill_count(id, true, -4, "Attack") * 1);
            _points += (scr_enemy_skill_block_power_points(25) * 1);
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 20;
            }
            
            if (_near_enemy_count == 0)
                _points -= 10;
            
            return _points;
        },
        
        Honed_Moves: function()
        {
            var _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 2 && _distance <= 4)
                    _points += 3;
                
                if (_distance > 4)
                    _points -= 6;
            }
            
            _points += (scr_unit_skill_count(id, false, -4, "Charge") * 1);
            _points += (scr_unit_skill_count(id, false, "dual") * 1);
            
            if (scr_enemy_count_around() > 0)
            {
                _points -= 1;
                _points -= (scr_enemy_skill_hp_points(25) * 1);
            }
            
            if (scr_enemy_skill_is_stance_effect())
                _points -= 10;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1 && HP < (max_hp * 0.5))
                    _points -= 4;
            }
            
            return _points;
        },
        
        Enough_For_Everyone: function()
        {
            var _points = 0;
            return _points;
        },
        
        Whirlwind: function()
        {
            var _points = 0;
            return _points;
        },
        
        Cauterize_Wounds: function()
        {
            var _points = 0;
            _points += (scr_bleed_count() * 2);
            
            if (scr_instance_exists_in_list(5948))
                _points += 8;
            
            if (scr_enemy_count_around() > 0)
                _points -= 2;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 4;
            }
            
            return _points;
        },
        
        First_Aid: function()
        {
            var _points = 0;
            _points += (scr_wound_count() * 2);
            
            if (scr_enemy_count_around() > 0)
                _points -= 1;
            
            _points += (scr_enemy_skill_hp_points(20) * 1);
            var _hp_check = HP < (max_hp * 0.5);
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1 && _hp_check)
                    _points -= 3;
                
                if (HP < (max_hp * 0.3))
                    _points -= 4;
            }
            
            return _points;
        },
        
        Will_To_Survive: function()
        {
            var _points = 0;
            _points += (scr_instance_exists_in_list(5907, -4, true) * 1);
            _points += (scr_instance_exists_in_list(5903, -4, true) * 1);
            _points += (scr_wound_count() * 1);
            _points += (floor(Pain / 25) * 1);
            _points += (scr_enemy_skill_hp_points(25) * 1);
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 4;
            }
            
            return _points;
        },
        
        Nail_Down: function()
        {
            var _points = 0;
            _points += 2;
            var _x = x;
            var _y = y;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1 && scr_collision_behind_target(id, other.id, true))
                    _points += 4;
                
                if (_distance == 2)
                    _points += 2;
                
                if (!scr_path_filter(_x, _y, x, y, false, _distance))
                    _points -= 20;
                
                if (Legs_DEF < 10)
                    _points += 1;
                
                if (scr_wound_part_exists("legs"))
                    _points += 1;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Piercing_Lunge: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Piercing_Lunge") * 1);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Piercing_Lunge") * 5);
            
            with (target)
            {
                if (scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(5922))
                    _points += 4;
            }
            
            return _points;
        },
        
        Intransigence: function()
        {
            var _points = 0;
            _points = 0;
            _points += (scr_enemy_count_around(2, true) * 2);
            return _points;
        },
        
        Pikemans_Stance: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("spear", false);
            return _points;
        },
        
        Regroup: function()
        {
            var _points = 0;
            _points += (scr_enemy_count_around(VSN, false, false, false, id, false, true) * 1);
            _points += scr_skill_branch_points("spear", false, 2);
            _points += (scr_enemy_skill_block_power_points(25) * 1);
            _points += (scr_enemy_skill_hp_points(20) * 1);
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            skill_regroup_coords = scr_free_tile_array(x, y, 1, true, true, true, true);
            
            if (skill_regroup_coords == -4)
            {
                _points = -20;
            }
            else
            {
                var _x = x + skill_regroup_coords[0];
                var _y = y + skill_regroup_coords[1];
                
                if ((_x div 26) == grid_x && (_y div 26) == grid_y)
                    _points = -20;
            }
            
            return _points;
        },
        
        Flesh_Explosion: function()
        {
            var _points = 0;
            _points = -100;
            return _points;
        },
        
        Blood_Vow: function()
        {
            var _points = 0;
            return _points;
        },
        
        Bloodletting: function()
        {
            var _points = 0;
            _points = 50;
            _points -= (target.Bleeding_Resistance * 0.5);
            return _points;
        },
        
        Crimson_Banner: function()
        {
            var _points = 0;
            _points = 25;
            return _points;
        },
        
        Cannibalistic_Craze: function()
        {
            var _points = 0;
            _points += (scr_enemy_skill_hp_points(20) * 1);
            var _target = scr_enemy_find_corpse("blood_ext");
            
            if (!_target)
                _points -= 20;
            else if (scr_pat_prototype(_target.x, _target.y, 0, 0))
                _points -= 20;
            else
                _points += 1;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1 && HP < (max_hp * 0.3))
                    _points -= 5;
            }
            
            return _points;
        },
        
        Grimace_of_Terror: function()
        {
            var _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 2);
            }
            
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            _points += (_ally_count * 1);
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 20;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Destructive_Force: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(5930))
                    _points += 2;
                
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(9611))
                    _points += 10;
                
                if (HP < (max_hp * 0.3))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            if (HP < (max_hp * 0.3))
                _points -= 4;
            
            return _points;
        },
        
        Herald_of_Ruination: function()
        {
            var _points = 0;
            var _target_in_aoe = scr_unit_skill_aoe_zone_target(id, target, "Herald_of_Ruination") > 0;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Herald_of_Ruination") * 2);
            
            if (_target_in_aoe)
            {
                _points -= (scr_unit_skill_aoe_zone_broken_stuff(id, target, "Herald_of_Ruination") * 1);
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    
                    if (_distance > 1 && _distance <= 4)
                        _points += 3;
                }
                
                _points += scr_unit_skill_count(id, true);
            }
            
            return _points;
        },
        
        Brand_of_Anguish: function()
        {
            var _points = 0;
            _points += 1;
            
            with (target)
            {
                var _buff_count = scr_instance_in_list(6050, buffs, 0);
                _points += (_buff_count * 2);
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Coals_and_Embers: function()
        {
            var _points = 0;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Coals_and_Embers") * 1);
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5916) || scr_instance_exists_in_list(2974))
                    _points += 4;
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points += 2;
            
            return _points;
        },
        
        Burning_Offering: function()
        {
            var _points = 0;
            var _target = scr_enemy_find_corpse("can_resurrect");
            
            if (!_target || _target == id)
            {
                _points -= 20;
            }
            else
            {
                _points += 5;
                
                if (scr_enemy_count_around(1) > 0)
                    _points -= 1;
                
                _points += (scr_enemy_skill_hp_points(20) * 1);
                
                if (instance_number(o_p_fire_burning_offering) > 5)
                    _points -= 20;
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    
                    if (_distance == 1 && HP < (max_hp * 0.3))
                        _points -= 10;
                }
            }
            
            return _points;
        },
        
        For_Whom_the_Bell_Tolls: function()
        {
            var _points = 0;
            var _ally_array = scr_enemy_find_ally_target(true, false, 18, false, true, false);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (state != "attack")
                        _points += 1;
                }
            }
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                
                if (_distance == 1 && HP < (max_hp * 0.3))
                    _points -= 20;
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 2;
            
            if (_ally_count == 0)
                _points -= 3;
            
            return _points;
        },
        
        Unholy_Anthems: function()
        {
            var _points = 0;
            var _ally_array = scr_enemy_find_ally_target(true, false, 9, false, true, false);
            var _ally_count = array_length(_ally_array);
            _points += (_ally_count * 2);
            var _target = target;
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (scr_tile_distance(id, _target) == 1)
                        _points += 3;
                }
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1 && HP < (max_hp * 0.3))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Tremor_Strike: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Tremor_Strike") * 1);
            _points += (scr_unit_skill_aoe_zone_ally(id, target, "Tremor_Strike") * 1);
            
            with (target)
            {
                if (scr_instance_exists_in_list(5920))
                    _points += 5;
            }
            
            return _points;
        },
        
        Tremor_Strike_Troll: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Tremor_Strike_Troll") * 1);
            _points += (scr_unit_skill_aoe_zone_ally(id, target, "Tremor_Strike_Troll") * 1);
            
            with (target)
            {
                if (scr_instance_exists_in_list(5920))
                    _points += 5;
            }
            
            return _points;
        },
        
        Tongue_Pull: function()
        {
            var _points = 0;
            var _target_x = x;
            var _target_y = y;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 1);
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(2974))
                    _points -= 20;
            }
            
            if (scr_collision_on_segment(x, y, _target_x, _target_y))
                _points += 2;
            
            if (scr_unit_pattern_shoot_mage(target))
                _points += 4;
            
            return _points;
        },
        
        Tongue_Push: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            if (scr_unit_pattern_shoot_mage(target))
                _points -= 10;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(2974))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Tongue_Leech: function()
        {
            var _points = 0;
            _points += 2;
            _points += (scr_enemy_skill_hp_points(20) * 1);
            return _points;
        },
        
        Murkwalk: function()
        {
            var _points = 0;
            
            if (!ds_list_empty(lock_turn))
                return 0;
            
            if (skill_murkwalk_turn_used)
            {
                skill_murkwalk_turn_used = false;
                return -20;
            }
            
            _points += (scr_unit_skill_count(id, true) * 1);
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
            }
            
            if (scr_unit_skill_cd("Murk_Strike", false, id))
                _points -= 2;
            
            if (scr_unit_pattern_shoot_mage(target))
                _points += 4;
            
            if (scr_instance_exists_in_list(1243))
                _points -= 20;
            
            var _sub_points = 0;
            
            if (scr_unit_skill_cd("Embrace_the_Murk", false, id))
                _sub_points += 10;
            
            if (scr_unit_pattern(target) == 2)
            {
                _sub_points += (scr_unit_skill_count(id, true) * 1);
                _sub_points += (scr_enemy_skill_hp_points(20) * 1);
            }
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance <= 1 && HP < (max_hp * 0.3))
                    _sub_points -= 10;
            }
            
            if (scr_instance_exists_in_list(1243))
                _sub_points -= 20;
            
            if (_points > _sub_points)
            {
                skill_murkwalk_to_target = true;
            }
            else
            {
                skill_murkwalk_to_target = false;
                _points = _sub_points;
            }
            
            return _points;
        },
        
        Embrace_the_Murk: function()
        {
            var _points = 0;
            
            if (!ds_list_empty(lock_turn))
                return -20;
            
            if (scr_unit_skill_cd("Murk_Strike", false, id))
                _points += 10;
            
            _points += (scr_enemy_skill_hp_points(20) * 1);
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1 && HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            if (scr_instance_exists_in_list(1243))
                _points -= 20;
            
            return _points;
        },
        
        Murk_Strike: function()
        {
            var _points = 0;
            var _murk = scr_instance_exists_in_list(1243);
            
            if (_murk)
            {
                with (_murk)
                {
                    _points += (stage * 1);
                    
                    if (stage < 3)
                        _points -= 4;
                }
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    _points += (_distance * 1);
                }
            }
            
            return _points;
        },
        
        Blood_Spit: function()
        {
            var _points = 0;
            _points += 2;
            var _target_x = x;
            var _target_y = y;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                
                if (scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(2974))
                    _points += 4;
            }
            
            _points += (scr_unit_on_segment_count(x, y, _target_x, _target_y, true) * 1);
            return _points;
        },
        
        Blister_Burst: function()
        {
            var _points = 0;
            var _enemy_near = scr_enemy_count_around(1) > 0;
            
            if (_enemy_near)
                _points += 2;
            
            var _id = id;
            var _ally_array = scr_enemy_find_ally_target(true, false, 1, false, true, false);
            var _ally_count = array_length(_ally_array);
            
            if (_enemy_near)
                _points += (_ally_count * 1);
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1)
                {
                    if (scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(2974))
                        _points += 4;
                }
            }
            
            return _points;
        },
        
        Summon_the_Worm: function()
        {
            var _points = 0;
            _points += 2;
            
            if (instance_number(o_proselyte_worm) < 4)
                _points += 2;
            
            if (HP < (max_hp * 0.15))
                _points -= 20;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1 && HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            var _tile_array = scr_tile_around_target(target, 1);
            
            if (!array_length(_tile_array))
                _points -= 20;
            
            var _summon_tile = scr_skill_summon_get_tile(false, 1, false, true);
            
            if (_summon_tile)
            {
                skill_summon_x = point_x;
                skill_summon_y = point_y;
            }
            else
            {
                _points -= 20;
            }
            
            return _points;
        },
        
        Wormrot: function()
        {
            var _points = 0;
            var _target = scr_enemy_find_corpse("can_resurrect");
            
            if (!_target)
            {
                _points -= 20;
            }
            else
            {
                if (_target.size == "small" || _target.size == "tiny")
                    _points += 3;
                else if (_target.size == "medium")
                    _points += 6;
                else
                    _points += 9;
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    var _distance_corpse = scr_tile_distance(id, _target);
                    
                    if (_distance == 1 && HP < (max_hp * 0.3) && _distance_corpse > 1)
                        _points -= 10;
                }
            }
            
            return _points;
        },
        
        Tentacle_Arm: function()
        {
            var _points = 0;
            var _id = id;
            var _target = -4;
            
            with (o_proselyte_anmarrak_tentacle)
            {
                if (owner == _id)
                {
                    _target = id;
                    break;
                }
            }
            
            if (_target == -4)
                _points += 2;
            
            with (_target)
            {
                if (HP > (max_hp * 0.2))
                    _points -= 2;
                
                if (scr_enemy_count_around(1) == 0)
                    _points += 4;
            }
            
            var _summon_tile = scr_skill_summon_get_tile(false, 1, false, true);
            
            if (_summon_tile)
            {
                skill_summon_x = point_x;
                skill_summon_y = point_y;
            }
            else
            {
                _points -= 20;
            }
            
            return _points;
        },
        
        Fling_Away: function()
        {
            var _points = 0;
            _points += 2;
            _points += (scr_enemy_skill_hp_points(20) * 1);
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            return _points;
        },
        
        Vampiric_Blood: function()
        {
            var _points = 0;
            _points += (scr_enemy_skill_hp_points(20) * 2);
            _points += (scr_enemy_skill_mp_points(33) * 1);
            
            with (target)
            {
                if (scr_instance_exists_in_list(5935))
                    _points += 2;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Chain_Strike: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5920))
                    _points += 2;
                
                if (scr_instance_exists_in_list(5918))
                    _points -= 4;
            }
            
            return _points;
        },
        
        Scream_of_Doom: function()
        {
            var _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 1);
                
                _points += (scr_unit_skill_count(id, false) * 1);
            }
            
            return _points;
        },
        
        Lash_Blessing: function()
        {
            var _points = 0;
            _points += 2;
            var _ally = scr_enemy_find_ally_target(false, true, VSN, false, true, true);
            
            if (_ally)
            {
                with (_ally)
                {
                    if (HP > (max_hp * 0.5))
                        _points += 1;
                    
                    if (HP < (max_hp * 0.2))
                        _points -= 10;
                    
                    if (scr_instance_exists_in_list(6107))
                        _points -= 3;
                    
                    var _distance = scr_tile_distance(id, other.id);
                    
                    if (_distance == 1 && HP < (max_hp * 0.3))
                        _points -= 4;
                }
                
                if (HP < (max_hp * 0.2))
                    _points -= 10;
                
                if (!scr_instance_exists_in_list(6107))
                    _points += 1;
                
                if (scr_enemy_count_around(1) > 0)
                    _points -= 1;
            }
            
            return _points;
        },
        
        Life_Leech: function()
        {
            var _points = 0;
            _points += 2;
            _points += (scr_enemy_skill_hp_points(25) * 1);
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Sacrificial_blood: function()
        {
            var _points = 0;
            _points += 2;
            _points += (scr_unit_skill_count(id, false, -4, -4, "spell") * 2);
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                if (scr_unit_pattern(_ally_array[i]) == 1)
                    _points += 4;
            }
            
            with (target)
            {
                if (scr_instance_exists_in_list(5942))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Vampire_Rune: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_enemy_count_around(1) > 0)
            {
                _points += 1;
                
                if (HP < (max_hp * 0.3))
                    _points -= 2;
            }
            
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                if (scr_tile_distance(_ally_array[i], target) == 1)
                    _points += 1;
            }
            
            with (target)
            {
                if (scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5916) || scr_instance_exists_in_list(2974))
                    _points += 4;
            }
            
            return _points;
        },
        
        Mark_of_the_Feast: function()
        {
            var _points = 0;
            
            if (scr_enemy_count_around(1) > 0)
            {
                _points += 2;
                
                if (HP < (max_hp * 0.3))
                    _points -= 2;
            }
            
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                if (scr_tile_distance(_ally_array[i], target) == 1)
                    _points += 1;
            }
            
            with (target)
            {
                var _is_break = false;
                var _posgrid = o_controller.posgrid;
                
                for (var i = -1; i <= 1; i++)
                {
                    for (var j = -1; j <= 1; j++)
                    {
                        if (i == 0 && j == 0)
                            continue;
                        
                        var _x = grid_x + i;
                        var _y = grid_y + j;
                        
                        with (ds_grid_get_ext(_posgrid, _x, _y))
                        {
                            if (object_is(object_index, 3804))
                                _is_break = true;
                        }
                        
                        if (_is_break)
                            break;
                    }
                }
                
                if (!_is_break)
                    _points -= 2;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Summon_Blood_Golem: function()
        {
            var _points = 0;
            
            if (summon_entity_count == 3)
                return 0;
            
            var _instance_target = target;
            var _side = scr_tile_around_target(_instance_target, 1, 1, true, true);
            
            if (array_length(_side))
            {
                skill_summon_x = _instance_target.x + _side[0];
                skill_summon_y = _instance_target.y + _side[1];
                
                if (!scr_pat_prototype(skill_summon_x, skill_summon_y, 0, 0))
                {
                    _points += 2;
                    var _target = scr_enemy_find_ally_target(false, false, VSN, false, true, true);
                    
                    if (!_target)
                        _points += 4;
                }
            }
            else
            {
                _points = -20;
            }
            
            return _points;
        },
        
        Swipe: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Swipe") * 1);
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            if (scr_instance_exists_in_list(2928))
                _points -= 20;
            
            return _points;
        },
        
        Bloodletting: function()
        {
            var _points = 0;
            _points += 2;
            var owner = id;
            var _skill_bleed_chance = 15 + (2 * owner.AGL);
            var _caster_bleed_chance = Bleeding_Chance;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5935))
                    _points += 2;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
                
                if (Bleeding_Resistance > (_skill_bleed_chance + _caster_bleed_chance))
                    _points -= 6;
            }
            
            _points += (scr_unit_skill_count(id, true) * 2);
            return _points;
        },
        
        Blood_Craze: function()
        {
            var _points = 0;
            _points = 0;
            
            if (HP < (max_hp * 0.5))
                _points += 50;
            
            if (scr_tile_distance(id, target) > 1)
                _points = -200;
            else if (scr_instance_exists_in_list(6127))
                _points = -200;
            
            return _points;
        },
        
        Willing_Sacrifice: function()
        {
            var _points = 0;
            _points = 0;
            
            if (HP > (max_hp * 0.1))
                _points += 50;
            
            if (!is_damage_taken)
                _points -= 200;
            
            return _points;
        },
        
        Blood_Puddle: function()
        {
            var _points = 0;
            _points += 2;
            return _points;
        },
        
        Blood_Clot: function()
        {
            var _points = 0;
            _points += 2;
            return _points;
        },
        
        Summon_Zombie: function()
        {
            var _points = 0;
            _points += 2;
            return _points;
        },
        
        Unholy_Ritual: function()
        {
            var _points = 0;
            _points += 2;
            return _points;
        },
        
        Corpse_Devourment: function()
        {
            var _points = 0;
            var _target = scr_enemy_find_corpse("can_resurrect");
            
            if (_target && HP < (max_hp * 0.85))
                _points += 10;
            
            return _points;
        },
        
        Backwards_Dash: function()
        {
            var _points = 0;
            var _is_archont = false;
            
            if (object_index == o_proselyte_bloodhunter)
            {
                _points += (scr_enemy_skill_hp_points(20) * 1);
                
                if (scr_unit_skill_cd("Wicked_Hunt", false, id))
                    _points += 2;
                
                with (target)
                {
                    if (scr_unit_pattern(id) != 2)
                    {
                        var _distance = scr_tile_distance(id, other.id);
                        
                        if (_distance <= 1)
                            _points -= 10;
                    }
                }
            }
            else
            {
                _is_archont = true;
                
                if (scr_chance_value(33) && scr_tile_distance(id, target) < 2)
                    _points += 3;
            }
            
            if (_points > 0)
            {
                jumpCoordsArray = scr_get_back_tiles(id, target, 2);
                
                if (is_array(jumpCoordsArray))
                {
                    if (jumpCoordsArray[0] == x && jumpCoordsArray[1] == y)
                        _points = 0;
                    else if (_is_archont && jumpCoordsArray[1] > 754)
                        _points = 0;
                }
                else
                {
                    _points = 0;
                }
            }
            
            return _points;
        },
        
        Bestial_Charge: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 2);
            }
            
            if (scr_unit_skill_bestial_charge_line_collision(id, target))
                _points -= 20;
            
            return _points;
        },
        
        Phantom_Bats: function()
        {
            var _points = 0;
            _points = 2;
            
            if (scr_tile_distance(id, target) == 1)
                _points -= 20;
            
            return _points;
        },
        
        Troll_Clout: function()
        {
            var _points = 0;
            _points = 0;
            
            if (scr_tile_distance_min(target, id) <= 1)
                _points += 3;
            
            return _points;
        },
        
        Rock_Toss: function()
        {
            var _points = 0;
            _points = 0;
            var _distance = scr_tile_distance_min(target, id);
            
            if (_distance >= 3 && _distance <= VSN)
                _points += 5;
            
            return _points;
        },
        
        Deafening_Roar: function()
        {
            var _points = 0;
            _points = 0;
            var _distance = scr_tile_distance_min(target, id);
            
            if (_distance >= 3 && _distance <= 6)
                _points += 4;
            
            return _points;
        },
        
        Shockwave: function()
        {
            var _points = 0;
            _points += 4;
            return _points;
        },
        
        Troll_Regeneration: function()
        {
            var _points = 0;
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
            
            if ((HP < (max_hp * 0.6) || _debuff_count >= 3 || _debuff_duration >= 20) && target.HP > (target.max_hp * 0.3) && scr_tile_distance_min(target, id) >= 2)
                _points += 6;
            
            return _points;
        },
        
        Mighty_Swing: function()
        {
            var _points = 0;
            var _enemy_near = scr_enemy_count_around(1) > 0;
            
            if (_enemy_near)
            {
                _points += scr_skill_branch_points("2hmace", true, 2);
                var _attack_skills_on_kd = scr_unit_skill_count(id, true, -4, "Attack");
                var _attack_skills_no_kd = scr_unit_skill_count(id, false, -4, "Attack");
                _points += (_attack_skills_on_kd * 2);
                
                if ((_attack_skills_on_kd + _attack_skills_no_kd) == 0)
                    _points += 2;
            }
            else if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611))
            {
                _points -= 20;
            }
            
            var _target_validate = false;
            
            with (target)
            {
                _target_validate = (scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5925)) || scr_unit_near_count(x, y, false, other.id);
                _target_validate = _target_validate && scr_tile_distance(id, other.id) <= 1;
            }
            
            if (scr_unit_skill_cd("Skull_Crusher", false, id) && scr_tile_distance(id, target) <= scr_enemy_skill_range_get("Skull_Crusher", id) && scr_use_skill_or_not("Skull_Crusher", target, false))
                _points += 18;
            
            if (_target_validate)
                _points += 8;
            
            if (scr_instance_exists_in_list(6085))
                _points += 1;
            
            if (scr_instance_exists_in_list(6084))
                _points -= 20;
            
            if (HP < (max_hp * 0.3))
                _points -= 10;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 10;
                
                if (scr_tile_distance(id, other.id) > 1)
                    _points -= 10;
            }
            
            return _points;
        },
        
        Unstoppable_Force: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Unstoppable_Force") * 1);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Unstoppable_Force") * 2);
            
            if (scr_instance_exists_in_list(6084))
                _points += 4;
            
            if (scr_instance_exists_in_list(6085))
                _points += 1;
            
            if (scr_unit_skill_cd("Mighty_Swing", false, id))
                _points -= 2;
            
            with (target)
            {
                if (scr_collision_behind_target(id, other.id, true))
                    _points += 2;
                
                var owner = other.id;
                
                if (Knockback_Resistance > (other.Knockback_Resistance + math_round(50 + (2 * owner.STR))))
                    _points -= 6;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
                
                if (instance_position((grid_x + 0.5) * 26, (grid_y + 0.5) * 26, o_forceful_slam_mark) != -4)
                    _points -= 20;
            }
            
            return _points;
        },
        
        Mayhem: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("2hmace");
            return _points;
        },
        
        Forceful_Slam: function()
        {
            var _points = 0;
            _points += 1;
            
            if (scr_instance_exists_in_list(6084))
                _points += 5;
            
            if (scr_instance_exists_in_list(6085))
                _points += 1;
            
            if (scr_unit_skill_cd("Mighty_Swing", false, id))
                _points -= 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5922))
                    _points += 2;
                
                if (scr_instance_exists_in_list(5918))
                    _points += 4;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Skull_Crusher: function()
        {
            var _points = 0;
            var _range = scr_get_value_Dmap("Skull_Crusher", "Base_Range");
            
            if (scr_instance_exists_in_list(6084))
                _range++;
            
            scr_skill_set_value("Skull_Crusher", "Range", _range);
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 2);
                
                if (Head_DEF < 10)
                    _points += 2;
                
                if (scr_wound_part_exists("head"))
                    _points += 1;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            if (scr_instance_exists_in_list(6084))
                _points += 4;
            
            if (scr_instance_exists_in_list(6085))
                _points += 1;
            
            if (scr_unit_skill_cd("Mighty_Swing", false, id))
                _points -= 2;
            
            return _points;
        },
        
        Wide_Cut: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                if (scr_tile_distance(id, other.id) == 2)
                    _points += 2;
            }
            
            if (scr_instance_exists_in_list(6088))
                _points += 1;
            
            if (scr_instance_exists_in_list(3362))
                _points -= 20;
            
            if (!scr_can_interract_path(target, id, scr_enemy_skill_range_get("Wide_Cut", id)))
                _points -= 20;
            
            return _points;
        },
        
        Dismember: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                _points += (scr_wound_count() * 4);
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            if (scr_instance_exists_in_list(6088))
                _points += 1;
            
            return _points;
        },
        
        Reign_in_Blood: function()
        {
            var _points = 0;
            _points += 1;
            
            with (target)
            {
                _points += (scr_wound_count() * 1);
                _points += (scr_bleed_count() * 2);
                _points += (scr_enemy_skill_hp_points(20) * 2);
            }
            
            if (scr_instance_exists_in_list(6088))
                _points += 1;
            
            return _points;
        },
        
        Rampage: function()
        {
            var _points = 0;
            _points = scr_skill_AI_buff_skill("2haxe");
            return _points;
        },
        
        Killing_Swing: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Killing_Swing") * 1);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Killing_Swing") * 2);
            
            with (target)
                _points += (scr_wound_count() * 2);
            
            if (scr_instance_exists_in_list(6088))
                _points += 1;
            
            return _points;
        },
        
        Lion_Charge: function()
        {
            var _points = 0;
            var _target_near = false;
            var _target_pattern = scr_unit_pattern(target);
            var _target_mage_or_ranged = _target_pattern == 1 || _target_pattern == 0;
            _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                {
                    _points += (_distance * 1);
                    
                    if (_target_mage_or_ranged)
                        _points += (_distance * 1);
                }
                
                _target_near = _distance <= 1;
            }
            
            var _back_points = 0;
            
            if (scr_unit_skill_cd("Primal_Aether", false, id))
                _back_points += 2;
            
            if (scr_unit_skill_cd("Vengeance_of_the_Dead", false, id))
                _back_points += 2;
            
            if (scr_unit_skill_cd("Animated_Servant", false, id))
                _back_points += 4;
            
            if (!ds_list_empty(lock_spells))
                _back_points = 0;
            
            if (_target_pattern == 2)
                _points += (scr_enemy_skill_hp_points(20) * 1);
            
            if (_target_mage_or_ranged && _target_near)
                _points -= 4;
            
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
            
            if (is_array(jumpCoordsArray) && array_length(jumpCoordsArray) > 0)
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
                    var _manticore_id = id;
                    var _placelist = placelist;
                    var _grid_x = jumpCoordsArray[0] div 26;
                    var _grid_y = jumpCoordsArray[1] div 26;
                    var _count = array_length(placelist);
                    
                    with (o_controller)
                    {
                        for (var i = 0; i < _count; i += 2)
                        {
                            if (astar_get_cell(newgrid, _placelist[i] + _grid_x, _placelist[i + 1] + _grid_y) == -1 || scr_enemy_tile_priority(_manticore_id, _placelist[i] + _grid_x, _placelist[i + 1] + _grid_y, true) < 0)
                            {
                                _points = -20;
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
            
            return _points;
        },
        
        Primal_Aether: function()
        {
            var _points = 0;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5916))
                    _points += 8;
            }
            
            _points += (scr_unit_skill_count(id, true) * 1);
            return _points;
        },
        
        Vengeance_of_the_Dead: function()
        {
            var _points = 0;
            _points += 5;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5916))
                    _points += 10;
            }
            
            return _points;
        },
        
        Animated_Servant: function()
        {
            var _points = 0;
            _points += 8;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1)
                    _points -= 4;
            }
            
            return _points;
        },
        
        Bone_Fires: function()
        {
            var _points = 0;
            _points = 0;
            var _skeleton_count = 0;
            
            with (o_skeleton_manticore)
            {
                if (scr_tile_distance(id, 5376) == 1)
                    _skeleton_count++;
            }
            
            if (_skeleton_count >= 2)
                _points += 20;
            
            return _points;
        },
        
        Deadly_Tail: function()
        {
            var _points = 0;
            _points += 4;
            return _points;
        },
        
        Seal_of_Finesse: function()
        {
            var _points = 0;
            
            if (Backfire_Damage > 40)
                _points += 4;
            
            return _points;
        },
        
        Seal_of_Power: function()
        {
            var _points = 0;
            _points += 1;
            var _spells_array = scr_unit_skill_count(id, false, -4, -4, "spell", -4, true);
            var _spells_count = array_length(_spells_array);
            _points += (_spells_count * 2);
            var _target_distance = scr_tile_distance(id, target);
            var _target_out_of_range = true;
            
            for (var i = 0; i < _spells_count; i++)
            {
                var _spell_range = scr_enemy_skill_range_get(_spells_array[i], id);
                
                if (_target_distance < _spell_range)
                {
                    _target_out_of_range = false;
                    break;
                }
            }
            
            if (_target_out_of_range)
                _points -= 14;
            
            if (scr_instance_exists_in_list(7518))
                _points -= 20;
            
            if (HP < (max_hp * 0.5))
                _points -= 6;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            return _points;
        },
        
        Seal_of_Cleansing: function()
        {
            var _points = 0;
            var _target_points = 0;
            var _target = target;
            
            if (_target)
            {
                var _zone_array = scr_unit_skill_aoe_zone_array(id, _target, "Seal_of_Cleansing");
                var _zone_count = array_length(_zone_array);
                
                for (var i = 0; i < _zone_count; i++)
                {
                    with (_zone_array[i])
                    {
                        if (object_is(object_index, 5473))
                            _points += 3;
                        
                        if (!object_is(object_index, 3804))
                            continue;
                        
                        if (isFakeMob)
                            continue;
                        
                        if (id == other.id)
                            continue;
                        
                        if (id == _target)
                            continue;
                        
                        _points += (scr_instance_in_list(5904, buffs, 0) * 2);
                        _points += (scr_instance_in_list(5903, buffs, 0) * 2);
                        _points -= (scr_instance_in_list(6051, buffs, 0) * 1);
                        _points -= (scr_instance_in_list(6052, buffs, 0) * 1);
                        
                        if (scr_instance_exists_in_list(3362))
                            _points += 10;
                    }
                }
                
                with (_target)
                {
                    if (scr_instance_exists_in_list(3045))
                        _target_points -= 10;
                }
            }
            
            var _target_self = id;
            var _points_self = 0;
            _points_self += (scr_instance_in_list(5904, buffs, 0) * 2);
            _points_self += (scr_instance_in_list(5903, buffs, 0) * 2);
            _points_self -= (scr_instance_in_list(6052, buffs, 0) * 1);
            _points_self -= (scr_instance_in_list(6051, buffs, 0) * 1);
            
            if (scr_instance_exists_in_list(3045))
                _points_self += 10;
            
            if (scr_aoe_escape_mark_check(x div 26, y div 26, false))
                _points_self += 4;
            
            var _target_ally = scr_enemy_find_ally_target(false, false);
            
            with (_target_ally)
            {
                _points -= 2;
                _points += (scr_instance_in_list(5904, buffs, 0) * 2);
                _points += (scr_instance_in_list(5903, buffs, 0) * 2);
                _points -= (scr_instance_in_list(6051, buffs, 0) * 1);
                _points -= (scr_instance_in_list(6052, buffs, 0) * 1);
                
                if (scr_instance_exists_in_list(3045))
                    _points += 10;
                
                if (scr_aoe_escape_mark_check(x div 26, y div 26, false))
                    _points += 4;
            }
            
            if (_points > _points_self)
                _target_self = _target_ally;
            else
                _target_self = id;
            
            if (_target_points >= _points)
            {
                _points = _target_points;
                skill_target = target;
            }
            else
            {
                skill_target = _target_self;
            }
            
            return _points;
        },
        
        Seal_of_Reflection: function()
        {
            var _points = 0;
            var _target_distance = scr_tile_distance(id, target);
            var _target_pattern = scr_unit_pattern(target);
            
            if (_target_pattern == 1 || _target_pattern == 0)
            {
                if (_target_distance > 2 && _target_distance < 7)
                    _points += 4;
            }
            
            if (_target_pattern == 2)
            {
                if (_target_distance > 2 && _target_distance < 4)
                    _points += 4;
                
                if (_target_distance == 1)
                    _points += 8;
            }
            
            _points += (scr_unit_skill_count(target, false, -4, -4, "spell", "Target Point") * 3);
            
            if (HP < (max_hp * 0.5))
            {
                if (scr_enemy_count_around(1) > 0)
                    _points -= 6;
            }
            
            return _points;
        },
        
        Seal_of_Shackles: function()
        {
            var _points = 0;
            _points = 2;
            _points += (scr_unit_skill_count(target, false) * 1);
            _points += (scr_unit_skill_count(target, false, -4, -4, -4, "spell") * 1);
            var _enemy_near = scr_enemy_count_around(1);
            
            if (_enemy_near > 0)
                _points -= 4;
            
            if (HP < (max_hp * 0.5))
            {
                if (_enemy_near > 0)
                    _points -= 6;
            }
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 10;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Runic_Boulder: function()
        {
            var _points = 0;
            _points += 1;
            
            if (scr_unit_skill_cd("Stone_Spikes", false, id))
                _points += 2;
            
            if (scr_unit_skill_cd("Earth_Quake", false, id))
                _points += 2;
            
            if (scr_unit_skill_cd("Stone_Armor", false, id))
                _points += 2;
            
            if (scr_collision_behind_target(target))
                _points += 2;
            
            with (o_b_runic_power)
            {
                if (stage > 2)
                    _points -= 6;
            }
            
            var _runic_boulder = scr_unit_boulder_find(target, false);
            
            if (instance_exists(_runic_boulder))
            {
                var _in_geo_aoe = false;
                var _skills_geo = scr_unit_skill_count(id, false, "geomancy", -4, -4, "Target Object", true, true);
                var _skills_geo_count = array_length(_skills_geo);
                
                for (var i = 0; i < _skills_geo_count; i++)
                {
                    if (scr_unit_skill_aoe_zone_target(id, target, _skills_geo[i]))
                    {
                        _in_geo_aoe = true;
                        break;
                    }
                }
                
                if (_in_geo_aoe)
                    _points -= 20;
                
                if (scr_tile_distance(_runic_boulder, target) <= 1)
                    _points -= 10;
            }
            
            if (HP < (max_hp * 0.5) && scr_unit_near_count(x, y, false, id, false) > 0)
                _points -= 2;
            
            if (MP < (max_mp * 0.2))
                _points -= 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            var _sub_points = 0;
            
            if (scr_unit_skill_cd("Boulder_Toss", false, id))
            {
                var _mp_boulder_toss = scr_get_value_Dmap("Boulder_Toss", "MP");
                var _mp_runic_boulder = scr_get_value_Dmap("Runic_Boulder", "MP");
                
                if (MP < (_mp_boulder_toss + _mp_runic_boulder))
                    _sub_points += 10;
            }
            
            if (scr_unit_skill_cd("Runic_Explosion", false, id))
                _sub_points += 10;
            
            if (HP > (max_hp * 0.75))
            {
                var _b_runic_power_val = false;
                
                with (scr_instance_exists_in_list(6097))
                    _b_runic_power_val = stage < 3;
                
                with (target)
                {
                    if (scr_tile_distance(id, other.id) < 3)
                        _sub_points += 8;
                }
            }
            
            if (_points > _sub_points)
            {
                var _tile = scr_tile_behind_collision(target.x, target.y);
                
                if (_tile != -4)
                {
                    if (!scr_enemy_line_of_sight(id, _tile[0] div 26, _tile[1] div 26, 5))
                        _tile = -4;
                }
                
                if (_tile != -4)
                {
                    jumpCoordsArray = [_tile[0] - target.x, _tile[1] - target.y];
                }
                else
                {
                    jumpCoordsArray = scr_tile_around_target(target, 1, 1, true, false, false, false, false, false, -1, true);
                    
                    if (array_length(jumpCoordsArray) == 0)
                    {
                        _points = -20;
                    }
                    else
                    {
                        var _check_x = target.x + jumpCoordsArray[0];
                        var _check_y = target.y + jumpCoordsArray[1];
                        
                        if (scr_tile_distance_xy(x, y, _check_x, _check_y) <= 1)
                            _points -= 20;
                    }
                }
            }
            else
            {
                _points = _sub_points;
                jumpCoordsArray = scr_tile_around_target(target, 4, 1, true, false, false, false, false, false, -1, true);
                
                if (array_length(jumpCoordsArray) == 0)
                {
                    _points = -20;
                }
                else
                {
                    var _check_x = target.x + jumpCoordsArray[0];
                    var _check_y = target.y + jumpCoordsArray[1];
                    
                    if (scr_tile_distance_xy(x, y, _check_x, _check_y) <= 1)
                        _points -= 20;
                }
            }
            
            return _points;
        },
        
        Stone_Armor: function()
        {
            var _points = 0;
            
            if (scr_unit_near_count(x, y, false, id, false) > 0)
                _points += 2;
            
            var _pattern_target = scr_unit_pattern(target);
            var _enemy_near = scr_unit_enemy_nearest(x, y);
            var _enemy_near_distance = 99999;
            
            with (_enemy_near)
                _enemy_near_distance = scr_tile_distance(id, other.id);
            
            if (_pattern_target == 2 && (_enemy_near_distance > 2 && _enemy_near_distance <= 4))
            {
                _points += 1;
                
                with (scr_instance_exists_in_list(6097))
                    _points += (stage * 1);
            }
            
            if (_pattern_target == 1 || _pattern_target == 0)
            {
                _points += (scr_enemy_skill_hp_points(20) * 1);
                
                if (scr_unit_skill_cd("Runic_Boulder", false, id))
                    _points -= 3;
                
                with (scr_instance_exists_in_list(6097))
                    _points += (stage * 1);
            }
            
            if (scr_instance_exists_in_list(6101))
                _points -= 20;
            
            return _points;
        },
        
        Stone_Spikes: function()
        {
            var _points = 0;
            var _runic_boulder = scr_unit_boulder_find();
            
            if (!instance_exists(_runic_boulder))
            {
                _points = -20;
            }
            else
            {
                var _target_boulder_near = scr_tile_distance(target, _runic_boulder) <= 1;
                _points += (scr_unit_skill_aoe_zone_enemy(id, _runic_boulder, "Stone_Spikes") * 2);
                _points -= (scr_unit_skill_aoe_zone_ally(id, _runic_boulder, "Stone_Spikes") * 2);
                
                if (_target_boulder_near)
                    _points += (scr_unit_skill_aoe_zone_target(id, _runic_boulder, "Earth_Quake") * 2);
                
                var _px = -1;
                var _py = -1;
                var _x = _runic_boulder.x;
                var _y = _runic_boulder.y;
                
                if (_target_boulder_near && scr_collision_behind_target(target, _runic_boulder, true))
                    _points += 4;
            }
            
            return _points;
        },
        
        Earth_Quake: function()
        {
            var _points = 0;
            var _runic_boulder = scr_unit_boulder_find();
            
            if (!instance_exists(_runic_boulder))
            {
                _points = -20;
            }
            else
            {
                var _target_in_aoe = scr_unit_skill_aoe_zone_target(id, _runic_boulder, "Earth_Quake") > 0;
                
                if (_target_in_aoe)
                {
                    _points += (scr_unit_skill_aoe_zone_enemy(id, _runic_boulder, "Earth_Quake") * 2);
                    _points -= (scr_unit_skill_aoe_zone_ally(id, _runic_boulder, "Earth_Quake") * 2);
                    _points -= (scr_unit_skill_aoe_zone_caster(id, _runic_boulder, "Earth_Quake") * 8);
                    
                    with (target)
                    {
                        if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(5916))
                            _points += 4;
                    }
                    
                    if (scr_tile_distance(target, _runic_boulder) <= 1)
                        _points += 2;
                }
            }
            
            return _points;
        },
        
        Boulder_Toss: function()
        {
            var _points = 0;
            var _runic_boulder = scr_unit_boulder_find();
            
            if (!_runic_boulder)
            {
                _points -= 20;
            }
            else
            {
                _points += 1;
                var _target_x = x;
                var _target_y = y;
                _points += (scr_unit_skill_aoe_zone_target(id, _runic_boulder, "Earth_Quake") * 2);
                
                with (target)
                {
                    _target_x = x;
                    _target_y = y;
                    var _distance = scr_tile_distance(id, _runic_boulder);
                    
                    if (_distance > 2)
                        _points += (_distance * 2);
                    
                    if (scr_tile_distance(id, _runic_boulder) == 1)
                        _points -= 10;
                    
                    if (scr_instance_exists_in_list(3362))
                        _points -= 20;
                }
                
                _points -= (scr_unit_on_segment_count(_runic_boulder.x, _runic_boulder.y, _target_x, _target_y, true, false) * 1);
                var _px = -1;
                var _py = -1;
                var _x = _runic_boulder.x;
                var _y = _runic_boulder.y;
                
                if (scr_collision_behind_target(target, _runic_boulder, true))
                    _points += 2;
                
                if (instance_exists(target) && scr_projectile_have_barriers(x, y, target.x, target.y))
                    _points = -20;
            }
            
            return _points;
        },
        
        Runic_Explosion: function()
        {
            var _points = 0;
            _points += 2;
            var _runic_boulder = scr_unit_boulder_find();
            
            if (!_runic_boulder)
            {
                _points -= 20;
            }
            else
            {
                var _target_in_aoe = scr_unit_skill_aoe_zone_target(id, _runic_boulder, "Runic_Explosion") > 0;
                _points += (scr_unit_skill_aoe_zone_enemy(id, _runic_boulder, "Runic_Explosion") * 2);
                _points -= (scr_unit_skill_aoe_zone_ally(id, _runic_boulder, "Runic_Explosion") * 2);
                _points -= (scr_unit_skill_aoe_zone_caster(id, _runic_boulder, "Runic_Explosion") * 10);
                
                if (_target_in_aoe)
                    _points += (scr_unit_skill_aoe_zone_target(id, _runic_boulder, "Earth_Quake") * 2);
                
                var _px = -1;
                var _py = -1;
                var _x = _runic_boulder.x;
                var _y = _runic_boulder.y;
                
                if (scr_tile_distance(target, _runic_boulder) <= 1 && scr_collision_behind_target(target, _runic_boulder, true))
                    _points += 4;
            }
            
            return _points;
        },
        
        Discharge: function()
        {
            var _points = 0;
            _points += 2;
            var _spell_count = scr_unit_skill_count(id, false, -4, -4, "spell");
            
            with (target)
            {
                var _resonance = scr_instance_exists_in_list(4934);
                var _impulse = scr_instance_exists_in_list(9587);
                
                if (!_resonance && !_impulse)
                    _points += (_spell_count * 2);
            }
            
            return _points;
        },
        
        Impulse: function()
        {
            var _points = 0;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Impulse") * 2);
            _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Impulse") * 1);
            var _spell_count = scr_unit_skill_count(id, false, -4, -4, "spell");
            
            with (target)
            {
                var _resonance = scr_instance_exists_in_list(4934);
                var _impulse = scr_instance_exists_in_list(9587);
                
                if (!_resonance && !_impulse)
                    _points += (_spell_count * 2);
            }
            
            return _points;
        },
        
        Short_Circuit: function()
        {
            var _points = 0;
            
            if (scr_tile_distance(id, target) <= VSN)
            {
                with (target)
                {
                    var _resonance = scr_instance_exists_in_list(4934);
                    var _impulse = scr_instance_exists_in_list(9587);
                    
                    if (_resonance || _impulse)
                        _points += 4;
                }
            }
            
            return _points;
        },
        
        Chain_Lightning: function()
        {
            var _points = 0;
            _points += 1;
            
            with (target)
            {
                var _resonance = scr_instance_exists_in_list(4934);
                var _impulse = scr_instance_exists_in_list(9587);
                
                if (_resonance || _impulse)
                    _points += 3;
            }
            
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587))
                        _points -= 2;
                }
            }
            
            if (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587))
                _points -= 2;
            
            return _points;
        },
        
        Tempest: function()
        {
            var _points = 0;
            _points -= 2;
            var _resonance = false;
            var _impulse = false;
            
            with (target)
            {
                _resonance = scr_instance_exists_in_list(4934);
                _impulse = scr_instance_exists_in_list(9587);
            }
            
            if (_resonance)
                _points += (_resonance.duration * 1);
            else if (_impulse)
                _points += (_impulse.duration * 1);
            
            return _points;
        },
        
        Brace_For_Impact: function()
        {
            var _points = 0;
            
            if (scr_enemy_count_around(1) == 0)
                _points -= 20;
            
            _points += (scr_enemy_skill_hp_points(20) * 1);
            
            with (target)
            {
                _points += scr_skill_branch_points("Attack", false, 1);
                _points += (math_round(CRT / 10) * 1);
                
                if (HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            return _points;
        },
        
        Unyielding_Defence: function()
        {
            var _points = 0;
            var _points_to_target = 1;
            
            if (scr_enemy_count_around(1))
                _points_to_target += 1;
            
            var _priority_current = scr_enemy_tile_priority(id, x, y);
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 2)
                    _points_to_target += 3;
                
                for (var i = -1; i <= 1; i++)
                {
                    for (var j = -1; j <= 1; j++)
                    {
                        var _cx = grid_x + i;
                        var _cy = grid_y + j;
                        var _priority = scr_enemy_tile_priority(other.id, _cx, _cy, true);
                        
                        if (_priority > _priority_current)
                        {
                            _points_to_target += 3;
                            break;
                        }
                    }
                }
            }
            
            _points_to_target += (scr_unit_skill_count(target, false, -4, "Attack") * 1);
            
            if (scr_instance_exists_in_list(2576))
                _points_to_target -= 20;
            
            if (last_range_damage <= 1)
                _points_to_target += 2;
            
            if (scr_unit_pattern_shoot_mage(target))
                _points_to_target += (scr_enemy_skill_hp_points(20) * 2);
            
            var _points_from_target = 0;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points_from_target -= 10;
            }
            
            _points_from_target += (scr_enemy_skill_hp_points(20) * 2);
            
            if (scr_enemy_skill_bleed_bandage())
                _points_from_target += 3;
            
            if (scr_enemy_skill_wound_splint())
                _points_from_target += 3;
            
            if (scr_enemy_skill_hp_essence())
                _points_from_target += 6;
            
            if (scr_unit_pattern_shoot_mage(target))
                _points_from_target -= 20;
            
            if (_points_to_target > _points_from_target)
            {
                _points = _points_to_target;
                skill_move_coords = scr_get_back_tiles(id, target, 1);
            }
            else
            {
                _points = _points_to_target;
                skill_move_coords = scr_get_back_tiles(id, target, 1, true);
            }
            
            var _next_validate = scr_grid_next_validate(grid_x, grid_y, skill_move_coords[0] div 26, skill_move_coords[1] div 26);
            
            if (((skill_move_coords[0] div 26) == (x div 26) && (skill_move_coords[1] div 26) == (y div 26)) || !_next_validate)
                _points = -20;
            
            return _points;
        },
        
        Active_Defence: function()
        {
            var _points = 0;
            _points += 2;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Active_Defence") * 1);
            
            if (!isUndead)
                _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Active_Defence") * 2);
            
            if (Armor_Type == "Heavy")
                _points += (scr_enemy_skill_mp_points(25) * 1);
            
            if (scr_unit_pattern(target) == 1)
                _points -= 20;
            
            return _points;
        },
        
        Battering_Ram: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 3);
            }
            
            return _points;
        },
        
        Baleful_Glow: function()
        {
            var _points = 0;
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 20;
            
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            
            if (_ally_count == 0)
            {
                _points -= 20;
            }
            else
            {
                var _ally = -4;
                
                for (var i = 0; i < _ally_count; i++)
                {
                    var _is_break = true;
                    
                    with (_ally_array[i])
                    {
                        if (!scr_instance_exists_in_list(2029) && HP >= (max_hp * 0.15))
                            _ally = id;
                    }
                    
                    if (_is_break)
                        break;
                }
                
                if (_ally == -4)
                {
                    _points = -20;
                }
                else
                {
                    _points += 4;
                    _points += (scr_unit_skill_count(id, false) * 1);
                    skill_target = _ally;
                }
            }
            
            return _points;
        },
        
        Befoul_the_Remains: function()
        {
            var _points = 0;
            var _tile = scr_tile_around_target(target, 1, 1, true, false, true);
            
            if (!array_length(_tile))
            {
                _points = -20;
            }
            else
            {
                _points += 2;
                
                with (target)
                {
                    if (HP < (max_hp * 0.5))
                        _points += 4;
                }
                
                if (scr_unit_skill_cd("Dark_Ressurection", false, id))
                    _points += 4;
                
                if (scr_unit_skill_cd("Elder_Ritual_of_Resurrection", false, id))
                    _points += 6;
            }
            
            return _points;
        },
        
        Final_Stand: function()
        {
            var _points = 0;
            _points = 0;
            var _corpse_count = scr_enemy_find_corpse("can_resurrect", "undead", 30, 3863, false, true, true);
            
            if (_corpse_count > 0)
                _points += (_corpse_count * 2);
            else
                skill_target = -4;
            
            return _points;
        },
        
        Strangling_Grasp: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 2);
                
                if (scr_instance_exists_in_list(5929) || scr_instance_exists_in_list(2078))
                    _points += 8;
            }
            
            return _points;
        },
        
        Deadly_Premonition: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5405) || scr_instance_exists_in_list(3362))
                    _points = -20;
            }
            
            if (_points > 0)
            {
                _points += (scr_unit_skill_count(target, false, -4, "Attack", -4) * 1);
                _points += (scr_unit_skill_count(target, false, -4, -4, "spell") * 1);
                _points += (scr_unit_skill_count(id, true) * 1);
                
                if (HP < (max_hp * 0.3))
                    _points -= 6;
            }
            
            return _points;
        },
        
        Wraith_Summoning: function()
        {
            var _points = 0;
            _points += 1;
            var _harvested_essence_check = false;
            
            with (scr_instance_exists_in_list(8820))
            {
                _points += 2;
                
                if (stage > 1)
                    _points += ((stage - 1) * 4);
                
                if (stage < 3)
                    _harvested_essence_check = true;
            }
            
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            var _ally_check = false;
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (HP > (max_hp * 0.06))
                    {
                        _ally_check = true;
                        break;
                    }
                }
            }
            
            if (_ally_count == 0)
                _points += 2;
            else if (_harvested_essence_check && _ally_check && scr_unit_skill_cd("Essence_Leech", false, id))
                _points -= 10;
            
            return _points;
        },
        
        Essence_Leech: function()
        {
            var _points = 0;
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            var _ally = -4;
            
            for (var i = 0; i < _ally_count; i++)
            {
                var _is_break = false;
                
                with (_ally_array[i])
                {
                    if (HP > (max_hp * 0.06))
                    {
                        _is_break = true;
                        _ally = id;
                    }
                }
                
                if (_is_break)
                    break;
            }
            
            if (_ally == -4)
            {
                _points -= 20;
                skill_target = -4;
            }
            else
            {
                skill_target = _ally;
                _points += 2;
                _points += (scr_enemy_skill_hp_points(20) * 2);
                
                if (scr_unit_skill_cd("Wraith_Summoning", false, id))
                    _points += 10;
                
                with (scr_instance_exists_in_list(8820))
                {
                    if (stage >= 3)
                        _points -= 20;
                }
                
                with (target)
                {
                    if (HP < (max_hp * 0.3))
                        _points -= 10;
                }
                
                if (state != "attack" && state != "npc combat")
                    _points = -20;
            }
            
            return _points;
        },
        
        Elder_Ritual_of_Resurrection: function()
        {
            var _points = 0;
            _points = 0;
            
            with (o_corpse)
            {
                if (is_busy)
                    continue;
                
                if (typeID != "undead")
                    continue;
                
                if (!can_resurrect)
                    continue;
                
                if (scr_pat_prototype(x, y, 0, 0))
                    continue;
                
                if (scr_tile_distance(id, other.id) > 6)
                    continue;
                
                _points += 2;
            }
            
            return _points;
        },
        
        Darkbolt: function()
        {
            var _points = 0;
            _points += 2;
            var _target_x = -1;
            var _target_y = -1;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
            }
            
            if (x != -1)
                _points -= (scr_unit_on_segment_count(x, y, _target_x, _target_y, true) * 2);
            
            _points += (scr_enemy_skill_mp_points(20) * 1);
            return _points;
        },
        
        Dark_Blessing: function()
        {
            var _points = 0;
            _points += 1;
            var _ally = scr_enemy_find_ally_target(false, true, VSN, false, true, true);
            
            if (_ally && _ally != id)
            {
                with (_ally)
                {
                    var _dark_blessing = scr_instance_exists_in_list(6120);
                    
                    if (!_dark_blessing)
                    {
                        _points += 2;
                    }
                    else if (_dark_blessing.stage < 3)
                    {
                        _points += 1;
                        
                        if (_dark_blessing.duration < 4)
                            _points += 1;
                    }
                    
                    _points += (scr_enemy_skill_hp_points(25) * 1);
                    
                    if (HP < (max_hp * 0.1) && scr_instance_exists_in_list(5944))
                        _points += 2;
                }
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 4;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            if (HP < (max_hp * 0.3))
                _points -= 10;
            
            return _points;
        },
        
        Dark_Ressurection: function()
        {
            var _points = 0;
            var _target = target;
            var _tier = -1;
            var _corpse = -4;
            
            with (o_corpse)
            {
                if (!scr_enemy_vision_check(id, other.id))
                    continue;
                
                if (is_busy)
                    continue;
                
                if (typeID != "undead")
                    continue;
                
                if (!can_resurrect)
                    continue;
                
                if (scr_pat_prototype(x, y, 0, 0))
                    continue;
                
                if (Tier > _tier)
                {
                    _tier = Tier;
                    _corpse = id;
                }
            }
            
            if (_corpse != -4)
            {
                _points += 3;
                
                if (scr_tile_distance(_corpse, _target) == 1)
                    _points += 2;
            }
            
            skill_target = _corpse;
            return _points;
        },
        
        Sign_of_Darkness: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1)
                    _points += 2;
                
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5925))
                    _points += 4;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Curse: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                
                with (scr_instance_exists_in_list(5929))
                {
                    _points -= 10;
                    
                    if (stage >= 2 && duration < 4)
                        _points += 12;
                }
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 2;
            
            return _points;
        },
        
        Curse_of_Weakness: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                
                if (is_player())
                    _points += (math_floor(scr_atr("Pain") / 10) * 1);
                else
                    _points += (math_floor(Pain / 10) * 1);
                
                if (scr_instance_exists_in_list(2078))
                    _points -= 10;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            if (scr_enemy_count_around(1) > 0)
            {
                _points -= 1;
                
                if (HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            return _points;
        },
        
        Dissipation: function()
        {
            var _points = 0;
            _points += (scr_enemy_skill_hp_points(20) * 1);
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Grave_Cold: function()
        {
            var _points = 0;
            _points += 2;
            _points += (scr_unit_skill_aoe_zone_enemy(id, target, "Grave_Cold") * 2);
            return _points;
        },
        
        Necrophagy: function()
        {
            var _points = 0;
            _points += (scr_enemy_skill_hp_points(20) * 1);
            var _corpse = scr_enemy_find_corpse("blood_ext", "", 1, -4, true);
            
            if (_corpse)
                _points += 1;
            
            if (object_index == o_ghoul_large || object_index == o_ghoul_large_quest)
                _points += 1;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1)
                {
                    if (HP < (max_hp * 0.3))
                        _points -= 3;
                }
            }
            
            if (!_corpse)
                _points = -20;
            
            return _points;
        },
        
        Bone_Throw: function()
        {
            var _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 2);
                
                if (scr_instance_exists_in_list(5920))
                    _points += 4;
            }
            
            return _points;
        },
        
        Death_Touch: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_enemy_skill_hp_points(20) * 2);
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            var _ally_sacrifice = false;
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (HP < max_hp)
                        _points += 1;
                    
                    if (!_ally_sacrifice && HP < (max_hp * 0.2) && scr_instance_exists_in_list(5944))
                        _ally_sacrifice = true;
                }
            }
            
            if (_ally_sacrifice)
                _points += 6;
            
            with (target)
            {
                if (HP < (max_hp * 0.5))
                    _points += 2;
            }
            
            return _points;
        },
        
        Soul_Sacrifice: function()
        {
            var _points = 0;
            skill_target = -4;
            var _ally_array = scr_enemy_find_ally_target(true, false);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                var _ally = _ally_array[i];
                
                if (_ally.HP < (_ally.max_hp * 0.2) && scr_tile_distance(_ally, target) == 1 && !scr_instance_exists_in_list(5944, _ally.buffs) && !isMiniboss)
                {
                    _points += 10;
                    skill_target = _ally;
                    break;
                }
            }
            
            return _points;
        },
        
        Sigil_Of_Binding: function()
        {
            var _points = 0;
            
            if (!visible && instance_exists(o_binding_sigil))
                return 0;
            
            skill_target = -4;
            var _ally_pattern_points_given = false;
            var _ally_distance = 9999999;
            var _ally_array = scr_enemy_find_ally_target(true, false);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                var _ally = _ally_array[i];
                
                if (!instance_is(_ally, 3994))
                {
                    if (!_ally_pattern_points_given && scr_unit_pattern_shoot_mage(target))
                    {
                        _points += 2;
                        _ally_pattern_points_given = true;
                    }
                    
                    var _distance = scr_tile_distance(_ally, target);
                    
                    if (_distance < _ally_distance)
                    {
                        skill_target = _ally;
                        _ally_distance = _distance;
                    }
                    else if (_ally.mob_category1 == "Tank" || _ally.mob_category1 == "Assassin" || _ally.mob_category1 == "Melee" || _ally.mob_category2 == "Tank" || _ally.mob_category2 == "Assassin" || _ally.mob_category2 == "Melee")
                    {
                        skill_target = _ally;
                        _ally_distance = _distance;
                    }
                }
            }
            
            var _can_use = false;
            
            if (skill_target != -4)
            {
                _can_use = true;
                _points += 2;
                
                if (scr_tile_distance(skill_target, target) == 1)
                    _points += 4;
                
                if (skill_target.HP < (skill_target.max_hp * 0.2))
                    _points -= 6;
                
                if (scr_instance_exists_in_list(6128))
                    _can_use = false;
                
                with (skill_target)
                {
                    if (scr_instance_exists_in_list(6128))
                        _can_use = false;
                }
                
                with (target)
                {
                    if (HP < (max_hp * 0.3))
                        _points -= 10;
                }
                
                if (scr_enemy_count_around(1) > 0)
                {
                    _points += 4;
                    
                    if (HP < (max_hp * 0.3))
                        _points -= 10;
                }
            }
            
            if (!_can_use)
                _points = -20;
            
            return _points;
        },
        
        False_Promises: function()
        {
            var _points = 0;
            _points += 1;
            var _target = scr_enemy_find_ally_target(false, true, VSN, true);
            
            if (_target && _target != id)
            {
                with (_target)
                {
                    if (scr_enemy_count_around(1) > 0)
                        _points += 2;
                    
                    if (scr_instance_exists_in_list(6107))
                        _points -= 2;
                }
            }
            
            with (target)
            {
                if (HP < (max_hp * 0.3) && scr_tile_distance(id, other.id) == 1)
                    _points -= 10;
            }
            
            if (HP < (max_hp * 0.3))
                _points -= 10;
            
            return _points;
        },
        
        Instigate: function()
        {
            var _points = 0;
            var _target = scr_enemy_find_ally_target(false, true, VSN, true);
            
            if (_target && _target != id)
            {
                _points += (scr_enemy_skill_hp_points(20, _target) * 1);
                _points += (scr_enemy_skill_mp_points(33, _target) * 1);
                var _size = ds_list_size(_target.buffs);
                
                for (var i = 0; i < _size; i++)
                {
                    with (ds_list_find_value(buffs, i))
                    {
                        if (object_is_ancestor(object_index, o_buff_maneuver) || object_is_ancestor(object_index, o_buff_stance))
                            _points += 1;
                    }
                }
                
                _points += (scr_skills_enemy_cd_count(id, false) * 1);
                
                if (scr_enemy_count_around(1) > 0)
                    _points -= 10;
                
                with (target)
                {
                    if (HP < (max_hp * 0.3))
                        _points -= 10;
                }
            }
            
            return _points;
        },
        
        Drums_Of_War: function()
        {
            var _points = 0;
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            _points += (_ally_count * 1);
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (morale_value < 50)
                        _points += 1;
                    
                    _points += (scr_unit_skill_count(id, true, -4, "Charge") * 1);
                    _points += (scr_unit_skill_count(id, true, -4, "Maneuver") * 1);
                }
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 10;
            
            if (_ally_count == 0)
            {
                with (target)
                {
                    if (scr_tile_distance(id, other.id) >= 5)
                        _points += 4;
                }
            }
            
            return _points;
        },
        
        Torch_Strike: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5916))
                    _points += 4;
            }
            
            return _points;
        },
        
        Drink_Potion: function()
        {
            var _points = 0;
            _points += 1;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 2 && _distance <= 6)
                    _points += 4;
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 10;
            
            if (HP < (max_hp * 0.5))
                _points -= 3;
            
            return _points;
        },
        
        Throw_Dagger: function()
        {
            var _points = 0;
            var _x1 = x;
            var _y1 = y;
            var _x2 = x;
            var _y2 = y;
            
            with (target)
            {
                _x2 = x;
                _y2 = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 3);
            }
            
            _points -= (scr_unit_on_segment_count(_x1, _y1, _x2, _y2, true, false) * 4);
            var owner = id;
            
            if (scr_shoot_target_miss_chance(target, id, 70 + owner.PRC, false) < 25)
                _points -= 15;
            
            return _points;
        },
        
        Throw_Axe: function()
        {
            var _points = 0;
            var _x1 = x;
            var _y1 = y;
            var _x2 = x;
            var _y2 = y;
            
            with (target)
            {
                _x2 = x;
                _y2 = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 3);
            }
            
            _points -= (scr_unit_on_segment_count(_x1, _y1, _x2, _y2, true, false) * 4);
            var owner = id;
            
            if (scr_shoot_target_miss_chance(target, id, 50 + owner.PRC, false) < 25)
                _points -= 15;
            
            return _points;
        },
        
        Throw_Caltrop: function()
        {
            var _points = 0;
            var _is_ranged = scr_unit_pattern(id) == 0;
            var _ally_in_VSN = scr_enemy_find_ally_target(false, false, VSN, false, true, true);
            _ally_in_VSN = instance_is(_ally_in_VSN, 3804);
            var _x1 = x;
            var _y1 = y;
            var _x2 = x;
            var _y2 = y;
            
            with (target)
            {
                _x2 = x;
                _y2 = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1 && scr_unit_pattern(id) == 2)
                {
                    _points += (_distance * 1);
                    
                    if (!_ally_in_VSN && _is_ranged)
                        _points += 5;
                }
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            _points -= (scr_unit_on_segment_count(_x1, _y1, _x2, _y2, true, false) * 1);
            
            if (_points > 0)
            {
                var _tile = scr_get_back_tiles(id, target, 2, true);
                
                if (x != _tile[0] || y != _tile[1])
                    skill_target = instance_create_depth(_tile[0], _tile[1], 0, o_attacked_target);
            }
            
            return _points;
        },
        
        Throw_Fire_Bomb: function()
        {
            var _points = 0;
            var _x1 = x;
            var _y1 = y;
            var _x2 = x;
            var _y2 = y;
            
            with (target)
            {
                _x2 = x;
                _y2 = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 1);
            }
            
            _points -= (scr_unit_on_segment_count(_x1, _y1, _x2, _y2, true, false) * 3);
            _points -= (scr_unit_skill_aoe_zone_ally(id, target, "Throw_Fire_Bomb") * 2);
            return _points;
        },
        
        Throw_Acid_Bomb: function()
        {
            var _points = 0;
            var _x1 = x;
            var _y1 = y;
            var _x2 = x;
            var _y2 = y;
            
            with (target)
            {
                _x2 = x;
                _y2 = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 1);
            }
            
            _points -= (scr_unit_on_segment_count(_x1, _y1, _x2, _y2, true, false) * 3);
            return _points;
        },
        
        Throw_Bee_Bomb: function()
        {
            var _points = 0;
            var _x1 = x;
            var _y1 = y;
            var _x2 = x;
            var _y2 = y;
            
            with (target)
            {
                _x2 = x;
                _y2 = y;
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 1);
            }
            
            _points -= (scr_unit_on_segment_count(_x1, _y1, _x2, _y2, true, false) * 4);
            var _ally_on_aoe = scr_unit_skill_aoe_zone_ally(id, target, "Throw_Bee_Bomb");
            
            if (_ally_on_aoe > 0)
                _points -= 2;
            
            return _points;
        },
        
        Dead_or_Alive: function()
        {
            var _points = 0;
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            _points += (_ally_count * 2);
            
            if (_ally_count == 0)
                _points -= 20;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 1);
                else if (HP < (max_hp * 0.3))
                    _points -= 10;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(7429))
                    _points -= 20;
            }
            
            if (HP < (max_hp * 0.5))
                _points -= 10;
            
            return _points;
        },
        
        Raise_the_Banner: function()
        {
            var _points = 0;
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (!scr_instance_exists_in_list(6107))
                        _points += 1;
                    
                    if (state == "flee")
                        _points += 4;
                }
            }
            
            return _points;
        },
        
        Grab_Em: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                if (Legs_DEF < 8)
                    _points += 4;
                
                if (Arms_DEF < 5)
                    _points += 4;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Loud_Barking: function()
        {
            var _points = 0;
            _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1 && _distance < 10)
                    _points += (_distance * 2);
            }
            
            var _ally_not_attack = 0;
            var _ally_array = scr_enemy_find_ally_target(true, false, 20, false, true, false);
            var _ally_count = array_length(_ally_array);
            
            for (var i = 0; i < _ally_count; i++)
            {
                var _is_break = false;
                
                with (_ally_array[i])
                {
                    if (state != "attack")
                    {
                        _ally_not_attack++;
                        _is_break = true;
                    }
                }
                
                if (_is_break)
                    break;
            }
            
            if (_ally_not_attack == 0)
                _points -= 20;
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 20;
            
            return _points;
        },
        
        Sic_Em: function()
        {
            var _points = 0;
            _points = 0;
            var _bandit_dog_search = true;
            var _is_bandit_dog_in_VSN = false;
            
            with (target)
            {
                if (scr_instance_exists_in_list(5946))
                {
                    _points -= 20;
                    _bandit_dog_search = false;
                }
                
                if (_bandit_dog_search)
                {
                    var _from_id = id;
                    
                    with (o_bandit_dog_parent)
                    {
                        if (faction_key == "Brigand" && scr_enemy_vision_check(id, _from_id, true))
                        {
                            _points += 2;
                            _is_bandit_dog_in_VSN = true;
                        }
                    }
                }
                
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                {
                    if (_is_bandit_dog_in_VSN)
                        _points += (_distance * 1);
                }
                else if (HP < (max_hp * 0.3))
                {
                    _points -= 10;
                }
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            if (HP < (max_hp * 0.3))
                _points -= 10;
            
            return _points;
        },
        
        Net_Throw: function()
        {
            var _points = 0;
            _points += 1;
            var _target_x = -1;
            var _target_y = -1;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 1);
                
                _target_x = x;
                _target_y = y;
            }
            
            if (_target_x != -1)
                _points += (scr_unit_near_count(_target_x, _target_y) * 1);
            
            var _obstacles_array = scr_projectile_scan_tiles(_target_x, _target_y, id, true);
            var _obstacles_count = array_length(_obstacles_array);
            _points -= (_obstacles_count * 1);
            _points -= (scr_unit_on_segment_count(x, y, _target_x, _target_y, true) * 2);
            
            if (HP < (max_hp * 0.2))
                _points -= 10;
            
            with (target)
            {
                if (size == "tiny")
                    _points -= 20;
                
                if (scr_instance_exists_in_list(5926))
                    _points -= 20;
                
                if (typeID == "spawner")
                    _points -= 20;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            var owner = id;
            
            if (scr_shoot_target_miss_chance(target, id, 60 + (1.5 * owner.PRC), false) < 25)
                _points -= 10;
            
            return _points;
        },
        
        Planar_Exchange: function()
        {
            var _points = 0;
            var _target_1 = id;
            var _target_2 = target;
            var _points_1 = 0;
            var _points_2 = 0;
            var _points_3 = 0;
            var _points_4 = 0;
            var _ally_target_1 = -4;
            var _ally_target_1_distance = 0;
            var _ally_target_1_priority = 0;
            var _distance_check = 0;
            var _ally_summon_1 = -4;
            var _ally_summon_2 = -4;
            var _ally_summon_found = false;
            var _ally_summon_3 = -4;
            var _ally_summon_3_distance = 999999;
            
            with (o_enemy)
            {
                if (id == other.id)
                    continue;
                
                if (!scr_unit_target_is_ally(id, other.id))
                    continue;
                
                if (_ally_target_1_priority <= 1)
                {
                    _ally_target_1 = id;
                    _ally_target_1_priority = 1;
                }
                
                if (_ally_target_1_priority <= 2)
                {
                    if (scr_unit_pattern(id) == 2)
                    {
                        _ally_target_1 = id;
                        _ally_target_1_priority = 2;
                    }
                }
                
                if (_ally_target_1_priority <= 3)
                {
                    if (scr_instance_exists_in_list(3362))
                    {
                        _ally_target_1 = id;
                        _ally_target_1_priority = 3;
                    }
                }
                
                if (_ally_target_1_priority <= 4)
                {
                    _distance_check = scr_tile_distance(id, other.id);
                    
                    if (_distance_check > _ally_target_1_distance)
                    {
                        _ally_target_1_distance = _distance_check;
                        _ally_target_1 = id;
                        _ally_target_1_priority = 4;
                    }
                }
                
                if (scr_instance_exists_in_list(3362))
                {
                    var _distance_to_other_target = scr_tile_distance(id, other.target);
                    
                    if (!_ally_summon_found)
                    {
                        if (_distance_to_other_target < 5)
                        {
                            if (_ally_summon_1 == -4)
                            {
                                _ally_summon_1 = id;
                            }
                            else
                            {
                                _ally_summon_2 = id;
                                _ally_summon_found = true;
                            }
                        }
                    }
                    
                    if (_ally_summon_3 == -4)
                    {
                        _ally_summon_3 = id;
                    }
                    else if (_distance_to_other_target < _ally_summon_3_distance)
                    {
                        _ally_summon_3_distance = _distance_to_other_target;
                        _ally_summon_3 = id;
                    }
                }
            }
            
            var _ally_target_1_exists = instance_exists(_ally_target_1);
            var _target_pattern = scr_unit_pattern(target);
            var _target_distance = scr_tile_distance(id, target);
            var _target_in_AOE = false;
            
            with (target)
                _target_in_AOE = scr_aoe_escape_mark_check(x div 26, y div 26, false);
            
            var _enemy_around = scr_enemy_count_around(1, false, false, true);
            var _enemy_around_count = array_length(_enemy_around);
            
            if (_ally_target_1_exists)
            {
                if (_target_pattern == 2)
                {
                    if (_target_distance <= 5)
                        _points_1 += ((5 - _target_distance) * 2);
                }
                
                for (var i = 0; i < _enemy_around_count; i++)
                {
                    if (scr_unit_pattern(_enemy_around[i]) == 2)
                    {
                        _points_1 += 10;
                        break;
                    }
                }
                
                if ((_target_pattern == 0 || _target_pattern == 1) && _target_distance > scr_enemy_skill_range_get("Planar_Exchange", id) && scr_instance_exists_in_list(259))
                    _points_1 += 10;
                
                _points_1 += (scr_enemy_skill_hp_points(25) * 1);
                
                if (_target_distance > 1 && scr_tile_distance(id, _ally_target_1) <= 1)
                    _points_1 -= 20;
                
                if (_target_distance > 1 && scr_tile_distance(target, _ally_target_1) <= 1)
                    _points_1 -= 20;
            }
            
            _points_2 += 2;
            
            if (_ally_target_1_exists)
            {
                var _distance_diff = scr_tile_distance(id, _ally_target_1) - _target_distance;
                _distance_diff = max(0, _distance_diff);
                _points_2 += (_distance_diff * 4);
            }
            
            if ((_target_pattern == 0 || _target_pattern == 1) && scr_instance_exists_in_list(259))
                _points_2 += 10;
            
            if (_ally_target_1_exists)
            {
                if (_target_distance > 1 && scr_tile_distance(target, _ally_target_1) <= 1)
                    _points_2 -= 20;
            }
            
            if (_target_distance <= 1)
                _points_2 -= 8;
            
            if (_target_in_AOE)
                _points_2 -= 20;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3968))
                    _points_2 -= 20;
            }
            
            if (_ally_summon_found)
                _points_3 += 12;
            
            if (instance_exists(_ally_summon_3))
            {
                if (_ally_summon_3.object_index == o_mana_crystal && _ally_summon_3_distance < 5)
                    _points_4 += 10;
                
                if (_ally_summon_3.object_index == o_astral_phantasm && _ally_summon_3_distance < 5)
                    _points_4 += (scr_unit_skill_count(_ally_summon_3, false) * 3);
                
                if (_ally_summon_3_distance <= 1)
                    _points -= 10;
                
                if (_target_distance > 1 && scr_tile_distance(id, _ally_summon_3) <= 1)
                    _points -= 20;
            }
            
            var _choosed = 1;
            _points = _points_1;
            
            if (_ally_target_1_exists)
            {
                _target_1 = id;
                _target_2 = _ally_target_1;
                _choosed = 1;
            }
            
            if (_points_2 > _points)
            {
                _points = _points_2;
                _target_1 = id;
                _target_2 = target;
                _choosed = 2;
            }
            
            if (_points_3 > _points)
            {
                _points = _points_3;
                _target_1 = _ally_summon_1;
                _target_2 = _ally_summon_2;
                _choosed = 3;
            }
            
            if (_points_4 > _points)
            {
                _points = _points_4;
                _target_1 = _ally_summon_3;
                _target_2 = target;
                _choosed = 4;
            }
            
            target_array = [_target_1, _target_2];
            skill_target = _target_2;
            return _points;
        },
        
        Aether_Shield: function()
        {
            var _points = 0;
            
            if (scr_unit_skill_cd("Planar_Exchange", false, id))
                _points += 1;
            
            var _pattern = scr_unit_pattern(target);
            
            if (_pattern == 0)
            {
                if (scr_tile_distance(id, target) < target.range)
                    _points += 8;
            }
            
            if (_pattern == 2)
            {
                if (scr_tile_distance(id, target) <= 4)
                    _points += 8;
            }
            
            var _target_distance = scr_tile_distance(id, target);
            var _spells_array = scr_unit_skill_count(target, false, -4, "Spell", -4, -4, true);
            var _spells_count = array_length(_spells_array);
            
            for (var i = 0; i < _spells_count; i++)
            {
                var _range = scr_unit_skill_get_value(target, _spells_array[i], "Range");
                
                if (_target_distance < _range)
                    _points += 2;
            }
            
            var _skills_array = scr_unit_skill_count(target, false, "ranged", "Attack");
            var _skills_count = array_length(_skills_array);
            
            for (var i = 0; i < _skills_count; i++)
            {
                var _range = scr_unit_skill_get_value(target, _skills_array[i], "Range");
                
                if (_target_distance < _range)
                    _points += 2;
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points += 4;
            
            if (last_skill_damage >= 4)
                _points += 4;
            
            with (target)
            {
                if (HP < (max_hp * 0.3))
                    _points -= 20;
                
                if (HP < (max_hp * 0.25))
                    _points -= 10;
            }
            
            return _points;
        },
        
        Mana_Crystal: function()
        {
            var _points = 0;
            
            if (!instance_is(target, 1409))
            {
                _points = 4;
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    
                    if (_distance > 1)
                        _points += (_distance * 1);
                    
                    if (HP < (max_hp * 0.3))
                        _points += 4;
                }
                
                var _tile = scr_tile_around_target(target, 3, 1, false, false, false, false, true, true);
                var _length = array_length(_tile);
                
                if (_length)
                {
                    var _x = target.x + _tile[0];
                    var _y = target.y + _tile[1];
                    
                    if (_x != x || _y != y)
                    {
                        _points = 20;
                        skill_target = instance_create_depth(_x, _y, depth, o_move_target);
                        dash_temp_target = skill_target;
                    }
                    else
                    {
                        _points -= 20;
                    }
                }
                
                if (HP < (max_hp * 0.3) && scr_enemy_count_around(1) > 0)
                    _points -= 8;
            }
            
            return _points;
        },
        
        Astral_Phantasm: function()
        {
            var _points = 0;
            
            if (!instance_is(target, 1409))
            {
                _points += 10;
                
                if (scr_unit_pattern(target) == 2)
                    _points += 5;
                
                var _tile = scr_tile_around_target(target, 3, 1, false, false, false, false, false, true);
                var _length = array_length(_tile);
                
                if (_length)
                {
                    var _x = target.x + _tile[0];
                    var _y = target.y + _tile[1];
                    
                    if (_x != x || _y != y)
                    {
                        _points = 20;
                        skill_target = instance_create_depth(_x, _y, depth, o_move_target);
                        dash_temp_target = skill_target;
                    }
                    else
                    {
                        _points -= 20;
                    }
                }
            }
            
            return _points;
        },
        
        Mana_Crystal_Bolt: function()
        {
            var _points = 0;
            _points += 2;
            return _points;
        },
        
        Arcane_Tether: function()
        {
            var _points = 0;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 2);
                else
                    _points -= 2;
                
                if (!instance_is(target, 9346))
                    _points += 8;
                
                var owner = other.id;
                
                if ((100 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100) * (1 - (Knockback_Resistance / 100))) <= 0)
                    _points -= 10;
            }
            
            return _points;
        },
        
        Mana_Siphoning: function()
        {
            var _points = 0;
            _points += 2;
            _points += (scr_enemy_skill_mp_points(20, target) * 1);
            return _points;
        },
        
        Leap_Forward: function()
        {
            var _points = 0;
            _points = 0;
            var _range = scr_enemy_skill_range_get("Leap_Forward", id);
            var _lay_eggs_on_kd = scr_unit_skill_cd("Lay_the_Eggs", true, id);
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 2);
            }
            
            if (_lay_eggs_on_kd)
                _points += 4;
            
            var _target_pattern = scr_unit_pattern(id);
            var _target_not_ranger_and_mage = _target_pattern != 0 && _target_pattern != 1;
            
            if (_target_not_ranger_and_mage)
                _points += 2;
            
            var _sub_points = 0;
            
            if (_target_not_ranger_and_mage)
            {
                if (_lay_eggs_on_kd)
                    _sub_points += 6;
                
                _sub_points += (scr_enemy_skill_hp_points(20, target) * 1);
            }
            
            if (_points > _sub_points)
            {
                var _tile = scr_unit_dash_get_point_range(id, target.x, target.y, _range, astar_grid_path_skill, 2);
                
                if (_tile != -4)
                {
                    skill_target = instance_create_depth(_tile[0], _tile[1], depth, o_move_target);
                    dash_temp_target = skill_target;
                }
                else
                {
                    _points = -20;
                }
            }
            else
            {
                _points = _sub_points;
                var _tile = scr_get_back_tiles(id, target, _range, true);
                
                if (_tile[0] != x || _tile[1] != y)
                {
                    _tile = scr_unit_dash_get_point_range(id, _tile[0], _tile[1], _range, astar_grid_path_skill, 2);
                    
                    if (_tile != -4)
                    {
                        skill_target = instance_create_depth(_tile[0], _tile[1], depth, o_move_target);
                        dash_temp_target = skill_target;
                    }
                    else
                    {
                        _points = -20;
                    }
                }
            }
            
            return _points;
        },
        
        Lay_the_Eggs: function()
        {
            var _points = 0;
            var _is_allow = false;
            var _back_x = x - (26 * -image_xscale);
            
            if (!scr_pat_prototype(_back_x, y))
            {
                var _array = scr_get_back_tiles(id, target, 1, true);
                
                if (_array != -4)
                    _is_allow = true;
            }
            
            if (_is_allow)
            {
                _points += 2;
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    _points += (_distance * 2);
                    
                    if (_distance <= 1)
                        _points -= 20;
                    
                    if (HP < (max_hp * 0.3))
                        _points -= 10;
                }
                
                _points += (scr_enemy_skill_hp_points(20) * 1);
            }
            
            return _points;
        },
        
        Summon_the_Hive: function()
        {
            var _points = 0;
            _points += 20;
            var _rockeater_count = 0;
            
            with (o_Rockeater_parent)
            {
                if (id == other.id)
                    continue;
                
                if (scr_tile_distance(id, other.id) <= 10)
                {
                    _rockeater_count++;
                    
                    if (_rockeater_count >= 6)
                    {
                        _points -= 20;
                        break;
                    }
                }
            }
            
            return _points;
        },
        
        Motherly_Blessing: function()
        {
            var _points = 0;
            var _target_array = scr_enemy_find_ally_target(true, false);
            var _target_count = array_length(_target_array);
            _points += 1;
            
            if (scr_unit_skill_cd("Summon_the_Hive", true, id))
                _points += 2;
            
            var _sub_points = 0;
            var _max_points = 0;
            
            if (_target_count > 0)
            {
                for (var i = 0; i < _target_count; i++)
                {
                    _sub_points = 0;
                    
                    with (_target_array[i])
                    {
                        _sub_points += (scr_unit_skill_count(id, true) * 1);
                        
                        if (scr_instance_exists_in_list(6118))
                            _sub_points += 2;
                    }
                    
                    if (_sub_points > _max_points)
                    {
                        _max_points = _sub_points;
                        skill_target = _target_array[i];
                    }
                }
            }
            
            if (_max_points > 0)
                _points += _max_points;
            else
                _points -= 20;
            
            return _points;
        },
        
        Regurgitate: function()
        {
            var _points = 0;
            _points = 0;
            var _target = scr_enemy_find_ally_target(false);
            
            if (_target != id && instance_exists(_target))
            {
                _points += (scr_unit_skill_count(id, true) * 1);
                _points += (scr_unit_skill_count(_target, true) * 1);
                
                if (scr_unit_skill_cd("Summon_the_Hive", false, id))
                    _points += 5;
                
                _points += scr_enemy_skill_hp_points(20, _target);
            }
            
            return _points;
        },
        
        Tunnel_Through: function()
        {
            var _points = 0;
            var _target_x = x;
            var _target_y = y;
            var _radius = 1;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
            }
            
            skill_move_coords = -4;
            _points = 0;
            
            if (ds_list_empty(lock_turn))
            {
                var _distance = scr_tile_distance(id, target);
                
                if (Pattern == "Melee")
                {
                    if (_distance > 1)
                        _points += (_distance * 2);
                    
                    _points += scr_enemy_skill_mp_points(25);
                    
                    if (scr_instance_exists_in_list(6118))
                        _points += scr_enemy_skill_hp_points(25);
                    
                    var _range = scr_enemy_skill_range_get("Tunnel_Through", id);
                    var _tile = scr_unit_dash_get_point_range(id, _target_x, _target_y, _range, astar_grid_path_skill, 2);
                    
                    if (_tile != -4)
                    {
                        skill_move_coords = _tile;
                        skill_target = instance_create_depth(_tile[0], _tile[1], 0, o_move_target);
                    }
                    else
                    {
                        _points = -20;
                    }
                }
                else
                {
                    if (scr_enemy_count_around(1) > 0)
                        _points += 10;
                    
                    if (HP < (max_hp * 0.75))
                        _points += 4;
                    
                    with (target)
                    {
                        if (HP < (max_hp * 0.3))
                            _points -= 4;
                    }
                    
                    var _range = scr_enemy_skill_range_get("Tunnel_Through", id);
                    skill_move_coords = scr_get_back_tiles(id, target, _range);
                    
                    if (scr_tile_distance_xy(x, y, skill_move_coords[0], skill_move_coords[1]) <= 1)
                    {
                        skill_move_coords = scr_tile_around_target(id, _range, 1, true, true, false, false, false, false, -1, false);
                        
                        if (array_length(skill_move_coords) > 0)
                        {
                            skill_move_coords[0] += x;
                            skill_move_coords[1] += y;
                            
                            if (scr_pat_prototype(skill_move_coords[0], skill_move_coords[1]))
                                skill_move_coords = [x, y];
                        }
                        else
                        {
                            _points = 0;
                        }
                    }
                }
            }
            
            if (_points > 0)
            {
                if (!array_length(skill_move_coords))
                {
                    if (is_array(pathTargetTile) && array_length(pathTargetTile) > 0)
                    {
                        skill_move_coords[0] = pathTargetTile[0];
                        skill_move_coords[1] = pathTargetTile[1];
                    }
                    else
                    {
                        skill_move_coords[0] = x;
                        skill_move_coords[1] = y;
                    }
                }
                
                if (((skill_move_coords[0] div 26) == (x div 26) && (skill_move_coords[1] div 26) == (y div 26)) || ((skill_move_coords[0] div 26) == (_target_x div 26) && (skill_move_coords[1] div 26) == (_target_y div 26)))
                    _points = -20;
            }
            
            return _points;
        },
        
        Predigest: function()
        {
            var _points = 0;
            _points += 2;
            return _points;
        },
        
        Jagged_Spike: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 2)
                    _points += (_distance * 1);
            }
            
            return _points;
        },
        
        Venomous_Salvo: function()
        {
            var _points = 0;
            var _target_x = -1;
            var _target_y = -1;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
            }
            
            if (_target_x != -1)
            {
                _points += 2;
                _points += (scr_unit_on_segment_count(x, y, _target_x, _target_y, true) * 2);
            }
            
            return _points;
        },
        
        Dig_In: function()
        {
            var _points = 0;
            _points = 0;
            
            if (ds_list_empty(lock_turn))
            {
                _points += (scr_enemy_skill_hp_points(25) * 1);
                
                if (HP < (max_hp * 0.8) && scr_instance_exists_in_list(6118))
                    _points += 1;
                
                with (target)
                {
                    if (HP < (max_hp * 0.3))
                        _points -= 10;
                }
            }
            
            return _points;
        },
        
        Protect_the_Hive: function()
        {
            var _points = 0;
            _points += 2;
            var _target_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _target_count = array_length(_target_array);
            _points += (_target_count * 1);
            _points += (scr_unit_skill_count(id, true) * 1);
            return _points;
        },
        
        Taste_the_Flesh: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_enemy_skill_hp_points(20) * 1);
            return _points;
        },
        
        Rapid_Flight: function()
        {
            var _points = 0;
            
            if (object_index == o_proselyte_cherub_axe || object_index == o_proselyte_cherub_spear)
            {
                if (!is_flying)
                    return -20;
                
                var _range = scr_enemy_skill_range_get("Rapid_Flight", id);
                var _near_point = scr_unit_dash_get_point_range(id, target.x, target.y, _range);
                
                if (_near_point != -4)
                {
                    with (target)
                    {
                        var _distance = scr_tile_distance(id, other.id);
                        
                        if (_distance > 1)
                            _points += (_distance * 2);
                        
                        if (_distance == 2)
                            _points -= 1;
                    }
                    
                    var _id = id;
                    
                    with (o_proselyte)
                    {
                        if (id == _id)
                            continue;
                        
                        if (scr_tile_distance_xy(x, y, _near_point[0], _near_point[1]) == 1)
                            _points += 1;
                    }
                }
                
                var _sub_points = 0;
                var _back_point = scr_get_back_tiles(id, target, _range, false);
                
                if (_back_point[0] != x && _back_point[1] != y)
                {
                    _back_point = scr_unit_dash_get_point_range(id, target.x, target.y, _range);
                    
                    if (_back_point != -4)
                    {
                        var _target_pattern = scr_unit_pattern(target);
                        
                        if (_target_pattern == 2)
                            _sub_points += (scr_enemy_skill_hp_points(20) * 1);
                        
                        if (scr_unit_skill_cd("Cull_the_Weak", false, id))
                            _sub_points += 3;
                        
                        if (scr_unit_skill_cd("Life_Leech", false, id))
                            _sub_points += 1;
                        
                        if (_target_pattern == 1 || _target_pattern == 0)
                            _sub_points -= 4;
                        
                        with (target)
                        {
                            var _distance = scr_tile_distance(id, other.id);
                            
                            if (_distance == 1 && HP < (max_hp * 0.3))
                                _sub_points -= 20;
                            
                            if (_distance > 3)
                                _sub_points -= 6;
                        }
                    }
                }
                
                var _final_point = -4;
                
                if (_points > _sub_points)
                {
                    _final_point = _near_point;
                }
                else
                {
                    _points = _sub_points;
                    _final_point = _back_point;
                }
                
                if (_final_point == -4)
                {
                    _points = 0;
                }
                else
                {
                    skill_target = instance_create_depth(_final_point[0], _final_point[1], depth, o_move_target);
                    dash_temp_target = skill_target;
                }
                
                return _points;
            }
            
            skill_move_coords = -4;
            
            if (is_flying)
            {
                var _distance = scr_tile_distance(id, target);
                
                if (_distance > 2)
                    _points = _distance * 2;
            }
            
            return _points;
        },
        
        Peck: function()
        {
            var _points = 0;
            _points += 2;
            return _points;
        },
        
        Web_Spit: function()
        {
            var _points = 0;
            _points = 0;
            var _target_x = x;
            var _target_y = y;
            
            with (target)
            {
                _points += (scr_tile_distance(id, other.id) * 2);
                _target_x = x;
                _target_y = y;
                
                if (scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5926))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            _points -= (scr_unit_on_segment_count(x, y, _target_x, _target_y, true) * 1);
            return _points;
        },
        
        Lacerate: function()
        {
            var _points = 0;
            _points += 2;
            return _points;
        },
        
        Howl: function()
        {
            var _points = 0;
            _points = 0;
            var _id = id;
            
            with (o_wolf)
            {
                if (id == _id)
                    continue;
                
                if (!scr_enemy_vision_check(id, _id))
                    continue;
                
                if (state != "attack" && state != "npc combat")
                    _points += 1;
                
                var _enemy_near_check = false;
                var _distance_min = 9999999;
                var _enemy_near = -4;
                
                with (o_enemy)
                {
                    if (id == _id)
                        continue;
                    
                    if (id == other.id)
                        continue;
                    
                    if (!scr_unit_target_is_enemy(id, other.id))
                        continue;
                    
                    var _distance_check = scr_tile_distance(id, other.id);
                    
                    if (_distance_min < _distance_check)
                    {
                        _distance_check = _distance_min;
                        _enemy_near = id;
                    }
                }
                
                if (_enemy_near != -4 && _distance_min > 3)
                    _enemy_near_check = true;
                
                if (_enemy_near_check)
                {
                    if (scr_unit_skill_count(id, true, -4, "Charge") > 0)
                        _points += 2;
                }
            }
            
            if (scr_enemy_count_around(1) > 0)
                _points -= 3;
            
            return _points;
        },
        
        Charge_Ram: function()
        {
            var _points = 0;
            _points = 0;
            
            with (target)
            {
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
                
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1)
                    _points += (_distance * 2);
            }
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            return _points;
        },
        
        Vengeful_Whiplash: function()
        {
            var _points = 0;
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Bound_by_Blood: function()
        {
            var _points = 0;
            _points += (scr_enemy_skill_hp_points(20) * 2);
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            _points += (_ally_count * 1);
            
            if (_ally_count == 0)
                _points -= 10;
            
            return _points;
        },
        
        Symphony_of_Pain: function()
        {
            var _points = 0;
            _points += 1;
            _points += (scr_enemy_skill_hp_points(25, target) * 2);
            
            with (target)
            {
                _points += (floor(Pain / 15) * 1);
                _points += (scr_bleed_count() * 2);
                _points += (scr_wound_count() * 2);
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Oath_of_Protection: function()
        {
            var _points = 0;
            var _ally = scr_enemy_find_ally_target(false, false);
            
            if (_ally)
            {
                with (_ally)
                {
                    if (HP < (max_hp * 0.5))
                        _points += 2;
                }
                
                with (_ally)
                {
                    _points += (scr_enemy_skill_hp_points(20) * 1);
                    
                    if (scr_enemy_count_around(1) > 0)
                    {
                        _points += 1;
                        
                        if (mob_category1 == "Support" || mob_category1 == "Mage" || mob_category1 == "Ranger" || mob_category2 == "Support" || mob_category2 == "Mage" || mob_category2 == "Ranger")
                            _points += 2;
                    }
                }
                
                if (HP < (max_hp * 0.3))
                    _points -= 8;
                
                skill_target = _ally;
            }
            
            return _points;
        },
        
        Oath_of_Retribution: function()
        {
            var _points = 0;
            var _enemy_array = scr_enemy_count_around(1, false, false, true);
            var _enemy_count = array_length(_enemy_array);
            
            if (_enemy_count > 0)
            {
                _points += 1;
                var _enemy_points = 0;
                var _enemy_points_max = 0;
                var _enemy_hp = 1;
                
                for (var i = 0; i < _enemy_count; i++)
                {
                    _enemy_points = scr_unit_skill_count(_enemy_array[i], false, -4, "Attack");
                    _enemy_points_max = max(_enemy_points, _enemy_points_max);
                    
                    with (_enemy_array[i])
                        _enemy_hp = min(HP / max_hp, _enemy_hp);
                }
                
                _points += (_enemy_points_max * 1);
                
                if (_enemy_hp < 0.3)
                    _points -= 8;
            }
            
            _points += (scr_enemy_skill_hp_points(20) * 1);
            
            if (last_range_damage <= 1)
                _points += 2;
            
            return _points;
        },
        
        Oath_of_Guidance: function()
        {
            var _points = 0;
            var _ally = scr_enemy_find_ally_target(false, false);
            
            if (_ally)
            {
                _points += 1;
                
                with (_ally)
                {
                    if (scr_enemy_count_around(1) > 0)
                        _points += 2;
                    
                    if (scr_instance_exists_in_list(5802))
                        _points -= 2;
                }
                
                var _enemy_array = scr_enemy_count_around(1, false, false, true);
                var _enemy_count = array_length(_enemy_array);
                
                if (_enemy_count > 0)
                {
                    _points += 2;
                    var _enemy_hp = 1;
                    
                    for (var i = 0; i < _enemy_count; i++)
                    {
                        with (_enemy_array[i])
                            _enemy_hp = min(HP / max_hp, _enemy_hp);
                    }
                    
                    if (_enemy_hp < 0.3)
                        _points -= 10;
                }
                
                if (HP < (max_hp * 0.3))
                    _points -= 3;
                
                skill_target = _ally;
            }
            
            return _points;
        },
        
        Wicked_Hunt: function()
        {
            var _points = 0;
            var _target_x = x;
            var _target_y = y;
            
            with (target)
            {
                _target_x = x;
                _target_y = y;
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 2);
            }
            
            _points -= (scr_unit_on_segment_count(x, y, _target_x, _target_y, true) * 3);
            _points += (scr_unit_on_segment_count(x, y, _target_x, _target_y, false) * 3);
            
            if (scr_unit_skill_bestial_charge_line_collision(id, target, 6))
                _points -= 20;
            
            _points += (scr_enemy_skill_hp_points(20) * 1);
            
            if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611))
                _points -= 20;
            
            var _range = scr_enemy_skill_range_get("Wicked_Hunt", id);
            
            if (scr_tile_distance(id, target) > _range)
                _points -= 20;
            
            return _points;
        },
        
        Apocalyptic_Sermon: function()
        {
            var _points = 0;
            _points += 1;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                var _db_count = scr_instance_in_list(5902, buffs, 0);
                _points += (_db_count * 2);
            }
            
            return _points;
        },
        
        Boiling_Blood: function()
        {
            var _points = 0;
            _points += 1;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                var _db_count = scr_instance_in_list(5902, buffs, 0);
                _points += (_db_count * 2);
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Sickening_Vapours: function()
        {
            var _points = 0;
            var _buffs_duration_count = 0;
            var _buffs = scr_instance_in_list(6050, buffs, 1);
            var _buffs_array_count = array_length(_buffs);
            
            for (var i = 0; i < _buffs_array_count; i++)
            {
                with (_buffs[i])
                {
                    if (have_duration)
                        _buffs_duration_count++;
                }
            }
            
            var _debuffs_duration_count = 0;
            var _debuffs = scr_instance_in_list(5902, buffs, 1);
            var _debuffs_array_count = array_length(_debuffs);
            
            for (var i = 0; i < _debuffs_array_count; i++)
            {
                with (_debuffs[i])
                {
                    if (have_duration)
                        _debuffs_duration_count++;
                }
            }
            
            var _ally_target = scr_enemy_find_ally_target(false, false, VSN, false, true, true);
            
            if (_ally_target)
            {
                _points += (scr_enemy_skill_hp_points(20, _ally_target) * 1);
                
                with (_ally_target)
                {
                    if (scr_instance_exists_in_list(972))
                        _points -= 20;
                }
                
                _points += (_buffs_duration_count * 2);
                _points += (_debuffs_duration_count * 2);
            }
            
            var _sub_points = 1;
            _sub_points += (_buffs_duration_count * 1);
            _sub_points += (_debuffs_duration_count * 2);
            
            if (_points > _sub_points)
            {
                skill_target = _ally_target;
            }
            else
            {
                _points = _sub_points;
                skill_target = target;
            }
            
            return _points;
        },
        
        Confess: function()
        {
            var _points = 0;
            _points += 2;
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            _points += (_ally_count * 1);
            
            if (HP < (max_hp * 0.3))
                _points -= 10;
            
            with (target)
            {
                _points += (scr_unit_skill_count(id, false) * 1);
                
                if (HP < (max_hp * 0.3))
                    _points -= 10;
                
                if (scr_instance_exists_in_list(3022))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Burdened_by_Sin: function()
        {
            var _points = 0;
            _points += 2;
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            _points += (_ally_count * 1);
            
            if (HP < (max_hp * 0.3))
                _points -= 10;
            
            with (target)
            {
                _points += (scr_unit_skill_count(id, false) * 1);
                
                if (HP < (max_hp * 0.3))
                    _points -= 10;
                
                if (scr_instance_exists_in_list(1489))
                    _points -= 20;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            return _points;
        },
        
        Worship: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_instance_exists_in_list(972))
                _points -= 20;
            
            return _points;
        },
        
        Spitter_Leech: function()
        {
            var _points = 0;
            
            if (summon_entity_count == 3)
                return 0;
            
            var _found = false;
            var _array = scr_tile_around_target(target, 5, 1, true, false, false, false, true, false, 2);
            
            if (array_length(_array) > 0)
            {
                _found = true;
                _array[0] += target.x;
                _array[1] += target.y;
                pathTargetTile = _array;
            }
            
            if (_found)
            {
                _points += 2;
                
                if (scr_unit_pattern_shoot_mage(target))
                    _points += 2;
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    _points += (_distance * 1);
                    
                    if (_distance == 1 && HP < (max_hp * 0.3))
                        _points -= 10;
                }
            }
            
            var _summon_tile = scr_skill_summon_get_tile(false, 1, false, true);
            
            if (_summon_tile)
            {
                skill_summon_x = point_x;
                skill_summon_y = point_y;
            }
            else
            {
                _points -= 20;
            }
            
            return _points;
        },
        
        Constrict: function()
        {
            var _points = 0;
            var _found = false;
            var _array = scr_tile_around_target(target, 5, 1, true, false, false, false, true, false, 2);
            
            if (array_length(_array) > 0)
            {
                _found = true;
                _array[0] += target.x;
                _array[1] += target.y;
                pathTargetTile = _array;
            }
            
            if (_found)
            {
                _points += 2;
                
                if (scr_unit_pattern_shoot_mage(target))
                    _points += 6;
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    
                    if (_distance == 1)
                        _points += 2;
                    
                    if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5916))
                        _points += 4;
                }
                
                if (HP < (max_hp * 0.15))
                    _points -= 8;
            }
            
            return _points;
        },
        
        Summon_the_Bloodgorger_Worm: function()
        {
            var _points = 0;
            _points += 2;
            
            if (instance_number(o_proselyte_bloodgorger_worm) < 4)
                _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1 && HP < (max_hp * 0.3))
                    _points -= 10;
            }
            
            var _summon_tile = scr_skill_summon_get_tile(false, 1, false, true);
            
            if (_summon_tile)
            {
                skill_summon_x = point_x;
                skill_summon_y = point_y;
            }
            else
            {
                _points -= 20;
            }
            
            return _points;
        },
        
        Ripper_Claws: function()
        {
            var _points = 0;
            
            with (target)
            {
                _points += (scr_instance_in_list(5903, buffs, 0) * 3);
                _points += (scr_instance_in_list(5907, buffs, 0) * 3);
                _points += (scr_bleed_count() * 3);
                _points += (scr_wound_count(false) * 3);
            }
            
            return _points;
        },
        
        Unholy_Communion: function()
        {
            var _points = 0;
            
            with (target)
            {
                if (scr_instance_exists_in_list(6059) || scr_instance_exists_in_list(1857) || scr_instance_exists_in_list(2575))
                    _points += 8;
            }
            
            var _ally_array = scr_enemy_find_ally_target(true, false, 33, false, true, false);
            var _ally_count = array_length(_ally_array);
            _points += (_ally_count * 3);
            return _points;
        },
        
        Come_My_Fanatics: function()
        {
            var _points = 0;
            _points += 6;
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            
            if (_ally_count == 0)
                _points += 2;
            
            var _ally_points = 0;
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (mob_category1 != "Expendable" && mob_category1 != "Tech")
                        _ally_points++;
                }
            }
            
            if (_ally_points > 3)
                _points -= 20;
            
            var _target_near = false;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1)
                {
                    if (HP < (max_hp * 0.3))
                        _points -= 2;
                    
                    _target_near = true;
                }
            }
            
            if (_target_near && HP < (max_hp * 0.3))
                _points -= 2;
            
            skill_summon_x = -1;
            skill_summon_y = -1;
            skill_summon_x2 = -1;
            skill_summon_y2 = -1;
            var _tile_search = true;
            var _tile = scr_tile_around_target(target, 3, 2, true, false, false, false, true);
            var _summon_count = 2;
            var _tile_array_length = array_length(_tile);
            
            if (_tile_array_length)
            {
                var _sx1 = target.x + _tile[0];
                var _sy1 = target.y + _tile[1];
            }
            else
            {
                _tile_search = false;
            }
            
            if (_tile_search)
            {
                var _sx1 = scr_round_cell(_sx1) + 13;
                var _sy1 = scr_round_cell(_sy1) + 13;
                
                if ((_sx1 div 26) == grid_x && (_sy1 div 26) == grid_y)
                {
                    _points = -20;
                }
                else
                {
                    skill_summon_x = _sx1;
                    skill_summon_y = _sy1;
                }
                
                if (_summon_count == 2 && _tile_array_length == 4)
                {
                    var _sx2 = scr_round_cell(target.x + _tile[2]) + 13;
                    var _sy2 = scr_round_cell(target.y + _tile[3]) + 13;
                    
                    if ((_sx2 div 26) == grid_x && (_sy2 div 26) == grid_y)
                    {
                        _points = -20;
                    }
                    else
                    {
                        skill_summon_x2 = _sx2;
                        skill_summon_y2 = _sy2;
                    }
                }
            }
            else
            {
                _points = -20;
            }
            
            return _points;
        },
        
        Deny_the_Gift: function()
        {
            var _points = 0;
            var _range = scr_enemy_skill_range_get("Deny_the_Gift", id);
            var _ally_array = scr_enemy_find_ally_target(true, false, _range, false, true, true);
            var _ally_count = array_length(_ally_array);
            var _ally_target = -4;
            var _target = target;
            var _ally_hp = 9999;
            var _ally_to_target_near = false;
            var _ally_hp_low = false;
            var _ally_hp_high = true;
            
            for (var i = 0; i < _ally_count; i++)
            {
                with (_ally_array[i])
                {
                    if (scr_instance_exists_in_list(5235) || scr_instance_exists_in_list(2304))
                        continue;
                    
                    if (_ally_target == -4)
                        _ally_target = id;
                    
                    if (scr_tile_distance(id, _target) == 1)
                    {
                        if (HP < (max_hp * 0.3))
                        {
                            if (HP < _ally_hp)
                            {
                                _ally_hp = HP;
                                _ally_target = id;
                                _ally_to_target_near = true;
                                _ally_hp_low = true;
                            }
                        }
                    }
                    
                    if (HP < (max_hp * 0.5))
                        _ally_hp_high = false;
                }
            }
            
            if (_ally_target)
            {
                with (_ally_target)
                {
                    if (HP < (max_hp * 0.3))
                        _points += 2;
                    
                    if (scr_instance_exists_in_list(5235))
                        _points -= 20;
                }
                
                _points += (scr_unit_skill_count(id, false) * 1);
                _points += (scr_enemy_skill_hp_points(20) * 2);
                _points += (scr_enemy_skill_hp_points(25) * 1);
                
                if (_ally_hp_low && _ally_to_target_near)
                {
                    _points += 6;
                    
                    with (target)
                    {
                        if (HP < (max_hp * 0.3))
                            _points -= 20;
                    }
                }
                
                if (_ally_hp_high)
                    _points -= 8;
                
                skill_target = _ally_target;
            }
            
            return _points;
        },
        
        Blasphemous_Mass: function()
        {
            var _points = 0;
            _points += 4;
            var _unholy_bell_exists = instance_exists(o_proselyte_unholy_bell);
            
            if (_unholy_bell_exists)
                _points -= 4;
            
            with (o_player)
            {
                if (_unholy_bell_exists)
                {
                    var _near = instance_nearest(x, y, o_proselyte_unholy_bell);
                    
                    if (scr_tile_distance(id, _near) > 18)
                        _points += 4;
                    
                    if (!scr_enemy_vision_check(_near, id))
                        _points += 4;
                    
                    with (_near)
                    {
                        if (HP < (max_hp * 0.3))
                            _points += 2;
                        
                        var _db_summoned_check = false;
                        
                        with (scr_instance_exists_in_list(5235))
                        {
                            if (duration < 3)
                                _db_summoned_check = true;
                        }
                        
                        if (_db_summoned_check)
                        {
                            if (scr_unit_skill_count(id, true) == 0)
                                _points += 2;
                        }
                    }
                }
                else
                {
                    _points += 4;
                }
            }
            
            var _target_near = false;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1)
                {
                    _target_near = true;
                    
                    if (HP < (max_hp * 0.3))
                        _points -= 6;
                }
            }
            
            if (_target_near && HP < (max_hp * 0.3))
                _points -= 6;
            
            var _summon_tile = scr_skill_summon_get_tile(false, 1, false, true);
            
            if (!_summon_tile)
            {
                _points -= 20;
            }
            else
            {
                skill_summon_x = point_x;
                skill_summon_y = point_y;
            }
            
            return _points;
        },
        
        Summon_Thrall: function()
        {
            var _points = 0;
            
            if (summon_entity_count == 3)
                return 0;
            
            _points += 4;
            var _ally_array = scr_enemy_find_ally_target(true, false, VSN, false, true, true);
            var _ally_count = array_length(_ally_array);
            
            if (_ally_count == 0)
                _points += 2;
            
            var _target_near = false;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance == 1)
                {
                    _target_near = true;
                    
                    if (HP < (max_hp * 0.3))
                        _points -= 2;
                }
            }
            
            if (_target_near && HP < (max_hp * 0.3))
                _points -= 2;
            
            var _summon_tile = scr_skill_summon_get_tile(false, 1, false, true);
            
            if (_summon_tile)
            {
                skill_summon_x = point_x;
                skill_summon_y = point_y;
            }
            else
            {
                _points -= 20;
            }
            
            return _points;
        },
        
        Judgement_Day: function()
        {
            var _points = 0;
            _points += 2;
            
            if (scr_unit_pattern_shoot_mage(target))
                _points += 4;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                _points += (_distance * 1);
                
                if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5926) || scr_instance_exists_in_list(9611) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(2974))
                    _points -= 5;
                
                if (scr_instance_exists_in_list(3362))
                    _points -= 20;
            }
            
            if (HP < (max_hp * 0.33))
                _points -= 20;
            
            return _points;
        },
        
        Cull_the_Weak: function()
        {
            var _points = 0;
            
            if (!is_flying)
                return -20;
            
            _points += 2;
            
            with (target)
            {
                var _distance = scr_tile_distance(id, other.id);
                
                if (_distance > 1 && _distance < 5)
                    _points += (_distance * 4);
            }
            
            if (scr_collision_behind_target(target, id, true))
                _points += 2;
            
            return _points;
        }
    };
    variable_struct_set(_skills_ai_map, "Enhanced_Wormrot", variable_struct_get(_skills_ai_map, "Wormrot"));
    return _skills_ai_map;
}

function scr_skill_get_priority_new(arg0)
{
    global.__skill_current_check = true;
    global.__skill_unit = id;
    
    try
    {
        if (variable_struct_exists(global.__skills_map, arg0))
        {
            global.__skill_current = arg0;
            var _method = variable_struct_get(global.__skills_map, arg0);
            _method = method(id, _method);
            return _method();
        }
    }
    catch (_exception)
    {
        var _string = scr_exception_get_string(_exception);
        var _pre = "Skill " + string(global.__skill_current) + "\n";
        _pre += ("Owner " + object_get_name(object_index) + "\n");
        _pre += ("Game Version" + string("0.9.4.25") + "\n\n");
        _string = _pre + _string;
        clipboard_set_text(_string);
        show_message(_string);
        return -20;
    }
    
    return 2;
}

global.__skills_map = scr_skills_priority_struct();
global.__skill_current = "N/A";
global.__skill_current_check = true;
global.__skill_unit = -4;

function scr_enemy_skill_bleed_bandage()
{
    return scr_instance_exists_in_list(6043) && scr_instance_exists_in_list(6185, consum_list);
}

function scr_enemy_skill_wound_splint()
{
    return scr_instance_exists_in_list(5965) && scr_instance_exists_in_list(6186, consum_list);
}

function scr_enemy_skill_hp_essence()
{
    return HP < (max_hp * 0.5) && scr_instance_exists_in_list(6187, consum_list);
}
