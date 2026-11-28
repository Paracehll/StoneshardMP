function scr_bs_lang()
{
    if (!variable_global_exists("language") || !is_numeric(global.language))
        return 2;
    
    var lang = round(global.language);
    
    if (lang < 1 || lang > 12)
        return 2;
    
    return lang;
}
