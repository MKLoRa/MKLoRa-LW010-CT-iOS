//
//  MKCTMotionModeController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKCTMotionModeController.h"

#import "MKCTMotionModeModel.h"

@implementation MKCTMotionModeController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTMotionModeModel alloc] init];
    }
    return self;
}

@end
