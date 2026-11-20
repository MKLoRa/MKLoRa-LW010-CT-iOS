//
//  MKCTStandbyModeModel.h
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaStandbyModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCTStandbyModeModel : NSObject<MKLoRaStandbyModePageProtocol>

@property (nonatomic, assign)NSInteger strategy;

@end

NS_ASSUME_NONNULL_END
