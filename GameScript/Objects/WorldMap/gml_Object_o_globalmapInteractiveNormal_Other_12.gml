event_inherited();

if (scr_globalmapIsBorder(highlightGridX, highlightGridY))
    exit;

if (scr_globalmapFogExists(highlightGridX, highlightGridY) && !scr_globalmapPaperExists(highlightGridX, highlightGridY, true) && !scr_globalmapRumorExists(highlightGridX, highlightGridY))
    exit;

highlightID = scr_globalmapHighlightCreate(highlightGridX, highlightGridY, 0, scr_globalmapHighlightGetHoverObject(highlightGridX, highlightGridY), hoverPlacementsArray);
