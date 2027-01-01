// The fork's own Blocked songs (spotifyglass.blockedSongs, uri -> @[title, artist]) before upstream's came in: each
// one is put on upstream's list (ArtistBlock.m) once, at launch, and the old list is then left off.
#import "Core/SGCore.h"
#import "ArtistBlock.h"

__attribute__((constructor)) static void SGCarryOverBlockedSongs(void) {
    NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
    NSDictionary *old = [defaults dictionaryForKey:@"spotifyglass.blockedSongs"];
    if (![old isKindOfClass:NSDictionary.class] || !old.count) return;
    dispatch_async(dispatch_get_main_queue(), ^{
        [old enumerateKeysAndObjectsUsingBlock:^(NSString *uri, NSArray *info, BOOL *stop) {
            if (![uri isKindOfClass:NSString.class] || SGSongBlocked(uri)) return;
            NSString *title = [info isKindOfClass:NSArray.class] && info.count > 0 ? info[0] : nil;
            NSString *artist = [info isKindOfClass:NSArray.class] && info.count > 1 ? info[1] : nil;
            SGBlockSong(uri, title, artist);
        }];
        [defaults removeObjectForKey:@"spotifyglass.blockedSongs"];
    });
}
