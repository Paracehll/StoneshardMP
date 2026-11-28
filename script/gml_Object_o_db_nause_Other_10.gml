var _id = id;

with (target)
{
    with (instance_create_depth(x, y, 0, o_vomith_effect))
        target = other.id;
    
    scr_audio_play_at(choose(1232, 1233, 1234));
    
    if (is_player())
    {
        scr_immunity_change(-4);
        scr_stop_player();
    }
    
    if (scr_instance_exists_in_list(5925))
    {
        var _damage = scr_pure_damage(_id, id, 0.5 * max_hp, false);
        
        if (scr_actionsLogVisible(id))
            scr_actionsLog("vomitSuffocation", [scr_actionsLogGetName(id), scr_colorTextStringColorTagApply(_damage, "~w~")]);
    }
}

event_inherited();
