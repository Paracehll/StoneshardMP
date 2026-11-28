event_inherited();

if (attack_result != "block" && attack_result != "miss" && attack_result != "fumbleBlock" && attack_result != "critBlock")
    attack_count++;

with (effect_id)
    attacks = other.attack_count;
