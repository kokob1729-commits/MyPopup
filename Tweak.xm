#import <UIKit/UIKit.h>

static BOOL hasShownCustomPopup = NO;

@interface KKPopupHandler : NSObject
+ (void)openMainChannel;
+ (void)openSecondChannel;
+ (void)dismissPopup:(UIButton *)sender;
@end

@implementation KKPopupHandler
+ (void)openMainChannel {
    NSString *link = [@"https://t.me" stringByAppendingString:@"kkgaming699"];
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:link] options:@{} completionHandler:nil];
}
+ (void)openSecondChannel {
    NSString *link = [@"https://t.me" stringByAppendingString:@"kkgaming699"];
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:link] options:@{} completionHandler:nil];
}
+ (void)dismissPopup:(UIButton *)sender {
    UIView *overlay = sender.superview.superview;
    [UIView animateWithDuration:0.25 animations:^{
        overlay.alpha = 0.0;
    } completion:^(BOOL finished) {
        [overlay removeFromSuperview];
    }];
}
@end

%hook UIWindow
- (void)makeKeyAndVisible {
    %orig;
    if (!hasShownCustomPopup) {
        hasShownCustomPopup = YES;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            UIWindow *keyWindow = self;
            if (!keyWindow) return;

            UIView *overlay = [[UIView alloc] initWithFrame:keyWindow.bounds];
            overlay.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.55];
            overlay.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;

            CGFloat cardW = MIN(keyWindow.bounds.size.width - 48, 360);
            CGFloat cardH = 310;
            UIView *card = [[UIView alloc] initWithFrame:CGRectMake((keyWindow.bounds.size.width - cardW)/2, (keyWindow.bounds.size.height - cardH)/2, cardW, cardH)];
            card.backgroundColor = [UIColor colorWithWhite:0.95 alpha:0.92];
            card.layer.cornerRadius = 24;
            card.layer.borderWidth = 1.5;
            card.layer.borderColor = [[UIColor whiteColor] colorWithAlphaComponent:0.8].CGColor;
            card.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;

            UILabel *titleLbl = [[UILabel alloc] initWithFrame:CGRectMake(20, 20, cardW - 40, 32)];
            titleLbl.text = @"KK GAMING";
            titleLbl.textAlignment = NSTextAlignmentCenter;
            titleLbl.font = [UIFont boldSystemFontOfSize:22];
            titleLbl.textColor = [UIColor darkGrayColor];
            [card addSubview:titleLbl];

            UIButton *btn1 = [UIButton buttonWithType:UIButtonTypeSystem];
            btn1.frame = CGRectMake(18, 70, cardW - 36, 56);
            btn1.backgroundColor = [[UIColor whiteColor] colorWithAlphaComponent:0.75];
            btn1.layer.cornerRadius = 14;
            [btn1 setTitle:@"🎮  Modded Games & Apps (@kkgaming699)" forState:UIControlStateNormal];
            [btn1 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
            btn1.titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
            [btn1 addTarget:[KKPopupHandler class] action:@selector(openMainChannel) forControlEvents:UIControlEventTouchUpInside];
            [card addSubview:btn1];

            UIButton *btn2 = [UIButton buttonWithType:UIButtonTypeSystem];
            btn2.frame = CGRectMake(18, 138, cardW - 36, 56);
            btn2.backgroundColor = [[UIColor whiteColor] colorWithAlphaComponent:0.75];
            btn2.layer.cornerRadius = 14;
            [btn2 setTitle:@"📢  Join Telegram Channel (@kkgaming699)" forState:UIControlStateNormal];
            [btn2 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
            btn2.titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
            [btn2 addTarget:[KKPopupHandler class] action:@selector(openSecondChannel) forControlEvents:UIControlEventTouchUpInside];
            [card addSubview:btn2];

            UIButton *closeBtn = [UIButton buttonWithType:UIButtonTypeSystem];
            closeBtn.frame = CGRectMake(18, 220, cardW - 36, 50);
            closeBtn.backgroundColor = [UIColor whiteColor];
            closeBtn.layer.cornerRadius = 25;
            [closeBtn setTitle:@"Join & Continue 🖤" forState:UIControlStateNormal];
            [closeBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
            closeBtn.titleLabel.font = [UIFont boldSystemFontOfSize:16];
            [closeBtn addTarget:[KKPopupHandler class] action:@selector(dismissPopup:) forControlEvents:UIControlEventTouchUpInside];
            [card addSubview:closeBtn];

            [overlay addSubview:card];
            [keyWindow addSubview:overlay];
        });
    }
}
%end
