Unholy_Damage = 0;

if (is_execute)
    exit;

if (instance_exists(target))
{
    if (target.typeID != "vampire" && target.typeID != "undead")
    {
        Unholy_Damage = 9;
        Bodypart_Target = choose("rlegs", "legs");
        event_inherited();
    }
    else
    {
        with (target)
            scr_restore_hp(id, 0.09 * max_hp, scr_actionsLogGetName(other.id));
        
        damage_done = 0;
    }
    
    with (target)
    {
        scr_guiAnimation_ext(x, y, 195, 1, 1, 0, 16777215, 0);
        scr_audio_play_at(2015);
    }
    
    if (damage_done > 0)
    {
        if (instance_exists(target) && instance_exists(owner) && scr_chance_value(26 - target.Knockback_Resistance))
            scr_effect_create(5922, 2, target, owner);
        
        with (owner)
            scr_temp_incr_atr("max_hp", 6, -4, id, id);
    }
}
