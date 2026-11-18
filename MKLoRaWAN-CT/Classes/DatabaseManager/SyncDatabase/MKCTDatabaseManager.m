//
//  MKCTDatabaseManager.m
//

#import "MKCTDatabaseManager.h"

@implementation MKCTDatabaseManager

+ (NSString *)databaseName {
    return @"LoRaWANMTDB";
}

+ (NSString *)tableName {
    return @"LoRaWANMTTable";
}

@end
