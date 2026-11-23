//
//  MKCTAboutModel.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKCTAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW010-CT";
        self.appVersionLabel = @"APP Version:1.0.3";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-CT", @"MKCTAboutModel", @"ct_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-CT", @"MKCTAboutModel", @"ct_aboutBottomIcon.png");
}

@end
