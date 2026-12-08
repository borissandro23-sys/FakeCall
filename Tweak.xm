#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <CoreFoundation/CoreFoundation.h>

static UIWindow *FCWindow = nil;

@interface FCFakeCallController : UIViewController
@property(nonatomic, strong) UILabel *statusLabel;
@property(nonatomic, strong) UIButton *endButton;
@end

@implementation FCFakeCallController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.055 green:0.075 blue:0.11 alpha:1.0];

    UILabel *demo = [[UILabel alloc] init];
    demo.translatesAutoresizingMaskIntoConstraints = NO;
    demo.text = @"ДЕМО · ВХОДЯЩИЙ ВЫЗОВ";
    demo.textColor = [UIColor colorWithRed:1.0 green:0.78 blue:0.32 alpha:1.0];
    demo.font = [UIFont systemFontOfSize:12 weight:UIFontWeightBold];
    demo.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:demo];

    UILabel *avatar = [[UILabel alloc] init];
    avatar.translatesAutoresizingMaskIntoConstraints = NO;
    avatar.text = @"Т";
    avatar.textAlignment = NSTextAlignmentCenter;
    avatar.textColor = UIColor.whiteColor;
    avatar.font = [UIFont systemFontOfSize:54 weight:UIFontWeightLight];
    avatar.backgroundColor = [UIColor colorWithWhite:1 alpha:0.14];
    avatar.layer.cornerRadius = 58;
    avatar.layer.masksToBounds = YES;
    [self.view addSubview:avatar];

    UILabel *name = [[UILabel alloc] init];
    name.translatesAutoresizingMaskIntoConstraints = NO;
    name.text = @"Тестовый контакт";
    name.textColor = UIColor.whiteColor;
    name.font = [UIFont systemFontOfSize:30 weight:UIFontWeightMedium];
    name.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:name];

    UILabel *subtitle = [[UILabel alloc] init];
    subtitle.translatesAutoresizingMaskIntoConstraints = NO;
    subtitle.text = @"Вызов создан FakeCall15. Реального звонка нет.";
    subtitle.textColor = [UIColor colorWithWhite:1 alpha:0.65];
    subtitle.font = [UIFont systemFontOfSize:14];
    subtitle.textAlignment = NSTextAlignmentCenter;
    subtitle.numberOfLines = 0;
    [self.view addSubview:subtitle];

    self.statusLabel = [[UILabel alloc] init];
    self.statusLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.statusLabel.text = @"входящий демо-вызов…";
    self.statusLabel.textColor = [UIColor colorWithWhite:1 alpha:0.7];
    self.statusLabel.font = [UIFont systemFontOfSize:15];
    self.statusLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:self.statusLabel];

    UIButton *decline = [self makeButton:@"Отклонить" color:[UIColor colorWithRed:0.88 green:0.22 blue:0.25 alpha:1]];
    [decline addTarget:self action:@selector(endDemo) forControlEvents:UIControlEventTouchUpInside];

    UIButton *answer = [self makeButton:@"Ответить (демо)" color:[UIColor colorWithRed:0.20 green:0.68 blue:0.39 alpha:1]];
    [answer addTarget:self action:@selector(answerDemo) forControlEvents:UIControlEventTouchUpInside];

    self.endButton = [self makeButton:@"Завершить демо-вызов" color:[UIColor colorWithWhite:1 alpha:0.18]];
    self.endButton.hidden = YES;
    [self.endButton addTarget:self action:@selector(endDemo) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:decline];
    [self.view addSubview:answer];
    [self.view addSubview:self.endButton];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [demo.topAnchor constraintEqualToAnchor:safe.topAnchor constant:24],
        [demo.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [avatar.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [avatar.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor constant:-100],
        [avatar.widthAnchor constraintEqualToConstant:116],
        [avatar.heightAnchor constraintEqualToConstant:116],
        [name.topAnchor constraintEqualToAnchor:avatar.bottomAnchor constant:24],
        [name.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [name.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
        [subtitle.topAnchor constraintEqualToAnchor:name.bottomAnchor constant:10],
        [subtitle.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:28],
        [subtitle.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-28],
        [self.statusLabel.topAnchor constraintEqualToAnchor:subtitle.bottomAnchor constant:22],
        [self.statusLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [decline.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:28],
        [decline.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-30],
        [decline.widthAnchor constraintEqualToAnchor:self.view.widthAnchor multiplier:0.42],
        [decline.heightAnchor constraintEqualToConstant:58],
        [answer.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-28],
        [answer.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-30],
        [answer.widthAnchor constraintEqualToAnchor:self.view.widthAnchor multiplier:0.42],
        [answer.heightAnchor constraintEqualToConstant:58],
        [self.endButton.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.endButton.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-30],
        [self.endButton.widthAnchor constraintEqualToAnchor:self.view.widthAnchor multiplier:0.78],
        [self.endButton.heightAnchor constraintEqualToConstant:58]
    ]];
}

- (UIButton *)makeButton:(NSString *)title color:(UIColor *)color {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.translatesAutoresizingMaskIntoConstraints = NO;
    button.backgroundColor = color;
    button.layer.cornerRadius = 29;
    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    button.titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
    return button;
}

- (void)answerDemo {
    self.statusLabel.text = @"демо-вызов активен";
    self.endButton.hidden = NO;
    for (UIView *view in self.view.subviews) {
        if ([view isKindOfClass:UIButton.class] && view != self.endButton) {
            view.hidden = YES;
        }
    }
}

- (void)endDemo {
    FCWindow.hidden = YES;
    FCWindow.rootViewController = nil;
    FCWindow = nil;
}

@end

static void FCShowDemoCall(void) {
    if (FCWindow != nil) return;

    dispatch_async(dispatch_get_main_queue(), ^{
        if (FCWindow != nil) return;
        FCWindow = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
        FCWindow.windowLevel = UIWindowLevelAlert + 100;
        FCWindow.rootViewController = [FCFakeCallController new];
        FCWindow.hidden = NO;
        [FCWindow makeKeyAndVisible];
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
