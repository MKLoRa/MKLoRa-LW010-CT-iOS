//
//  MKCTBleSettingsController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTBleSettingsController.h"

#import "MKCTBleSettingsModel.h"

@implementation MKCTBleSettingsController

- (instancetype)init {
    if (self = [super init]) {
        MKCTBleSettingsModel *model = [[MKCTBleSettingsModel alloc] init];
        model.settingsController = self;
        self.protocol = model;
    }
    return self;
}

@end
