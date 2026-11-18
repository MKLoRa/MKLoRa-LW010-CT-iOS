#import "MKCTUpdateModel.h"

#import "MKCTCentralManager.h"

@implementation MKCTUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKCTCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_ct_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKCTCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKCTCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ct_centralDeallocNotification" object:nil];
}

@end
