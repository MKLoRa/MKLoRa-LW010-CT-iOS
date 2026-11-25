//
//  MKCTLightMonitorSettingsController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/10/14.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKCTLightMonitorSettingsController.h"

#import "MKCTLightMonitorSettingsModel.h"

@implementation MKCTLightMonitorSettingsController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTLightMonitorSettingsModel alloc] init];
    }
    return self;
}

@end
