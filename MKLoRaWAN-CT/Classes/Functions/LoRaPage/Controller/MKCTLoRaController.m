//
//  MKCTLoRaController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTLoRaController.h"

#import "MKCTLoRaPageModel.h"
#import "MKLoRaApplicationController.h"

#import "MKCTLoRaAppSettingModel.h"
#import "MKLoRaFullSettingController.h"
#import "MKCTLoRaSettingModel.h"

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
    MKLoRaFullSettingController *vc = [[MKLoRaFullSettingController alloc] initWithProtocol:[[MKCTLoRaSettingModel alloc] init]];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKLoRaApplicationController *vc = [[MKLoRaApplicationController alloc] init];
    vc.protocol = [[MKCTLoRaAppSettingModel alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
