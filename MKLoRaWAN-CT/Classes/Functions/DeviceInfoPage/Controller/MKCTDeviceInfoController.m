//
//  MKCTDeviceInfoController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKCTDeviceInfoController.h"

#import "MKCTDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKCTUpdateModel.h"
#import "MKCTSelftestController.h"
#import "MKLoRaDebuggerController.h"
#import "MKCTDebuggerModel.h"

@interface MKCTDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKCTDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKCTDeviceInfoModel alloc] init];
        self.hideBatteryConsumption = YES;
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKCTUpdateModel *updateModel = [[MKCTUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKCTDebuggerModel *debuggerModel = [[MKCTDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    MKCTSelftestController *vc = [[MKCTSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
