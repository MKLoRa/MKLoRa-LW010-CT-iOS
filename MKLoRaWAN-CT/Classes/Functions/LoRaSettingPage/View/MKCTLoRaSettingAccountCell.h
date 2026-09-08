//
//  MKCTLoRaSettingAccountCell.h
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKCTLoRaSettingAccountCellModel : NSObject

@property (nonatomic, copy)NSString *account;

@end

@protocol MKCTLoRaSettingAccountCellDelegate <NSObject>

- (void)ct_loRaSettingAccountCell_logoutBtnPressed;

@end

@interface MKCTLoRaSettingAccountCell : MKBaseCell

@property (nonatomic, strong)MKCTLoRaSettingAccountCellModel *dataModel;

@property (nonatomic, weak)id <MKCTLoRaSettingAccountCellDelegate>delegate;

+ (MKCTLoRaSettingAccountCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
