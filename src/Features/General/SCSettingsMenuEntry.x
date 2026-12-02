#import "../../InstagramHeaders.h"
#import "../../Settings/SCISettingsViewController.h"

// Show InstagramPremium tweak settings by holding on the settings/more icon under profile for ~1 second
%hook IGBadgedNavigationButton
- (void)didMoveToWindow {
    %orig;

    if ([self.accessibilityIdentifier isEqualToString:@"profile-more-button"] ||
        [self.accessibilityIdentifier containsString:@"more"] ||
        [self.accessibilityIdentifier containsString:@"settings"]) {
        [self addLongPressGestureRecognizer];
    }

    return;
}

%new - (void)addLongPressGestureRecognizer {
    if (![SCIUtils existingLongPressGestureRecognizerForView:self]) {
        NSLog(@"[InstagramPremium] Adding tweak settings long press gesture recognizer");

        UILongPressGestureRecognizer *longPress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPress:)];
        longPress.minimumPressDuration = 0.5;
        [self addGestureRecognizer:longPress];
    }
}
%new - (void)handleLongPress:(UILongPressGestureRecognizer *)sender {
    if (sender.state != UIGestureRecognizerStateBegan) return;
    
    NSLog(@"[InstagramPremium] Tweak settings gesture activated");

    [SCIUtils showSettingsVC:[self window]];
}
%end

// Quick access to tweak settings by holding on home tab button
%hook IGTabBarButton
- (void)didMoveToSuperview {
    %orig;

    // Only work on home/feed tab
    if (![self.accessibilityIdentifier isEqualToString:@"mainfeed-tab"]) return;
    
    if ([SCIUtils getBoolPref:@"settings_shortcut"] && ![SCIUtils existingLongPressGestureRecognizerForView:self]) {
        UILongPressGestureRecognizer *longPress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPress:)];
        longPress.minimumPressDuration = 0.4;
        
        // Take precidence over existing gesture recognizers
        for (UIGestureRecognizer *existing in self.gestureRecognizers) {
            [existing requireGestureRecognizerToFail:longPress];
        }
        
        [self addGestureRecognizer:longPress];
    }
}
%new - (void)handleLongPress:(UILongPressGestureRecognizer *)sender {
    if (sender.state != UIGestureRecognizerStateBegan) return;

    [SCIUtils showSettingsVC:[self window]];
}
%end

// Guaranteed fallback: 3-finger long press anywhere on screen opens InstagramPremium settings
%hook IGRootViewController
- (void)viewDidLoad {
    %orig;

    UILongPressGestureRecognizer *threeFingerHold = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(igp_handleThreeFingerSettings:)];
    threeFingerHold.minimumPressDuration = 0.5;
    threeFingerHold.numberOfTouchesRequired = 3;
    [self.view addGestureRecognizer:threeFingerHold];
}
%new - (void)igp_handleThreeFingerSettings:(UILongPressGestureRecognizer *)sender {
    if (sender.state != UIGestureRecognizerStateBegan) return;
    [SCIUtils showSettingsVC:nil];
}
%end