//
//  MKCTAlertAlarmSettingsController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKCTAlertAlarmSettingsController.h"

#import "MKCTAlertAlarmSettingsModel.h"

@implementation MKCTAlertAlarmSettingsController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTAlertAlarmSettingsModel alloc] init];
    }
    return self;
}

@end
