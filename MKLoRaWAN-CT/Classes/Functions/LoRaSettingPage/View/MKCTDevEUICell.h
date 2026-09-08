//
//  MKCTDevEUICell.h
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKCTDevEUICellModel : NSObject

@property (nonatomic, copy)NSString *devEUI;

@end

@interface MKCTDevEUICell : MKBaseCell

@property (nonatomic, strong)MKCTDevEUICellModel *dataModel;

+ (MKCTDevEUICell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
