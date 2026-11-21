//
//  MKCTPeriodicModeModel.h
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaPeriodicModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCTPeriodicModeModel : NSObject<MKLoRaPeriodicModePageProtocol>

@property (nonatomic, copy)NSString *intervalPlaceholder;
@property (nonatomic, copy)NSString *intervalUnit;

@property (nonatomic, assign)NSInteger strategy;
@property (nonatomic, copy)NSString *interval;

@end

NS_ASSUME_NONNULL_END
