//
//  MKCTAlarmFunctionController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKCTAlarmFunctionController.h"

#import "MKCTAlarmFunctionModel.h"
#import "MKCTAlertAlarmSettingsModel.h"
#import "MKCTSosAlarmSettingsModel.h"

@implementation MKCTAlarmFunctionController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTAlarmFunctionModel alloc] init];
    }
    return self;
}

#pragma mark - sub page
- (MKLoRaAlertAlarmSettingsController *)alertAlarmSettingsController {
    MKLoRaAlertAlarmSettingsController *vc = [[MKLoRaAlertAlarmSettingsController alloc] init];
    vc.protocol = [[MKCTAlertAlarmSettingsModel alloc] init];
    return vc;
}

- (MKLoRaSosAlarmSettingsController *)sosAlarmSettingsController {
    MKLoRaSosAlarmSettingsController *vc = [[MKLoRaSosAlarmSettingsController alloc] init];
    vc.protocol = [[MKCTSosAlarmSettingsModel alloc] init];
    return vc;
}

@end
