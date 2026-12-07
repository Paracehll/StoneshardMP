function scr_glmap_getRandomDungeonModification(arg0, arg1 = 100)
{
    var _modification = "N/A";
    
    if (scr_chance_value(arg1))
    {
        switch (arg0)
        {
            case "Crypt":
                _modification = choose("miasma", "spirits", "whispers", "ritual", "trapgate");
                break;
            
            case "Catacombs":
                _modification = choose("cannibals", "fever", "ascension", "summoning", "trapgate");
                break;
            
            case "Bastion":
                _modification = choose("trapgate", "discipline", "carouse", "supplies");
                break;
        }
    }
    
    return _modification;
}
