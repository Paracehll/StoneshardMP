event_inherited();
var _id = id;

if (is_player(target))
    scr_psy_change("MoraleSituational", -2, "db_fire");

with (target)
{
    var _light_radius = 1;
    
    if (burning_size != 1)
        _light_radius = 2;
    
    scr_light_grid_set(grid_x, grid_y, _light_radius);
    light_pyrophobia_force = true;
}

var _fireEffectCount = 0;

with (o_enemy)
{
    if (scr_instance_exists_in_list(5912))
        _fireEffectCount++;
}

if (_fireEffectCount >= 4)
    scr_steam_achivment("Dr._Phlogiston,_I_Presume");

with (target)
{
    __dsDebuggerMapClear(other.data);
    var dmg = round((8 + min(math_round(0.01 * max_hp), 10)) * (1 - (Fortitude / 100)));
    ds_map_add(other.data, "Fire_Damage_Self", dmg);
    ds_map_add(other.data, "FMB", 35);
    ds_map_add(other.data, "Cooldown_Reduction", 100);
    ds_map_add(other.data, "Abilities_Energy_Cost", 100);
    
    with (o_pass_skill_flame_saturation)
    {
        if (is_player(owner))
        {
            if (other.visible)
                event_user(2);
        }
        else if (instance_exists(owner))
        {
            if (owner.target == other.id)
                event_user(2);
        }
    }
    
    with (scr_instance_exists_in_list(5933))
    {
        if (duration > 0)
            instance_destroy(_id);
    }
}

if (is_data_exist)
{
    duration = min(duration, 10);
    
    with (target)
    {
        if (is_player())
        {
            if (other.duration > 4)
                scr_random_speech("debuffFire");
            else
                scr_random_speech("debuffDOT");
        }
        else if (object_is_ancestor(object_index, o_Bandit))
        {
            var _isAlly = false;
            _isAlly = scr_enemy_find_ally_target(false, false, VSN, true);
            
            if (_isAlly)
                scr_random_speech("fireAlliesBandit", -4, id);
            else
                scr_random_speech("fireBandit", -4, id);
        }
    }
    
    if (!is_load)
        scr_characterBuffReceived("fire");
    
    scr_morale_debuff(33, target, id);
    effect_id = scr_onUnitEffectCreate(target, 2339, -158, 0, 0, true);
    scr_audio_play_at(choose(1781, 1782));
}
