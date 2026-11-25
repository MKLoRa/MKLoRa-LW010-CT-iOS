//
//  MKCTAlarmFunctionController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKCTAlarmFunctionController.h"

#import "MKCTAlarmFunctionModel.h"
#import "MKCTAlertAlarmSettingsController.h"
#import "MKCTSosAlarmSettingsController.h"

@implementation MKCTAlarmFunctionController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTAlarmFunctionModel alloc] init];
    }
    return self;
}

#pragma mark - sub page
- (MKLoRaAlertAlarmSettingsController *)alertAlarmSettingsController {
    return [[MKCTAlertAlarmSettingsController alloc] init];
}

- (MKLoRaSosAlarmSettingsController *)sosAlarmSettingsController {
    return [[MKCTSosAlarmSettingsController alloc] init];
}

@end
