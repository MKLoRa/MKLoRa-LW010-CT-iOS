//
//  MKCTFilterByRawDataController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTFilterByRawDataController.h"
#import "MKFilterByRawDataController.h"
#import "MKCTFilterByRawDataModel.h"

@implementation MKCTFilterByRawDataController

- (instancetype)init {
    MKCTFilterByRawDataModel *model = [[MKCTFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
