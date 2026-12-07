if (dead_voice_tag != "" && can_speak)
{
    with (instance_create_depth(x, y, depth, o_speech_emitter))
    {
        name = scr_id_get_name(other.id);
        voice_tag = other.dead_voice_tag;
        emitter_show_time = room_speed * 1.5;
        chance = string_to_real(ds_map_find_value(global.speech_chance, voice_tag));
    }
}

if (ammoCount && arrowTypeUsed != -4)
    scr_enemy_inventory_add(id, arrowTypeDrop, ammoCount);

instance_destroy();

if (blood_emit)
    scr_blood_emit((blood_counter * 2) + random(blood_counter * 3), 5 + random(10), drawdir + 90, part_order);
