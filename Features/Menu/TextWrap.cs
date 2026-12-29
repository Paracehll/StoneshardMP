using System;
using System.Collections.Generic;
using StoneForge;

namespace StoneshardMP.Features.Menu;

// The game's draw_text_ext - Draw.TextWrapped, what a tooltip's text is drawn with - breaks a line on spaces
// only: a run of characters without them (a sentence in Chinese, say) is one word to it, and a word is never
// broken, so such a tooltip drew as one long line running off its frame, where English wrapped as it should.
// Wrapping here, before the text is set as a tooltip, breaks where the writing does: between words where
// there are words, between characters where there are none.
public static class TextWrap
{
    // A tooltip's lines are drawn at most 200 units wide (the hover frame's own limit, in UIScreen); a little
    // inside it, so a line measured to the edge still fits when it's drawn.
    public const double TooltipWidth = 198;

    /// <summary>The text with a line break wherever it doesn't fit <paramref name="width"/>: at a space where
    /// the writing has them, else at a character.</summary>
    public static string Wrap(string text, double width)
    {
        var lines = new List<string>();
        foreach (string paragraph in text.Split('\n'))
            WrapParagraph(paragraph, width, lines);
        return string.Join("\n", lines);
    }

    // One paragraph (no breaks of its own) into lines that fit: the most of it that fits, taken back to the
    // last space in it where there is one - a writing without spaces (Chinese) breaks where it stopped.
    private static void WrapParagraph(string text, double width, List<string> lines)
    {
        int start = 0;
        while (start < text.Length)
        {
            int end = Fits(text, start, width);
            if (end < text.Length)
            {
                int space = text.LastIndexOf(' ', end - 1, end - start);
                if (space > start)
                    end = space;
            }
            lines.Add(text[start..end]);
            start = end;
            while (start < text.Length && text[start] == ' ')
                start++;
        }
    }

    // The most of text[start..] that measures within the width: a binary search on its length, as the game's
    // own text box lays its lines out - and at least one character (a pair, where the first is a high
    // surrogate), so even a word wider than the width makes a line of its own and goes on from there.
    private static int Fits(string text, int start, double width)
    {
        int low = start, high = text.Length;
        while (low < high)
        {
            int middle = low + (high - low + 1) / 2;
            if (Draw.TextWidth(text[start..middle]) <= width)
                low = middle;
            else
                high = middle - 1;
        }
        if (low == start)
            low = Math.Min(text.Length, start + (char.IsHighSurrogate(text[start]) ? 2 : 1));
        else if (low < text.Length && char.IsLowSurrogate(text[low]))
            low--;
        return low;
    }
}
