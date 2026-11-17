//
//  MKCTStandbyModeModelController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKCTStandbyModeModelController.h"

#import "MKCTStandbyModeModel.h"

@implementation MKCTStandbyModeModelController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTStandbyModeModel alloc] init];
    }
    return self;
}

@end
