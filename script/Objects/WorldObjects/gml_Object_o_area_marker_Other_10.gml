if (openLocation)
    scr_glmap_openLocation();

with (scr_guiCreateSimple(global.guiBaseContainerVisible, 6765))
{
    text = other.text;
    
    if (other.addText != "N/A")
    {
        addTextDraw = true;
        addText = other.addText;
        addTextColor = other.addTextColor;
    }
}
