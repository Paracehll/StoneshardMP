with (o_skill_aoe_zone)
{
    if (main_owner == other.id)
    {
        spell = other.object_index;
        name = ds_map_find_value(global.skill_name_text, "Flesh_Explosion");
        Unholy_Damage = other.Unholy_Damage;
        Caustic_Damage = other.Caustic_Damage;
        is_activate = true;
        visible = false;
        is_visisble_lock = false;
        image_xscale = 1;
        image_yscale = 1;
        event_perform(ev_alarm, 2);
        
        if (place_meeting(x, y, o_wall))
            instance_destroy();
    }
}
