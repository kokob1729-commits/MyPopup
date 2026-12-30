#import <UIKit/UIKit.h>

static BOOL hasShownPopup = NO;

%hook UIWindow
- (void)makeKeyAndVisible {
    %orig;
    if (!hasShownPopup) {
        hasShownPopup = YES;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            UIViewController *rootVC = self.rootViewController;
            while (rootVC.presentedViewController) {
                rootVC = rootVC.presentedViewController;
            }
            if (rootVC) {
                UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"KK-Gaming"
                                                                             message:@"Join our Telegram Channel for more modded games!"
                                                                      preferredStyle:UIAlertControllerStyleAlert];

                UIAlertAction *joinAction = [UIAlertAction actionWithTitle:@"Join Telegram" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
                    NSString *link = [@"https://t.me/" stringByAppendingString:@"kkgaming699"];
                    NSURL *url = [NSURL URLWithString:link];
                    [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
                }];

                UIAlertAction *closeAction = [UIAlertAction actionWithTitle:@"Continue" style:UIAlertActionStyleCancel handler:nil];

                [alert addAction:joinAction];
                [alert addAction:closeAction];
                [rootVC presentViewController:alert animated:YES completion:nil];
            }
        });
    }
}
%end
