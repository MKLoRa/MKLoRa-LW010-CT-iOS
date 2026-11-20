//
//  MKCTOutdoorFixController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/5.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKCTOutdoorFixController.h"

#import "MKCTOutdoorFixModel.h"

@implementation MKCTOutdoorFixController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTOutdoorFixModel alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-CT", @"MKCTOutdoorFixController", @"ct_slotSaveIcon@2x.png") forState:UIControlStateNormal];
}

@end
