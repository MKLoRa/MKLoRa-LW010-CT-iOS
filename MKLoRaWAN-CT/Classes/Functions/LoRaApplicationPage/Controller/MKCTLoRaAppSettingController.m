//
//  MKCTLoRaAppSettingController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTLoRaAppSettingController.h"

#import "MKCTLoRaAppSettingModel.h"

#import "MKCTMessageTypeController.h"

@implementation MKCTLoRaAppSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTLoRaAppSettingModel alloc] init];
    }
    return self;
}

- (void)pushToMessageTypePage {
    MKCTMessageTypeController *vc = [[MKCTMessageTypeController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-CT", @"MKCTLoRaAppSettingController", @"ct_slotSaveIcon.png") forState:UIControlStateNormal];
}

@end
