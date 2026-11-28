event_inherited();

if (attack_result == "miss")
    stage++;
else if (attack_result == "fumble" || attack_result == "blockFumble")
    atr++;

event_user(5);
