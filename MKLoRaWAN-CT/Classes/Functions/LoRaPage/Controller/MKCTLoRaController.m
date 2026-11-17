//
//  MKCTLoRaController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTLoRaController.h"

#import "MKCTLoRaPageModel.h"
#import "MKCTLoRaAppSettingController.h"
#import "MKCTLoRaSettingController.h"

@implementation MKCTLoRaController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTLoRaPageModel alloc] init];
    }
    return self;
}

#pragma mark - super method

- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ct_popToRootViewControllerNotification" object:nil];
}

#pragma mark - Subclass Override

- (void)pushToLoRaSettingPage {
    MKCTLoRaSettingController *vc = [[MKCTLoRaSettingController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKCTLoRaAppSettingController *vc = [[MKCTLoRaAppSettingController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
