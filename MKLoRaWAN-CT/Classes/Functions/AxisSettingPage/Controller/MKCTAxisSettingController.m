//
//  MKCTAxisSettingController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKCTAxisSettingController.h"

#import "MKCTAxisSettingDataModel.h"

@implementation MKCTAxisSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTAxisSettingDataModel alloc] init];
    }
    return self;
}

@end
