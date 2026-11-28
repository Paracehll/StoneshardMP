event_inherited();

if (attack_result == "miss" || attack_result == "fumble" || attack_result == "fumbleBlock")
{
    stage--;
    duration += 1;
    event_user(5);
}
