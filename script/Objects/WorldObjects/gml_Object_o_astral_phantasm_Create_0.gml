event_inherited();
scr_param("Phantasm");
is_life = true;
is_life_anim = true;
is_flying = true;
is_flying_anim = true;
flying_amplitude = 1.5;
flying_height = 3;
flying_height_current = flying_height;
is_corpse_spawn = false;
corpse_type = -4;
shadow_spr = 9502;
distance_limit = 2;
is_sprite_duplicated = -1;
alarm[10] = 1;
death_sound = 2435;
emo_death_sound = -4;
scr_unitRenderHiddenUpdate(id, true);
scr_create_skill_map("Arcane_Tether");
scr_create_skill_map("Mana_Siphoning");
scr_create_skill_passive(2193);
scr_onUnitEffectCreate(id, 2761, -50);
maskEffect = scr_onUnitEffectCreate(id, 2742, -51);
scr_onUnitEffectCreate(id, 2534, -150, 0, 0, true);

on_damage_method = function(arg0)
{
    var _id = id;
    
    with (arg0)
    {
        if (instance_is(id, 3804))
        {
            if (last_attacker_phantasm != _id && last_attacker_phantasm != -4)
                imaginaryFriendsKilled = true;
            
            last_attacker_phantasm = _id;
        }
    }
};

scr_light_grid_set(grid_x, grid_y, 0);
