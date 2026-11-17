//
//  MKCTAboutController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTAboutController.h"

#import "MKMacroDefines.h"

#import "MKCTAboutModel.h"

@implementation MKCTAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKLoRaWAN-CT", @"MKCTAboutController", @"ct_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKLoRaWAN-CT", @"MKCTAboutController", @"ct_aboutBottomIcon.png");
}

@end
