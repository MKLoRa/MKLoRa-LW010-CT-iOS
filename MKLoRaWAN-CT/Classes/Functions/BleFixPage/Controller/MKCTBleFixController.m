//
//  MKCTBleFixController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTBleFixController.h"
#import "MKFilterBleFixController.h"
#import "MKCTBleFixDataModel.h"

@implementation MKCTBleFixController

- (instancetype)init {
    MKCTBleFixDataModel *model = [[MKCTBleFixDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
