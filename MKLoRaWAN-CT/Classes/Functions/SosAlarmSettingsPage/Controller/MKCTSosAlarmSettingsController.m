//
//  MKCTSosAlarmSettingsController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKCTSosAlarmSettingsController.h"

#import "MKCTSosAlarmSettingsModel.h"

@implementation MKCTSosAlarmSettingsController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTSosAlarmSettingsModel alloc] init];
    }
    return self;
}

@end
