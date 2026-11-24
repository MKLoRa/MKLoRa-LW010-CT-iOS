//
//  MKCTTimingModeModel.h
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKCTSDKNormalDefines.h"
#import "MKLoRaTimingModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCTTimingModeTimePointModel : MKLoRaTimingModeTimePointModel<mk_ct_timingModeReportingTimePointProtocol>

@end

@interface MKCTTimingModeModel : NSObject<MKLoRaTimingModePageProtocol>

/*
 0:BLE
 1:GPS
 2:BLE+GPS
 3:BLE*GPS
 */
@property (nonatomic, assign)NSInteger strategy;

@property (nonatomic, strong)NSArray <MKLoRaTimingModeTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKLoRaTimingModeTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;



@property (nonatomic, assign)NSInteger maxPointList;

@end

NS_ASSUME_NONNULL_END
