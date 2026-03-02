//
//  FUIButton.m
//  FlatUI
//
//  Created by Jack Flintermann on 5/7/13.
//  Copyright (c) 2013 Jack Flintermann. All rights reserved.
//

#import "FUIButton.h"
#import "UIImage+FlatUI.h"

@interface FUIButton()
@property(nonatomic) UIEdgeInsets defaultEdgeInsets;
@property(nonatomic) UIEdgeInsets normalEdgeInsets;
@property(nonatomic) UIEdgeInsets highlightedEdgeInsets;
@end

@implementation FUIButton

- (id)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
        self.defaultEdgeInsets = self.titleEdgeInsets;
#pragma clang diagnostic pop

        if (@available(iOS 15.0, *)) {
            if (self.configuration) {
                self.defaultEdgeInsets = UIEdgeInsetsMake(self.configuration.contentInsets.top,
                                                          self.configuration.contentInsets.leading,
                                                          self.configuration.contentInsets.bottom,
                                                          self.configuration.contentInsets.trailing);
            }
        }
    }
    return self;
}

- (void) setTitleEdgeInsets:(UIEdgeInsets)titleEdgeInsets {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
    [super setTitleEdgeInsets:titleEdgeInsets];
#pragma clang diagnostic pop

    self.defaultEdgeInsets = titleEdgeInsets;
    
    if (@available(iOS 15.0, *)) {
        if (self.configuration) {
            UIButtonConfiguration *config = self.configuration;
            config.contentInsets = NSDirectionalEdgeInsetsMake(titleEdgeInsets.top,
                                                               titleEdgeInsets.left,
                                                               titleEdgeInsets.bottom,
                                                               titleEdgeInsets.right);
            self.configuration = config;
        }
    }
    
    [self setShadowHeight:self.shadowHeight];
}

- (void) setHighlighted:(BOOL)highlighted {
    UIEdgeInsets insets = highlighted ? self.highlightedEdgeInsets : self.normalEdgeInsets;
    
    if (@available(iOS 15.0, *)) {
        if (self.configuration) {
            UIButtonConfiguration *config = self.configuration;
            config.contentInsets = NSDirectionalEdgeInsetsMake(insets.top,
                                                               insets.left,
                                                               insets.bottom,
                                                               insets.right);
            self.configuration = config;
        } else {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
            [super setTitleEdgeInsets:insets];
#pragma clang diagnostic pop
        }
    } else {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
        [super setTitleEdgeInsets:insets];
#pragma clang diagnostic pop
    }
    [super setHighlighted:highlighted];
}

- (void) setCornerRadius:(CGFloat)cornerRadius {
    _cornerRadius = cornerRadius;
    [self configureFlatButton];
}

- (void) setButtonColor:(UIColor *)buttonColor {
    _buttonColor = buttonColor;
    [self configureFlatButton];
}

- (void) setShadowColor:(UIColor *)shadowColor {
    _shadowColor = shadowColor;
    [self configureFlatButton];
}

- (void) setHighlightedColor:(UIColor *)highlightedColor {
    _highlightedColor = highlightedColor;
    [self configureFlatButton];
}

- (void) setDisabledColor:(UIColor *)disabledColor {
    _disabledColor = disabledColor;
    [self configureFlatButton];
}

- (void) setDisabledShadowColor:(UIColor *)disabledShadowColor {
    _disabledShadowColor = disabledShadowColor;
    [self configureFlatButton];
}

- (void) setShadowHeight:(CGFloat)shadowHeight {
    _shadowHeight = shadowHeight;
    UIEdgeInsets insets = self.defaultEdgeInsets;
    insets.top += shadowHeight;
    self.highlightedEdgeInsets = insets;
    insets.top -= shadowHeight * 2.0f;
    self.normalEdgeInsets = insets;

    if (@available(iOS 15.0, *)) {
        if (self.configuration) {
            UIButtonConfiguration *config = self.configuration;
            config.contentInsets = NSDirectionalEdgeInsetsMake(insets.top,
                                                               insets.left,
                                                               insets.bottom,
                                                               insets.right);
            self.configuration = config;
        }
    }

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
    [super setTitleEdgeInsets:insets];
#pragma clang diagnostic pop

    [self configureFlatButton];
}

- (void) configureFlatButton {
    UIImage *normalBackgroundImage = [UIImage buttonImageWithColor:self.buttonColor
                                                      cornerRadius:self.cornerRadius
                                                       shadowColor:self.shadowColor
                                                      shadowInsets:UIEdgeInsetsMake(0, 0, self.shadowHeight, 0)];

    UIColor *highlightedColor = self.highlightedColor == nil ? self.buttonColor : self.highlightedColor;
    UIImage *highlightedBackgroundImage = [UIImage buttonImageWithColor:highlightedColor
                                                           cornerRadius:self.cornerRadius
                                                            shadowColor:[UIColor clearColor]
                                                           shadowInsets:UIEdgeInsetsMake(self.shadowHeight, 0, 0, 0)];

    if (self.disabledColor) {
        UIColor *disabledShadowColor = self.disabledShadowColor == nil ? self.shadowColor : self.disabledShadowColor;
        UIImage *disabledBackgroundImage = [UIImage buttonImageWithColor:self.disabledColor
                                                            cornerRadius:self.cornerRadius
                                                             shadowColor:disabledShadowColor
                                                            shadowInsets:UIEdgeInsetsMake(0, 0, self.shadowHeight, 0)];
        [self setBackgroundImage:disabledBackgroundImage forState:UIControlStateDisabled];
    }

    [self setBackgroundImage:normalBackgroundImage forState:UIControlStateNormal];
    [self setBackgroundImage:highlightedBackgroundImage forState:UIControlStateHighlighted];
}

@end
