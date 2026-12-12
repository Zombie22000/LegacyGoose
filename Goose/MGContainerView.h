#import <UIKit/UIKit.h>

@interface MGContainerView : UIView {
	UIView *_visualEffect;
}
@property (nonatomic, readonly, strong) UIView *contentView;
@property (nonatomic, assign) BOOL hideOnTap;
@end