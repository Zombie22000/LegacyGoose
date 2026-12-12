#import <UIKit/UIKit.h>
#import <LegacyGoose.h>

@interface PXColorfulGoose : NSObject<MGMod> {
	CGFloat hue;
}
- (void)handleFrameInState:(MGGooseFrameState)state;
@property (nonatomic, assign) BOOL enabled;
@end