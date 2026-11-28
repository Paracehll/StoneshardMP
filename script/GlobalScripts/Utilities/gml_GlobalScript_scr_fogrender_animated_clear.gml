function scr_fogrender_animated_clear()
{
    if (surface_exists(fogAnim))
        surface_free(fogAnim);
    
    if (surface_exists(upperFogAnim))
        surface_free(upperFogAnim);
}
