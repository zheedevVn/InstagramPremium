#import "../../Utils.h"
#import "../../InstagramHeaders.h"

%hook IGDSSegmentedPillBarView
- (void)didMoveToWindow {
    %orig;

    if ([[self delegate] isKindOfClass:%c(IGSearchTypeaheadNavigationHeaderView)]) {
        if ([SCIUtils getBoolPref:@"hide_trending_searches"]) {
            NSLog(@"[InstagramPremium] Hiding trending searches");

            [self removeFromSuperview];
        }
    }
}
%end