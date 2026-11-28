if (!instance_exists(owner))
    exit;

category = "weapon";
var hit = 0;

with (o_killing_swing)
{
    array_push(angle_array, other.x);
    array_push(angle_array, other.y);
}

if (target.object_index != o_skill_aoe_zone)
{
    with (owner)
    {
        hit = scr_skill_attack("type");
        
        with (other.target)
            diss += 100;
        
        scr_atr_calc_combat();
    }
    
    var _enemy_count = max(1, enemy_count);
    
    if (owner.attack_result != "miss")
    {
        with (target)
        {
            repeat (_enemy_count)
                scr_temp_effect_update(other.object_index, id, "Bleeding_Resistance", -5, 6, 6);
        }
    }
    
    if (hit)
    {
        if (target.HP < 1 && object_is_ancestor(target.object_index, o_enemy) && iteration < 2)
        {
            with (o_killing_swing)
            {
                alarm[1] = 3;
                angle = other.angle;
            }
        }
        
        with (target)
        {
            with (scr_guiAnimation(556, 1, 1, false))
                image_index = 1;
        }
    }
}
