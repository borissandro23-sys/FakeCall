#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <CoreFoundation/CoreFoundation.h>

static UIWindow *FCWindow = nil;

@interface FCFakeCallController : UIViewController
@property(nonatomic, strong) UILabel *statusLabel;
@property(nonatomic, strong) UIButton *endButton;
@property(nonatomic, strong) UIStackView *incomingButtons;
@end

@implementation FCFakeCallController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.035 green:0.045 blue:0.075 alpha:1.0];

    CAGradientLayer *gradient = [CAGradientLayer layer];
    gradient.frame = UIScreen.mainScreen.bounds;
    gradient.colors = @[
        (id)[UIColor colorWithRed:0.13 green:0.16 blue:0.23 alpha:1].CGColor,
        (id)[UIColor colorWithRed:0.035 green:0.045 blue:0.075 alpha:1].CGColor,
        (id)[UIColor blackColor].CGColor
    ];
    gradient.locations = @[@0.0, @0.55, @1.0];
    [self.view.layer insertSublayer:gradient atIndex:0];

    UIVisualEffectView *blur = [[UIVisualEffectView alloc] initWithEffect:
        [UIBlurEffect effectWithStyle:UIBlurEffectStyleDark]];
    blur.translatesAutoresizingMaskIntoConstraints = NO;
    blur.alpha = 0.28;
    [self.view addSubview:blur];

    UILabel *demo = [[UILabel alloc] init];
    demo.translatesAutoresizingMaskIntoConstraints = NO;
    demo.text = @"ДЕМО · РЕАЛЬНОГО ЗВОНКА НЕТ";
    demo.textColor = [UIColor colorWithRed:1.0 green:0.82 blue:0.42 alpha:1.0];
    demo.font = [UIFont systemFontOfSize:11 weight:UIFontWeightBold];
    demo.textAlignment = NSTextAlignmentCenter;
    demo.backgroundColor = [UIColor colorWithWhite:0 alpha:0.28];
    demo.layer.cornerRadius = 12;
    demo.layer.masksToBounds = YES;
    [self.view addSubview:demo];

    UILabel *incoming = [[UILabel alloc] init];
    incoming.translatesAutoresizingMaskIntoConstraints = NO;
    incoming.text = @"входящий вызов";
    incoming.textColor = [UIColor colorWithWhite:1 alpha:0.72];
    incoming.font = [UIFont systemFontOfSize:17 weight:UIFontWeightRegular];
    incoming.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:incoming];

    UIImageView *avatar = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:@"person.crop.circle.fill"]];
    avatar.translatesAutoresizingMaskIntoConstraints = NO;
    avatar.tintColor = [UIColor colorWithWhite:1 alpha:0.72];
    avatar.contentMode = UIViewContentModeScaleAspectFit;
    [self.view addSubview:avatar];

    UILabel *name = [[UILabel alloc] init];
    name.translatesAutoresizingMaskIntoConstraints = NO;
    name.text = @"Тестовый контакт";
    name.textColor = UIColor.whiteColor;
    name.font = [UIFont systemFontOfSize:31 weight:UIFontWeightLight];
    name.textAlignment = NSTextAlignmentCenter;
    name.adjustsFontSizeToFitWidth = YES;
    name.minimumScaleFactor = 0.75;
    [self.view addSubview:name];

    UILabel *detail = [[UILabel alloc] init];
    detail.translatesAutoresizingMaskIntoConstraints = NO;
    detail.text = @"мобильный";
    detail.textColor = [UIColor colorWithWhite:1 alpha:0.68];
    detail.font = [UIFont systemFontOfSize:15];
    detail.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:detail];

    self.statusLabel = [[UILabel alloc] init];
    self.statusLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.statusLabel.text = @"демо-вызов ожидает ответа";
    self.statusLabel.textColor = [UIColor colorWithWhite:1 alpha:0.72];
    self.statusLabel.font = [UIFont systemFontOfSize:14];
    self.statusLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:self.statusLabel];

    UIButton *decline = [self callButtonWithSymbol:@"phone.down.fill"
                                               color:[UIColor colorWithRed:0.96 green:0.23 blue:0.25 alpha:1]
                                               title:@"Отклонить"];
    [decline addTarget:self action:@selector(endDemo) forControlEvents:UIControlEventTouchUpInside];

    UIButton *answer = [self callButtonWithSymbol:@"phone.fill"
                                              color:[UIColor colorWithRed:0.27 green:0.78 blue:0.36 alpha:1]
                                              title:@"Ответить"];
    [answer addTarget:self action:@selector(answerDemo) forControlEvents:UIControlEventTouchUpInside];

    self.incomingButtons = [[UIStackView alloc] initWithArrangedSubviews:@[decline, answer]];
    self.incomingButtons.translatesAutoresizingMaskIntoConstraints = NO;
    self.incomingButtons.axis = UILayoutConstraintAxisHorizontal;
    self.incomingButtons.alignment = UIStackViewAlignmentTop;
    self.incomingButtons.distribution = UIStackViewDistributionEqualSpacing;
    self.incomingButtons.layoutMargins = UIEdgeInsetsMake(0, 34, 0, 34);
    self.incomingButtons.layoutMarginsRelativeArrangement = YES;
    [self.view addSubview:self.incomingButtons];

    self.endButton = [self callButtonWithSymbol:@"phone.down.fill"
                                          color:[UIColor colorWithRed:0.96 green:0.23 blue:0.25 alpha:1]
                                          title:@"Завершить демо"];
    self.endButton.hidden = YES;
    [self.endButton addTarget:self action:@selector(endDemo) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.endButton];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [blur.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [blur.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [blur.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [blur.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [demo.topAnchor constraintEqualToAnchor:safe.topAnchor constant:12],
        [demo.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [demo.heightAnchor constraintEqualToConstant:26],
        [demo.widthAnchor constraintGreaterThanOrEqualToConstant:210],
        [incoming.topAnchor constraintEqualToAnchor:demo.bottomAnchor constant:30],
        [incoming.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [avatar.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [avatar.topAnchor constraintEqualToAnchor:incoming.bottomAnchor constant:30],
        [avatar.widthAnchor constraintEqualToConstant:104],
        [avatar.heightAnchor constraintEqualToConstant:104],
        [name.topAnchor constraintEqualToAnchor:avatar.bottomAnchor constant:18],
        [name.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [name.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
        [detail.topAnchor constraintEqualToAnchor:name.bottomAnchor constant:7],
        [detail.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.statusLabel.topAnchor constraintEqualToAnchor:detail.bottomAnchor constant:12],
        [self.statusLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.incomingButtons.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.incomingButtons.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.incomingButtons.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-32],
        [self.endButton.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.endButton.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-32]
    ]];

    [self.view bringSubviewToFront:demo];
}

- (UIButton *)callButtonWithSymbol:(NSString *)symbol color:(UIColor *)color title:(NSString *)title {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.translatesAutoresizingMaskIntoConstraints = NO;
    [button setImage:[UIImage systemImageNamed:symbol] forState:UIControlStateNormal];
    [button setTitle:[@"  " stringByAppendingString:title] forState:UIControlStateNormal];
    [button setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    button.tintColor = UIColor.whiteColor;
    button.backgroundColor = color;
    button.layer.cornerRadius = 29;
    button.titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
    button.contentEdgeInsets = UIEdgeInsetsMake(0, 18, 0, 18);
    [button.heightAnchor constraintEqualToConstant:58].active = YES;
    return button;
}

- (void)answerDemo {
    self.statusLabel.text = @"демо-вызов активен";
    self.incomingButtons.hidden = YES;
    self.endButton.hidden = NO;
    [UIView transitionWithView:self.statusLabel duration:0.25 options:UIViewAnimationOptionTransitionCrossDissolve animations:nil completion:nil];
}

- (void)endDemo {
    [UIView animateWithDuration:0.2 animations:^{
        FCWindow.alpha = 0;
    } completion:^(BOOL finished) {
        FCWindow.hidden = YES;
        FCWindow.rootViewController = nil;
        FCWindow = nil;
    }];
}

@end

static void FCShowDemoCall(void) {
    if (FCWindow != nil) return;

    dispatch_async(dispatch_get_main_queue(), ^{
        if (FCWindow != nil) return;
        FCWindow = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
        FCWindow.windowLevel = UIWindowLevelAlert + 100;
        FCWindow.rootViewController = [FCFakeCallController new];
        FCWindow.alpha = 0;
        FCWindow.hidden = NO;
        [FCWindow makeKeyAndVisible];
        [UIView animateWithDuration:0.25 animations:^{
            FCWindow.alpha = 1;
        }];
        NSLog(@"[FakeCall15] Demo call screen shown");
    });
}

static void FCNotificationCallback(CFNotificationCenterRef center,
                                   void *observer,
                                   CFStringRef name,
                                   const void *object,
                                   CFDictionaryRef userInfo) {
    FCShowDemoCall();
}

%ctor {
    @autoreleasepool {
        CFNotificationCenterAddObserver(
            CFNotificationCenterGetDarwinNotifyCenter(),
            NULL,
            FCNotificationCallback,
            CFSTR("com.borissandro.fakecall15/show"),
            NULL,
            CFNotificationSuspensionBehaviorDeliverImmediately
        );
        NSLog(@"[FakeCall15] Loaded. Send Darwin notification to show demo call.");
    }
}
