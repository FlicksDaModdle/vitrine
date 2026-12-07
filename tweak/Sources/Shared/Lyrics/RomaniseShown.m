// The places with room for one line (the lock screen, its lyric artwork, the Live Activity) by Romanized lyrics:
// apart from Romanise.m, which the lock screen add-on builds too without the tweak's preferences.
#import "Core/SGCore.h"
#import "Lyrics.h"

NSString *SGLyricsShownLine(NSString *text) {
    if (!text.length || !SGFlag(SGKeyLyricsRomanised, NO) || !SGFlag(SGKeyLyricsRomanisedReplace, NO)) return text;
    return SGLyricsRomanised(text, NO) ?: text;
}

NSString *SGLyricsLineUnder(NSString *text) {
    if (!text.length || !SGFlag(SGKeyLyricsRomanised, NO) || SGFlag(SGKeyLyricsRomanisedReplace, NO)) return nil;
    return SGLyricsRomanised(text, NO);
}
