//
//  MKCTGeneralController.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKCTGeneralController.h"

#import "Masonry.h"

#import "MLInputDodger.h"

#import "MKMacroDefines.h"
#import "MKBaseTableView.h"
#import "UIView+MKAdd.h"
#import "UITableView+MKAdd.h"

#import "MKHudManager.h"
#import "MKTextFieldCell.h"
#import "MKNormalTextCell.h"
#import "MKTableSectionLineHeader.h"

#import "MKCTGeneralPageModel.h"

#import "MKCTDeviceModeController.h"
#import "MKLoRaAuxiliaryController.h"
#import "MKLoRaAxisSettingController.h"
#import "MKLoRaBleSettingsController.h"

#import "MKCTAxisSettingDataModel.h"
#import "MKCTBleSettingsModel.h"

#import "MKLoRaDownlinkController.h"
#import "MKCTDownlinkModel.h"
#import "MKLoRaVibrationController.h"
#import "MKCTVibrationDataModel.h"
#import "MKCTManDownController.h"
#import "MKCTAlarmFunctionController.h"
#import "MKCTTempMonitorSettingsController.h"
#import "MKLoRaLightMonitorSettingsController.h"

#pragma mark - MKCTLightMonitorSettingsModel

//
//  MKCTLightMonitorSettingsModel.h
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/10/14.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaLightMonitorSettingsPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKCTLightMonitorSettingsModel : NSObject<MKLoRaLightMonitorSettingsPageProtocol>


@property (nonatomic, assign)BOOL isOn;

@property (nonatomic, copy)NSString *sampleRate;

@property (nonatomic, copy)NSString *intensity;

@property (nonatomic, assign)BOOL alarmSwitch;

@property (nonatomic, copy)NSString *lightThreshold;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;


@end

NS_ASSUME_NONNULL_END

//
//  MKCTLightMonitorSettingsModel.m
//  MKLoRaWAN-CT_Example
//
//  Created by aa on 2024/10/14.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKMacroDefines.h"

#import "MKCTInterface.h"
#import "MKCTInterface+MKCTConfig.h"

@interface MKCTLightMonitorSettingsModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKCTLightMonitorSettingsModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readMonitorStatus]) {
            [self operationFailedBlockWithMsg:@"Read Lighting Monitor Status Error" block:failedBlock];
            return;
        }
        if (![self readSampleRate]) {
            [self operationFailedBlockWithMsg:@"Read Sample Rate Error" block:failedBlock];
            return;
        }
        if (![self readLightThreshold]) {
            [self operationFailedBlockWithMsg:@"Read Light Threshold Error" block:failedBlock];
            return;
        }
        if (![self readLightIntensity]) {
            [self operationFailedBlockWithMsg:@"Read illumination intensity Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        
        if (![self configMonitorStatus]) {
            [self operationFailedBlockWithMsg:@"Config Lighting Monitor Status Error" block:failedBlock];
            return;
        }
        if (![self configSampleRate]) {
            [self operationFailedBlockWithMsg:@"Config Sample Rate Error" block:failedBlock];
            return;
        }
        if (![self configLightThreshold]) {
            [self operationFailedBlockWithMsg:@"Config Light Threshold Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface

- (BOOL)readMonitorStatus {
    __block BOOL success = NO;
    [MKCTInterface ct_readLightMonitorNotifyStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.isOn = [returnData[@"result"][@"isOn"] boolValue];
        self.alarmSwitch = [returnData[@"result"][@"alarmSwicth"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configMonitorStatus {
    __block BOOL success = NO;
    [MKCTInterface ct_configLightMonitorNotifyStatus:self.isOn alarmSwicth:self.alarmSwitch sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readSampleRate {
    __block BOOL success = NO;
    [MKCTInterface ct_readLightDataSampleRateIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.sampleRate = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configSampleRate {
    __block BOOL success = NO;
    [MKCTInterface ct_configLightDataSampleRateInterval:[self.sampleRate integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLightThreshold {
    __block BOOL success = NO;
    [MKCTInterface ct_readLightThresholdWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.lightThreshold = returnData[@"result"][@"threshold"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configLightThreshold {
    __block BOOL success = NO;
    [MKCTInterface ct_configLightThreshold:[self.lightThreshold integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readLightIntensity {
    __block BOOL success = NO;
    [MKCTInterface ct_readLightIlluminationIntensityWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.intensity = returnData[@"result"][@"intensity"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"LightMonitorSettingsParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.sampleRate) || [self.sampleRate integerValue] < 1 || [self.sampleRate integerValue] > 3600) {
        return NO;
    }
    if (!ValidStr(self.lightThreshold) || [self.lightThreshold integerValue] < 10 || [self.lightThreshold integerValue] > 300) {
        return NO;
    }
    
    return YES;
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("LightMonitorSettingsQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end

@interface MKCTGeneralController ()<UITableViewDelegate,
UITableViewDataSource,
MKTextFieldCellDelegate>

@property (nonatomic, strong)MKBaseTableView *tableView;

@property (nonatomic, strong)NSMutableArray *section0List;

@property (nonatomic, strong)NSMutableArray *section1List;

@property (nonatomic, strong)NSMutableArray *section2List;

@property (nonatomic, strong)NSMutableArray *section3List;

@property (nonatomic, strong)NSMutableArray *section4List;

@property (nonatomic, strong)NSMutableArray *headerList;

@property (nonatomic, strong)MKCTGeneralPageModel *dataModel;

@end

@implementation MKCTGeneralController

- (void)dealloc {
    NSLog(@"MKCTGeneralController销毁");
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    self.view.shiftHeightAsDodgeViewForMLInputDodger = 50.0f;
    [self.view registerAsDodgeViewForMLInputDodgerWithOriginalY:self.view.frame.origin.y];
    [self readDatasFromDevice];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    [self loadSectionDatas];
}

#pragma mark - super method
- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ct_popToRootViewControllerNotification" object:nil];
}

#pragma mark - super method
- (void)rightButtonMethod {
    [self saveDataToDevice];
}

#pragma mark - UITableViewDelegate
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 44.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 10.f;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    MKTableSectionLineHeader *headerView = [MKTableSectionLineHeader initHeaderViewWithTableView:tableView];
    headerView.headerModel = self.headerList[section];
    return headerView;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0 && indexPath.row == 0) {
        //Device Mode
        MKCTDeviceModeController *vc = [[MKCTDeviceModeController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 1 && indexPath.row == 0) {
        //Auxiliary Operation
        NSArray *rows = @[
            [MKLoRaAuxiliaryRowModel rowWithTitle:@"Downlink For Position" tapHandler:^(UIViewController *fromViewController) {
                MKLoRaDownlinkController *vc = [[MKLoRaDownlinkController alloc] init];
                vc.protocol = [[MKCTDownlinkModel alloc] init];
                [fromViewController.navigationController pushViewController:vc animated:YES];
            }],
            [MKLoRaAuxiliaryRowModel rowWithTitle:@"Shock Detection" tapHandler:^(UIViewController *fromViewController) {
                MKLoRaVibrationController *vc = [[MKLoRaVibrationController alloc] init];
                vc.protocol = [[MKCTVibrationDataModel alloc] init];
                [fromViewController.navigationController pushViewController:vc animated:YES];
            }],
            [MKLoRaAuxiliaryRowModel rowWithTitle:@"ManDown Detection" tapHandler:^(UIViewController *fromViewController) {
                MKCTManDownController *vc = [[MKCTManDownController alloc] init];
                [fromViewController.navigationController pushViewController:vc animated:YES];
            }],
            [MKLoRaAuxiliaryRowModel rowWithTitle:@"Alarm Function" tapHandler:^(UIViewController *fromViewController) {
                MKCTAlarmFunctionController *vc = [[MKCTAlarmFunctionController alloc] init];
                [fromViewController.navigationController pushViewController:vc animated:YES];
            }],
            [MKLoRaAuxiliaryRowModel rowWithTitle:@"Temperature Monitor Settings" tapHandler:^(UIViewController *fromViewController) {
                MKCTTempMonitorSettingsController *vc = [[MKCTTempMonitorSettingsController alloc] init];
                [fromViewController.navigationController pushViewController:vc animated:YES];
            }],
            [MKLoRaAuxiliaryRowModel rowWithTitle:@"Lighting Monitor Settings" tapHandler:^(UIViewController *fromViewController) {
                MKLoRaLightMonitorSettingsController *vc = [[MKLoRaLightMonitorSettingsController alloc] init];
                vc.protocol = [[MKCTLightMonitorSettingsModel alloc] init];
                [fromViewController.navigationController pushViewController:vc animated:YES];
            }],
        ];
        MKLoRaAuxiliaryController *vc = [[MKLoRaAuxiliaryController alloc] initWithRows:rows];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 2 && indexPath.row == 0) {
        //Bluetooth Settings
        MKLoRaBleSettingsController *vc = [[MKLoRaBleSettingsController alloc] init];
        MKCTBleSettingsModel *model = [[MKCTBleSettingsModel alloc] init];
        model.settingsController = vc;
        vc.protocol = model;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 3 && indexPath.row == 0) {
        //3-Axis Settings
        MKLoRaAxisSettingController *vc = [[MKLoRaAxisSettingController alloc] init];
        vc.protocol = [[MKCTAxisSettingDataModel alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
}

#pragma mark - UITableViewDataSource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.headerList.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return self.section0List.count;
    }
    if (section == 1) {
        return self.section1List.count;
    }
    if (section == 2) {
        return self.section2List.count;
    }
    if (section == 3) {
        return self.section3List.count;
    }
    if (section == 4) {
        return self.section4List.count;
    }
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section0List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 1) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section1List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 2) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section2List[indexPath.row];
        return cell;
    }
    if (indexPath.section == 3) {
        MKNormalTextCell *cell = [MKNormalTextCell initCellWithTableView:tableView];
        cell.dataModel = self.section3List[indexPath.row];
        return cell;
    }
    MKTextFieldCell *cell = [MKTextFieldCell initCellWithTableView:tableView];
    cell.dataModel = self.section4List[indexPath.row];
    cell.delegate = self;
    return cell;
}

#pragma mark - MKTextFieldCellDelegate
/// textField内容发送改变时的回调事件
/// @param index 当前cell所在的index
/// @param value 当前textField的值
- (void)mk_deviceTextCellValueChanged:(NSInteger)index textValue:(NSString *)value {
    if (index == 0) {
        //Heartbeat Interval
        self.dataModel.interval = value;
        MKTextFieldCellModel *cellModel = self.section4List[0];
        cellModel.textFieldValue = value;
        return;
    }
}

#pragma mark - interface
- (void)readDatasFromDevice {
    [[MKHudManager share] showHUDWithTitle:@"Reading..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel readDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self updateCellValues];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)saveDataToDevice {
    [[MKHudManager share] showHUDWithTitle:@"Config..." inView:self.view isPenetration:NO];
    @weakify(self);
    [self.dataModel configDataWithSucBlock:^{
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:@"Success"];
    } failedBlock:^(NSError * _Nonnull error) {
        @strongify(self);
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

- (void)updateCellValues {
    MKTextFieldCellModel *cellModel = self.section4List[0];
    cellModel.textFieldValue = self.dataModel.interval;
    [self.tableView mk_reloadSection:4 withRowAnimation:UITableViewRowAnimationNone];
}

#pragma mark - loadSectionDatas
- (void)loadSectionDatas {
    [self loadSection0Datas];
    [self loadSection1Datas];
    [self loadSection2Datas];
    [self loadSection3Datas];
    [self loadSection4Datas];
    
    for (NSInteger i = 0; i < 5; i ++) {
        MKTableSectionLineHeaderModel *headerModel = [[MKTableSectionLineHeaderModel alloc] init];
        [self.headerList addObject:headerModel];
    }
    
    [self.tableView reloadData];
}

- (void)loadSection0Datas {
    MKNormalTextCellModel *cellModel = [[MKNormalTextCellModel alloc] init];
    cellModel.showRightIcon = YES;
    cellModel.leftMsg = @"Device Mode";
    [self.section0List addObject:cellModel];
}

- (void)loadSection1Datas {
    MKNormalTextCellModel *cellModel = [[MKNormalTextCellModel alloc] init];
    cellModel.showRightIcon = YES;
    cellModel.leftMsg = @"Auxiliary Operation";
    [self.section1List addObject:cellModel];
}

- (void)loadSection2Datas {
    MKNormalTextCellModel *cellModel = [[MKNormalTextCellModel alloc] init];
    cellModel.showRightIcon = YES;
    cellModel.leftMsg = @"Bluetooth Settings";
    [self.section2List addObject:cellModel];
}

- (void)loadSection3Datas {
    MKNormalTextCellModel *cellModel = [[MKNormalTextCellModel alloc] init];
    cellModel.showRightIcon = YES;
    cellModel.leftMsg = @"3-Axis Settings";
    [self.section3List addObject:cellModel];
}

- (void)loadSection4Datas {
    MKTextFieldCellModel *cellModel = [[MKTextFieldCellModel alloc] init];
    cellModel.index = 0;
    cellModel.msg = @"Heartbeat Interval";
    cellModel.textPlaceholder = @"1~14400";
    cellModel.textFieldType = mk_realNumberOnly;
    cellModel.maxLength = 5;
    cellModel.unit = @"Mins";
    [self.section4List addObject:cellModel];
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"General Settings";
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-CT", @"MKCTGeneralController", @"ct_slotSaveIcon@2x.png") forState:UIControlStateNormal];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.top.equalTo(self.view).offset(kTopBarHeight);
        make.bottom.equalTo(self.view).offset(-(kSafeAreaHeight + 49));
    }];
}

#pragma mark - getter
- (MKBaseTableView *)tableView {
    if (!_tableView) {
        _tableView = [[MKBaseTableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
    }
    return _tableView;
}

- (NSMutableArray *)section0List {
    if (!_section0List) {
        _section0List = [NSMutableArray array];
    }
    return _section0List;
}

- (NSMutableArray *)section1List {
    if (!_section1List) {
        _section1List = [NSMutableArray array];
    }
    return _section1List;
}

- (NSMutableArray *)section2List {
    if (!_section2List) {
        _section2List = [NSMutableArray array];
    }
    return _section2List;
}

- (NSMutableArray *)section3List {
    if (!_section3List) {
        _section3List = [NSMutableArray array];
    }
    return _section3List;
}

- (NSMutableArray *)section4List {
    if (!_section4List) {
        _section4List = [NSMutableArray array];
    }
    return _section4List;
}

- (NSMutableArray *)headerList {
    if (!_headerList) {
        _headerList = [NSMutableArray array];
    }
    return _headerList;
}

- (MKCTGeneralPageModel *)dataModel {
    if (!_dataModel) {
        _dataModel = [[MKCTGeneralPageModel alloc] init];
    }
    return _dataModel;
}

@end
