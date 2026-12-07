scr_damage_init();

if (instance_exists(owner) && instance_exists(target))
{
    Fire_Damage = 15 * (1 + (owner.Pyromantic_Power / 100));
    event_inherited();
    
    if (instance_exists(o_player))
    {
        if (!disable)
        {
            var _x = target.x + random_range(-4, 4);
            var _y = target.y + random_range(-4, 4);
            
            with (instance_create_depth(_x, _y, 0, o_flamewave_spellimpact))
            {
                scr_skill_destroy_carpet();
                angle = other.angle;
                owner = other.owner;
                sprite_index = s_firewall;
                image_angle = random_range(-15, 15);
                var _id = id;
                
                with (o_flamewave_spellimpact)
                {
                    if (owner == _id.owner && is_execute)
                    {
                        _id.is_execute = true;
                        _id.skip_turn = false;
                        break;
                    }
                }
                
                if (scr_water_filter(_x, _y, _x, _y))
                {
                    repeat (irandom_range(1, 3))
                        instance_create_depth((x - 13) + irandom_range(-6, 6), (y - 13) + irandom_range(-6, 6), 0, o_burning_decails);
                    
                    repeat (irandom(3))
                    {
                        with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
                        {
                            speed = 2 + random(2);
                            direction = random_range(45, 145);
                        }
                    }
                }
            }
            
            with (o_pass_skill_excess_heat)
            {
                target = other.target;
                event_user(3);
            }
            
            if (target.object_index != o_skill_aoe_zone && target.object_index != o_attacked_target)
            {
                if (object_is_ancestor(target.object_index, o_unit))
                {
                    if (is_player(main_owner))
                        scr_skill_category_change_KD(5842, 1);
                    else
                        scr_skill_category_change_KD_enemy(main_owner, -1, "pyromancy");
                }
                
                with (target)
                    scr_restore_mp(id, -other.damage * 2);
            }
            else if (scr_chance_value(25))
            {
                scr_create_fire_on_tile(target.x, target.y, owner);
            }
        }
    }
}
