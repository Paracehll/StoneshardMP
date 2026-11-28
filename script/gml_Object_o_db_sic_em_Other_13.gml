event_inherited();

if (object_is_ancestor(attacker.object_index, o_bandit_dog_parent) && attacker.faction_key == "Brigand")
    add_damage = damage * 0.5;
