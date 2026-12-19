unit udmTrainingMain;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmTrainingMain = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsTraining: TDataSource;
    qryTraining: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    dsTrainingDEF: TDataSource;
    qryTrainingDEF: TADOQuery;
    qryFollowup: TADOQuery;
    dsFollowup: TDataSource;
    qrySearchGB: TADOQuery;
    dbGasBinder: TADOConnection;
    dsMilling: TDataSource;
    qryMilling: TADOQuery;
    qrySearch: TADOQuery;
    ADOCommand1: TADOCommand;
    dsEmployees: TDataSource;
    qryEmployees: TADOQuery;
    dsEng: TDataSource;
    qryEng: TADOQuery;
    qryEvals: TADOQuery;
    dsEvals: TDataSource;
    cxStyle1: TcxStyle;
    qryTransfers: TADOQuery;
    dsTransfers: TDataSource;
    qryTransferList: TADOQuery;
    dsTransferList: TDataSource;
    dsTrainingHours: TDataSource;
    qryTrainingHours: TADOQuery;
    dsTraining2: TDataSource;
    qryTraining2: TADOQuery;
    dsTrainingTaskSearch: TDataSource;
    qryTrainingTaskSearch: TADOQuery;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    dsFaceFrame: TDataSource;
    qryFaceFrame: TADOQuery;
    dsNailing: TDataSource;
    qryNailing: TADOQuery;
    dsLineSanding: TDataSource;
    qryLineSanding: TADOQuery;
    dsCDR: TDataSource;
    qryCDR: TADOQuery;
    dsFinalAssembly: TDataSource;
    qryFinalAssembly: TADOQuery;
    dsMolding: TDataSource;
    qryMolding: TADOQuery;
    dsFinishing: TDataSource;
    qryFinishing: TADOQuery;
    dsDoor: TDataSource;
    qryDoor: TADOQuery;
    qrySearch2: TADOQuery;
    cxStyle4: TcxStyle;
    dsStorage: TDataSource;
    qryStorage: TADOQuery;
    dsPerformance: TDataSource;
    qryPerformance: TADOQuery;
    dsMainCat: TDataSource;
    qryMainCat: TADOQuery;
    dsSubCat: TDataSource;
    qrySubCat: TADOQuery;
    dsReference: TDataSource;
    qryReference: TADOQuery;
    qryPerfReport: TADOQuery;
    dsPerfReport: TDataSource;
    dsRefForm: TDataSource;
    qryRefForm: TADOQuery;
    dsEmpTraining: TDataSource;
    qryEmpTraining: TADOQuery;
    dsTrainingOT: TDataSource;
    qryTrainingOT: TADOQuery;
    dsSugReport: TDataSource;
    qrySugReport: TADOQuery;
    dsWorkOrder: TDataSource;
    qryWorkOrder: TADOQuery;
    qryFinalAssemblyID: TBCDField;
    qryFinalAssemblyDrawerBox: TFloatField;
    qryFinalAssemblyDrawerFaceSlide: TFloatField;
    qryFinalAssemblyDrawerInstall: TFloatField;
    qryFinalAssemblyShelfDoorInstall: TFloatField;
    qryFinalAssemblySpecialHardware: TFloatField;
    qryFinalAssemblyFinalInspection: TFloatField;
    qryFinalAssemblyEuroBox: TFloatField;
    qryFinalAssemblyOther: TFloatField;
    qryFinalAssemblyTrainee: TWideStringField;
    qryFinalAssemblyTrainingDate: TDateTimeField;
    qryFinalAssemblyTotalHours: TFloatField;
    qryFinalAssemblyTermDate: TDateTimeField;
    qryFinalAssemblyEmpID: TBCDField;
    qryFinalAssemblyTaskDepartment: TWideStringField;
    qryFinalAssemblyEmpDepartment: TWideStringField;
    qryFinalAssemblySubDept: TWideStringField;
    qryFinalAssemblyAbsent: TFloatField;
    qryFinalAssemblyTardy: TFloatField;
    qryFinalAssemblyPosition: TWideStringField;
    qryFinalAssemblyNonWorked: TFloatField;
    qryFinalAssemblyLoadingTrucks: TFloatField;
    qryFinalAssemblySafety: TFloatField;
    qryFinalAssemblyDovetailDrawer: TFloatField;
    qryFinalAssemblyComments: TWideStringField;
    qryFinalAssemblyOvertime: TFloatField;
    qryFinalAssemblycTotalHours: TFloatField;
    qryFinalAssemblyClosetTask: TFloatField;
    qryFinalAssemblyDrillDrawersHinge: TFloatField;
    qryCalendar: TADODataSet;
    cxHoursOver: TcxStyle;
    cxHoursGood: TcxStyle;
    cxHoursUnder: TcxStyle;
    qryCDRID: TBCDField;
    qryCDRCustomItems: TFloatField;
    qryCDRSandingCustomItems: TFloatField;
    qryCDRTrainee: TWideStringField;
    qryCDRTrainingDate: TDateTimeField;
    qryCDRTotalHours: TFloatField;
    qryCDRTermDate: TDateTimeField;
    qryCDREmpID: TBCDField;
    qryCDRTaskDepartment: TWideStringField;
    qryCDREmpDepartment: TWideStringField;
    qryCDROther: TFloatField;
    qryCDRSubDept: TWideStringField;
    qryCDRAbsent: TFloatField;
    qryCDRTardy: TFloatField;
    qryCDRPosition: TWideStringField;
    qryCDRNonWorked: TFloatField;
    qryCDRSafety: TFloatField;
    qryCDRComments: TWideStringField;
    qryCDROvertime: TFloatField;
    qryCDRcTotalHours: TFloatField;
    qryMillingID: TBCDField;
    qryMillingBeamSaw: TFloatField;
    qryMillingBeamSaw_380: TFloatField;
    qryMillingGreenBrown_BookCutting: TFloatField;
    qryMillingEdgeBanding: TFloatField;
    qryMillingPointToPoint: TFloatField;
    qryMillingDoweling: TFloatField;
    qryMillingOther: TFloatField;
    qryMillingTrainee: TWideStringField;
    qryMillingTrainingDate: TDateTimeField;
    qryMillingTaskDepartment: TWideStringField;
    qryMillingEmpDepartment: TWideStringField;
    qryMillingAbsent: TFloatField;
    qryMillingTardy: TFloatField;
    qryMillingNonWorked: TFloatField;
    qryMillingSafety: TFloatField;
    qryMillingOvertime: TFloatField;
    qryMillingExceptionExempt: TBooleanField;
    qryMillingComments: TWideStringField;
    qryMillingDrawerDowelDado: TFloatField;
    qryMillingStacking: TFloatField;
    qryMillingTotalHours: TFloatField;
    qryMillingcTotalHours: TFloatField;
    qryDoorID: TBCDField;
    qryDoorDoorReceiving: TFloatField;
    qryDoorDoorBoring: TFloatField;
    qryDoorDoorSanding: TFloatField;
    qryDoorOther: TFloatField;
    qryDoorTrainee: TWideStringField;
    qryDoorTrainingDate: TDateTimeField;
    qryDoorTotalHours: TFloatField;
    qryDoorTermDate: TDateTimeField;
    qryDoorTaskDepartment: TWideStringField;
    qryDoorEmpDepartment: TWideStringField;
    qryDoorSubDept: TWideStringField;
    qryDoorAbsent: TFloatField;
    qryDoorTardy: TFloatField;
    qryDoorPosition: TWideStringField;
    qryDoorNonWorked: TFloatField;
    qryDoorSafety: TFloatField;
    qryDoorComments: TWideStringField;
    qryDoorOvertime: TFloatField;
    qryDoorcTotalHours: TFloatField;
    qryEngID: TBCDField;
    qryEngDoorOrders: TFloatField;
    qryEngJobPrep: TFloatField;
    qryEngJobEng: TFloatField;
    qryEngProdJobEng: TFloatField;
    qryEngCustomJobEng: TFloatField;
    qryEngFramelessJobEng: TFloatField;
    qryEngJobCheck: TFloatField;
    qryEngJobReview: TFloatField;
    qryEngOther: TFloatField;
    qryEngTrainee: TWideStringField;
    qryEngTrainingDate: TDateTimeField;
    qryEngTotalHours: TFloatField;
    qryEngTermDate: TDateTimeField;
    qryEngEmpID: TBCDField;
    qryEngTaskDepartment: TWideStringField;
    qryEngEmpDepartment: TWideStringField;
    qryEngSubDept: TWideStringField;
    qryEngAbsent: TFloatField;
    qryEngTardy: TFloatField;
    qryEngPosition: TWideStringField;
    qryEngTotalHours_Test: TFloatField;
    qryEngNonWorked: TFloatField;
    qryEngSafety: TFloatField;
    qryEngComments: TWideStringField;
    qryEngOvertime: TFloatField;
    qryEngcTotalHours: TFloatField;
    qryFaceFrameID: TBCDField;
    qryFaceFrameCutting: TFloatField;
    qryFaceFrameKitting: TFloatField;
    qryFaceFrameFFAssembly: TFloatField;
    qryFaceFrameShakerPanels: TFloatField;
    qryFaceFrameBeadedOpenings: TFloatField;
    qryFaceFrameRaisedPanels: TFloatField;
    qryFaceFramePanelFrames: TFloatField;
    qryFaceFrameFlutesCorbels: TFloatField;
    qryFaceFrameOther: TFloatField;
    qryFaceFrameTrainee: TWideStringField;
    qryFaceFrameTrainingDate: TDateTimeField;
    qryFaceFrameTotalHours: TFloatField;
    qryFaceFrameEmpID: TBCDField;
    qryFaceFrameTermDate: TDateTimeField;
    qryFaceFrameTaskDepartment: TWideStringField;
    qryFaceFrameEmpDepartment: TWideStringField;
    qryFaceFrameSubDept: TWideStringField;
    qryFaceFrameAbsent: TFloatField;
    qryFaceFrameTardy: TFloatField;
    qryFaceFramePosition: TWideStringField;
    qryFaceFrameNonWorked: TFloatField;
    qryFaceFrameSafety: TFloatField;
    qryFaceFrameOvertime: TFloatField;
    qryFaceFramecTotalHours: TFloatField;
    qryMillingTermDate: TDateTimeField;
    qryMillingEmpID: TBCDField;
    qryMillingSubDept: TWideStringField;
    qryMillingPosition: TWideStringField;
    qryLineSandingID: TBCDField;
    qryLineSandingSanding: TFloatField;
    qryLineSandingPanelInstall: TFloatField;
    qryLineSandingSandingQA: TFloatField;
    qryLineSandingOther: TFloatField;
    qryLineSandingTrainee: TWideStringField;
    qryLineSandingTrainingDate: TDateTimeField;
    qryLineSandingTotalHours: TFloatField;
    qryLineSandingEmpID: TBCDField;
    qryLineSandingTaskDepartment: TWideStringField;
    qryLineSandingEmpDepartment: TWideStringField;
    qryLineSandingSubDept: TWideStringField;
    qryLineSandingAbsent: TFloatField;
    qryLineSandingTardy: TFloatField;
    qryLineSandingPosition: TWideStringField;
    qryLineSandingNonWorked: TFloatField;
    qryLineSandingSafety: TFloatField;
    qryLineSandingComments: TWideStringField;
    qryLineSandingOvertime: TFloatField;
    qryLineSandingcTotalHours: TFloatField;
    qryFaceFrameCutandKit: TFloatField;
    qryCDRLevel2: TFloatField;
    qryCDRLevel3: TFloatField;
    qryNailingID: TBCDField;
    qryNailingStacking: TFloatField;
    qryNailingNailingCabinet: TFloatField;
    qryNailingNailingIsland: TFloatField;
    qryNailingNailingFrameless: TFloatField;
    qryNailingOther: TFloatField;
    qryNailingTrainee: TWideStringField;
    qryNailingTrainingDate: TDateTimeField;
    qryNailingTotalHours: TFloatField;
    qryNailingEmpID: TBCDField;
    qryNailingTaskDepartment: TWideStringField;
    qryNailingEmpDepartment: TWideStringField;
    qryNailingSubDept: TWideStringField;
    qryNailingAbsent: TFloatField;
    qryNailingTardy: TFloatField;
    qryNailingPosition: TWideStringField;
    qryNailingNonWorked: TFloatField;
    qryNailingSafety: TFloatField;
    qryNailingComments: TWideStringField;
    qryNailingOvertime: TFloatField;
    qryNailingCustomItemsNailing: TFloatField;
    qryNailingcTotalHours: TFloatField;
    qryMoldingID: TBCDField;
    qryMoldingFeedGangRip: TFloatField;
    qryMoldingTailingGangRip: TFloatField;
    qryMoldingFeedMolding: TFloatField;
    qryMoldingPullMolding: TFloatField;
    qryMoldingTooling: TFloatField;
    qryMoldingSetupMolder: TFloatField;
    qryMoldingOther: TFloatField;
    qryMoldingTrainee: TWideStringField;
    qryMoldingTrainingDate: TDateTimeField;
    qryMoldingTotalHours: TFloatField;
    qryMoldingTermDate: TDateTimeField;
    qryMoldingEmpID: TBCDField;
    qryMoldingTaskDepartment: TWideStringField;
    qryMoldingEmpDepartment: TWideStringField;
    qryMoldingSubDept: TWideStringField;
    qryMoldingAbsent: TFloatField;
    qryMoldingTardy: TFloatField;
    qryMoldingPosition: TWideStringField;
    qryMoldingNonWorked: TFloatField;
    qryMoldingSafety: TFloatField;
    qryMoldingComments: TWideStringField;
    qryMoldingOvertime: TFloatField;
    qryMoldingcTotalHours: TFloatField;
    qryStoragecTotalHours: TFloatField;
    qryWorkOrderID: TBCDField;
    qryWorkOrderTrainee: TWideStringField;
    qryWorkOrderTrainingDate: TDateTimeField;
    qryWorkOrderTotalHours: TFloatField;
    qryWorkOrderTermDate: TDateTimeField;
    qryWorkOrderEmpID: TBCDField;
    qryWorkOrderTaskDepartment: TWideStringField;
    qryWorkOrderEmpDepartment: TWideStringField;
    qryWorkOrderOther: TFloatField;
    qryWorkOrderSubDept: TWideStringField;
    qryWorkOrderAbsent: TFloatField;
    qryWorkOrderTardy: TFloatField;
    qryWorkOrderPosition: TWideStringField;
    qryWorkOrderNonWorked: TFloatField;
    qryWorkOrderSafety: TFloatField;
    qryWorkOrderComments: TWideStringField;
    qryWorkOrderOvertime: TFloatField;
    qryWorkOrdercTotalHours: TFloatField;
    qryFinishingID: TBCDField;
    qryFinishingCabinetMasking: TFloatField;
    qryFinishingLoadingTowline: TFloatField;
    qryFinishingSandingStainWiping: TFloatField;
    qryFinishingUnloadingTowline: TFloatField;
    qryFinishingCabinetCleaning: TFloatField;
    qryFinishingDoorQA: TFloatField;
    qryFinishingMoldingQA: TFloatField;
    qryFinishingCabinetQA: TFloatField;
    qryFinishingStainSpray: TFloatField;
    qryFinishingSealerPrimerSpray: TFloatField;
    qryFinishingClearTonerSpray: TFloatField;
    qryFinishingPaintSpray: TFloatField;
    qryFinishingGlazing: TFloatField;
    qryFinishingFinishTouchup: TFloatField;
    qryFinishingOther: TFloatField;
    qryFinishingTrainee: TWideStringField;
    qryFinishingTrainingDate: TDateTimeField;
    qryFinishingTotalHours: TFloatField;
    qryFinishingTermDate: TDateTimeField;
    qryFinishingEmpID: TBCDField;
    qryFinishingGroup: TWideStringField;
    qryFinishingSort: TIntegerField;
    qryFinishingTaskDepartment: TWideStringField;
    qryFinishingEmpDepartment: TWideStringField;
    qryFinishingSubDept: TWideStringField;
    qryFinishingAbsent: TFloatField;
    qryFinishingTardy: TFloatField;
    qryFinishingPosition: TWideStringField;
    qryFinishingNonWorked: TFloatField;
    qryFinishingSafety: TFloatField;
    qryFinishingComments: TWideStringField;
    qryFinishingOvertime: TFloatField;
    qryFinishingcTotalHours: TFloatField;
    cxBold: TcxStyle;
    qryCDREmployeeID: TBCDField;
    qryCDRUserID: TStringField;
    qryCDRExceptionExempt: TBooleanField;
    qryEngEmployeeID: TBCDField;
    qryEngUserID: TStringField;
    qryEngExceptionExempt: TBooleanField;
    qryFaceFrameComments: TWideStringField;
    qryFaceFrameEmployeeID: TBCDField;
    qryFaceFrameExceptionExempt: TBooleanField;
    qryLineSandingEmployeeID: TBCDField;
    qryLineSandingExceptionExempt: TBooleanField;
    qryNailingExceptionExempt: TBooleanField;
    qryNailingEmployeeID: TBCDField;
    qryDoorEmpID: TBCDField;
    qryDoorEmployeeID: TBCDField;
    qryDoorUserID: TStringField;
    qryDoorExceptionExempt: TBooleanField;
    qryFinalAssemblyEmployeeID: TBCDField;
    qryFinalAssemblyExceptionExempt: TBooleanField;
    qryMoldingEmployeeID: TBCDField;
    qryMoldingExceptionExempt: TBooleanField;
    qryFinishingEmployeeID: TBCDField;
    qryFinishingExceptionExempt: TBooleanField;
    qryWorkOrderEmployeeID: TBCDField;
    qryWorkOrderExceptionExempt: TBooleanField;
    qryStorageID: TBCDField;
    qryStorageLoadingTrucks: TFloatField;
    qryStorageReceivingSupplies: TFloatField;
    qryStorageStoringCabinets: TFloatField;
    qryStorageOther: TFloatField;
    qryStorageTrainee: TWideStringField;
    qryStorageTrainingDate: TDateTimeField;
    qryStorageTotalHours: TFloatField;
    qryStorageTaskDepartment: TWideStringField;
    qryStorageEmpDepartment: TWideStringField;
    qryStorageNonWorked: TFloatField;
    qryStorageSafety: TFloatField;
    qryStorageOvertime: TFloatField;
    qryStorageAbsent: TFloatField;
    qryStorageExceptionExempt: TBooleanField;
    qryStorageComments: TWideStringField;
    qryStorageEmployeeID: TBCDField;
    qryStorageSubDept: TWideStringField;
    qryStoragePosition: TWideStringField;
    qryStorageTermDate: TDateTimeField;
    qryMillingEmployeeID: TBCDField;
    qryMillingUserID: TStringField;
    qryFaceFrameUserID: TStringField;
    qryLineSandingUserID: TStringField;
    qryNailingUserID: TStringField;
    qryFinalAssemblyUserID: TStringField;
    qryMoldingUserID: TStringField;
    qryFinishingUserID: TStringField;
    qryStorageEmpID: TBCDField;
    qryStorageUserID: TStringField;
    qryWorkOrderUserID: TStringField;
    qryFinalAssemblyPrepFLDoors: TFloatField;
    qryFaceFrameMiscTasks: TFloatField;
    dsAdmin: TDataSource;
    qryAdmin: TADOQuery;
    qryAdmincTotalHours: TFloatField;
    qryWorkOrderWorkOrderItems: TFloatField;
    qryAdminEmpID: TBCDField;
    qryAdminSubDept: TWideStringField;
    qryAdminPosition: TWideStringField;
    qryAdminTermDate: TDateTimeField;
    qryAdminID: TBCDField;
    qryAdminAdminAndSafety: TFloatField;
    qryAdminOther: TFloatField;
    qryAdminTrainee: TWideStringField;
    qryAdminTrainingDate: TDateTimeField;
    qryAdminTaskDepartment: TWideStringField;
    qryAdminEmpDepartment: TWideStringField;
    qryAdminAbsent: TFloatField;
    qryAdminTardy: TFloatField;
    qryAdminNonWorked: TFloatField;
    qryAdminSafety: TFloatField;
    qryAdminOvertime: TFloatField;
    qryAdminExceptionExempt: TBooleanField;
    qryAdminComments: TWideStringField;
    qryAdminEmployeeID: TBCDField;
    qryAdminUserID: TStringField;
    qryAdminTotalHours: TFloatField;
    qryMillingBeamSawStockParts: TFloatField;
    qryMillingEdgeBandStockParts: TFloatField;
    qryMillingTotalWorked: TFloatField;
    qryMillingcTotalWorked: TFloatField;
    qryEngTotalWorked: TFloatField;
    qryEngcTotalWorked: TFloatField;
    qryFaceFrameTotalWorked: TFloatField;
    qryFaceFramecTotalWorked: TFloatField;
    qryLineSandingTotalWorked: TFloatField;
    qryLineSandingcTotalWorked: TFloatField;
    qryNailingTotalWorked: TFloatField;
    qryNailingcTotalWorked: TFloatField;
    qryDoorTotalWorked: TFloatField;
    qryDoorcTotalWorked: TFloatField;
    qryCDRTotalWorked: TFloatField;
    qryCDRcTotalWorked: TFloatField;
    qryFinalAssemblyTotalWorked: TFloatField;
    qryFinalAssemblycTotalWorked: TFloatField;
    qryMoldingTotalWorked: TFloatField;
    qryMoldingcTotalWorked: TFloatField;
    qryFinishingTotalWorked: TFloatField;
    qryFinishingcTotalWorked: TFloatField;
    qryStorageTotalWorked: TFloatField;
    qryStoragecTotalWorked: TFloatField;
    qryWorkOrderTotalWorked: TFloatField;
    qryWorkOrdercTotalWorked: TFloatField;
    qryAdminTotalWorked: TFloatField;
    qryAdmincTotalWorked: TFloatField;
    dsDelivery: TDataSource;
    qryDelivery: TADOQuery;
    FloatField1: TFloatField;
    BCDField1: TBCDField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    FloatField5: TFloatField;
    WideStringField1: TWideStringField;
    DateTimeField1: TDateTimeField;
    FloatField6: TFloatField;
    WideStringField2: TWideStringField;
    WideStringField3: TWideStringField;
    FloatField7: TFloatField;
    FloatField8: TFloatField;
    FloatField9: TFloatField;
    FloatField10: TFloatField;
    BooleanField1: TBooleanField;
    WideStringField4: TWideStringField;
    BCDField2: TBCDField;
    WideStringField5: TWideStringField;
    WideStringField6: TWideStringField;
    DateTimeField2: TDateTimeField;
    BCDField3: TBCDField;
    StringField1: TStringField;
    FloatField11: TFloatField;
    FloatField12: TFloatField;
    dsInstallers: TDataSource;
    qryInstallers: TADOQuery;
    styCrew: TcxStyle;
    dsTrainingTime: TDataSource;
    qryTrainingTime: TADOQuery;
    qryTrainingTimeID: TIntegerField;
    qryTrainingTimeEmployeeID: TIntegerField;
    qryTrainingTimeEmpDepartment: TWideStringField;
    qryTrainingTimeTaskID: TIntegerField;
    qryTrainingTimeTask: TWideStringField;
    qryTrainingTimeDepartment: TWideStringField;
    qryTrainingTimeTrainerID: TIntegerField;
    qryTrainingTimeHours: TFloatField;
    qryTrainingTimeTrainingDate: TDateTimeField;
    qryTrainingTimeTransferedBy: TWideStringField;
    qryTrainingTimeTrainerFeedback: TMemoField;
    qryTrainingTimeEmployeeFeedback: TMemoField;
    qryTrainingTimePosition: TWideStringField;
    qryTrainingTimeSubDept: TWideStringField;
    qryTrainingTimeTermDate: TDateTimeField;
    qryTrainingTimeEmpID: TBCDField;
    qryTrainingTimeFullName: TWideStringField;
    qryTrainingTimeTotalHours: TFloatField;
    qryTrainingTimeTotalWorked: TFloatField;
    qryTrainingTimecTotalHours: TFloatField;
    qryTrainingTimecTotalWorked: TFloatField;
    qryTrainingTimeTrainer: TWideStringField;
    qryMillingGroup: TStringField;
    qryFinalAssemblyGroup: TWideStringField;
    qryStorageGroup: TWideStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryFollowupAfterInsert(DataSet: TDataSet);
    procedure qryMillingAfterInsert(DataSet: TDataSet);
    procedure qryEvalsAfterInsert(DataSet: TDataSet);
    procedure qryTransfersAfterInsert(DataSet: TDataSet);
    procedure qryTrainingHoursAfterInsert(DataSet: TDataSet);
    procedure qryEngAfterInsert(DataSet: TDataSet);
    procedure qryPerformanceAfterInsert(DataSet: TDataSet);
    procedure qryRefFormAfterInsert(DataSet: TDataSet);
    procedure qryFaceFrameAfterInsert(DataSet: TDataSet);
    procedure qryLineSandingAfterInsert(DataSet: TDataSet);
    procedure qryNailingAfterInsert(DataSet: TDataSet);
    procedure qryDoorAfterInsert(DataSet: TDataSet);
    procedure qryCDRAfterInsert(DataSet: TDataSet);
    procedure qryFinalAssemblyAfterInsert(DataSet: TDataSet);
    procedure qryMoldingAfterInsert(DataSet: TDataSet);
    procedure qryFinishingAfterInsert(DataSet: TDataSet);
    procedure qryStorageAfterInsert(DataSet: TDataSet);
    procedure qryWorkOrderAfterInsert(DataSet: TDataSet);
    procedure qryFinalAssemblyCalcFields(DataSet: TDataSet);
    procedure qryCDRCalcFields(DataSet: TDataSet);
    procedure qryMillingCalcFields(DataSet: TDataSet);
    procedure qryDoorCalcFields(DataSet: TDataSet);
    procedure qryEngCalcFields(DataSet: TDataSet);
    procedure qryFaceFrameCalcFields(DataSet: TDataSet);
    procedure qryLineSandingCalcFields(DataSet: TDataSet);
    procedure qryNailingCalcFields(DataSet: TDataSet);
    procedure qryMoldingCalcFields(DataSet: TDataSet);
    procedure qryWorkOrderCalcFields(DataSet: TDataSet);
    procedure qryStorageCalcFields(DataSet: TDataSet);
    procedure qryFinishingCalcFields(DataSet: TDataSet);
    procedure qryAdminAfterInsert(DataSet: TDataSet);
    procedure qryAdminCalcFields(DataSet: TDataSet);
    procedure qryTrainingDEFNewRecord(DataSet: TDataSet);
    procedure qryTrainingTimeAfterInsert(DataSet: TDataSet);
    procedure qryTrainingTimeCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    AppLog: TLogFile;
    FEmployeePhotoPath: String;
    procedure SetEmployeePhotoPath(const Value: String);
  public
    { Public declarations }
    sServer: String;
    function GetEmpTaskHours(const sDate: String): real;
    procedure UpdateEvalStage;
    procedure PostOpen;
    procedure SetDBServer(strDBServer: String);
    property EmployeePhotoPath: String read FEmployeePhotoPath write SetEmployeePhotoPath;
end;

var
  dmTrainingMain: TdmTrainingMain;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder, ufrmTrainingDEF, ufrmTrainingTransfers,
  ufrmTrainingEvals, ufrmTrainingHistory, ufrmTrainingReference,
  ufrmTrainingMain;

procedure TdmTrainingMain.DataModuleCreate(Sender: TObject);
var
  sSrvr: String;
begin
  AppLog.msg := 'ENTER dmDataModule.DataModuleCreate';
  if AppLog = nil then
    AppLog := TLogFile.Create(nil);

  sSrvr := dmGASBinder.GetAppParamValue('dbSERVER');  // do we have a parameter?
  if UpperCase(sSrvr) <> '' then
  else
  begin
    Self.sServer := dmGASBinder.GetDBServer;
    sSrvr := Self.sServer;
  end;
  SetDBServer(sSrvr);                   // yes so set new value

  qrySearch.Close;
  qrySearch.SQL.Append('SELECT Value FROM SystemValues WHERE Name = ''EmployeePhotos'' ' );
  qrySearch.Open;

  if qrySearch.RecordCount = 1 then
    EmployeePhotoPath := qrySearch.Fields[0].AsString;
  qrySearch.Close;

  AppLog.Msg := '  Server in use: ' + sSrvr;
  AppLog.msg := 'EXIT dmDataModule.DataModuleCreate';
end;


function TdmTrainingMain.GetEmpTaskHours(const sDate: String): real;
begin
  Result := 0;
  qryCalendar.Close;
  qryCalendar.Parameters.ParamByName('Date').Value := sDate;
  qryCalendar.Open;
  if qryCalendar.RecordCount = 1 then
  begin
    Result := qryCalendar.Fields[0].AsFloat;
  end;
end;

procedure TdmTrainingMain.PostOpen;
var
  i : integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TADOQuery) then
    begin
      if (TADOQuery(components[i]).Active) and (TADOQuery(components[i]).State in [dsEdit, dsInsert]) then
        TADOQuery(components[i]).Post;
    end;
  end;
end;

procedure TdmTrainingMain.qryAdminAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryAdminCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('AdminAndSafety').AsFloat + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('AdminAndSafety').AsFloat
    + DataSet.FieldByName('Other').AsFloat;
end;

procedure TdmTrainingMain.qryCDRAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryCDRCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('CustomItems').AsFloat
    + DataSet.FieldByName('SandingCustomItems').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    + DataSet.FieldByName('Level2').AsFloat
    + DataSet.FieldByName('Level3').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('CustomItems').AsFloat
    + DataSet.FieldByName('SandingCustomItems').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Level2').AsFloat
    + DataSet.FieldByName('Level3').AsFloat;
end;

procedure TdmTrainingMain.qryDoorAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryDoorCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('DoorReceiving').AsFloat
    + DataSet.FieldByName('DoorBoring').AsFloat
    + DataSet.FieldByName('DoorSanding').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('DoorReceiving').AsFloat
    + DataSet.FieldByName('DoorBoring').AsFloat
    + DataSet.FieldByName('DoorSanding').AsFloat
    + DataSet.FieldByName('Other').AsFloat;
end;

procedure TdmTrainingMain.qryEngAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryEngCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('DoorOrders').AsFloat
    + DataSet.FieldByName('JobPrep').AsFloat
    + DataSet.FieldByName('JobEng').AsFloat
    + DataSet.FieldByName('ProdJobEng').AsFloat
    + DataSet.FieldByName('CustomJobEng').AsFloat
    + DataSet.FieldByName('FramelessJobEng').AsFloat
    + DataSet.FieldByName('JobCheck').AsFloat
    + DataSet.FieldByName('JobReview').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('TotalHours_Test').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('DoorOrders').AsFloat
    + DataSet.FieldByName('JobPrep').AsFloat
    + DataSet.FieldByName('JobEng').AsFloat
    + DataSet.FieldByName('ProdJobEng').AsFloat
    + DataSet.FieldByName('CustomJobEng').AsFloat
    + DataSet.FieldByName('FramelessJobEng').AsFloat
    + DataSet.FieldByName('JobCheck').AsFloat
    + DataSet.FieldByName('JobReview').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('TotalHours_Test').AsFloat;
end;

procedure TdmTrainingMain.qryEvalsAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['LoggedInDate']  := Now;
    FieldValues['LoggedInBy'] := gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['EmployeeID'] := frmTrainingDEF.sEmployeeID;
  end;    // with
  frmTrainingEvals.btnPost.Enabled := True;
  frmTrainingEvals.btnCancel.Enabled := True;
end;

procedure TdmTrainingMain.qryFaceFrameAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryFaceFrameCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('Cutting').AsFloat
    + DataSet.FieldByName('Kitting').AsFloat
    + DataSet.FieldByName('FFAssembly').AsFloat
    + DataSet.FieldByName('ShakerPanels').AsFloat
    + DataSet.FieldByName('BeadedOpenings').AsFloat
    + DataSet.FieldByName('RaisedPanels').AsFloat
    + DataSet.FieldByName('PanelFrames').AsFloat
    + DataSet.FieldByName('FlutesCorbels').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat
    + DataSet.FieldByName('CutandKit').AsFloat
    + DataSet.FieldByName('MiscTasks').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('Cutting').AsFloat
    + DataSet.FieldByName('Kitting').AsFloat
    + DataSet.FieldByName('FFAssembly').AsFloat
    + DataSet.FieldByName('ShakerPanels').AsFloat
    + DataSet.FieldByName('BeadedOpenings').AsFloat
    + DataSet.FieldByName('RaisedPanels').AsFloat
    + DataSet.FieldByName('PanelFrames').AsFloat
    + DataSet.FieldByName('FlutesCorbels').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('CutandKit').AsFloat
    + DataSet.FieldByName('MiscTasks').AsFloat;
end;

procedure TdmTrainingMain.qryFinalAssemblyAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryFinalAssemblyCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('DrawerBox').AsFloat
      + DataSet.FieldByName('DovetailDrawer').AsFloat
      + DataSet.FieldByName('DrawerFaceSlide').AsFloat
      + DataSet.FieldByName('DrawerInstall').AsFloat
      + DataSet.FieldByName('ShelfDoorInstall').AsFloat
      + DataSet.FieldByName('SpecialHardware').AsFloat
      + DataSet.FieldByName('FinalInspection').AsFloat
      + DataSet.FieldByName('EuroBox').AsFloat
      + DataSet.FieldByName('LoadingTrucks').AsFloat
      + DataSet.FieldByName('Other').AsFloat
      + DataSet.FieldByName('Absent').AsFloat
      + DataSet.FieldByName('Tardy').AsFloat
      + DataSet.FieldByName('NonWorked').AsFloat
      + DataSet.FieldByName('Safety').AsFloat
      - DataSet.FieldByName('Overtime').AsFloat
      + DataSet.FieldByName('ClosetTask').AsFloat
      + DataSet.FieldByName('DrillDrawersHinge').AsFloat
      + DataSet.FieldByName('PrepFLDoors').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('DrawerBox').AsFloat
    + DataSet.FieldByName('DovetailDrawer').AsFloat
    + DataSet.FieldByName('DrawerFaceSlide').AsFloat
    + DataSet.FieldByName('DrawerInstall').AsFloat
    + DataSet.FieldByName('ShelfDoorInstall').AsFloat
    + DataSet.FieldByName('SpecialHardware').AsFloat
    + DataSet.FieldByName('FinalInspection').AsFloat
    + DataSet.FieldByName('EuroBox').AsFloat
    + DataSet.FieldByName('LoadingTrucks').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('ClosetTask').AsFloat
    + DataSet.FieldByName('DrillDrawersHinge').AsFloat
    + DataSet.FieldByName('PrepFLDoors').AsFloat;
end;

procedure TdmTrainingMain.qryFinishingAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryFinishingCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('CabinetMasking').AsFloat
    + DataSet.FieldByName('LoadingTowline').AsFloat
    + DataSet.FieldByName('SandingStainWiping').AsFloat
    + DataSet.FieldByName('UnloadingTowline').AsFloat
    + DataSet.FieldByName('CabinetCleaning').AsFloat
    + DataSet.FieldByName('DoorQA').AsFloat
    + DataSet.FieldByName('MoldingQA').AsFloat
    + DataSet.FieldByName('CabinetQA').AsFloat
    + DataSet.FieldByName('StainSpray').AsFloat
    + DataSet.FieldByName('SealerPrimerSpray').AsFloat
    + DataSet.FieldByName('ClearTonerSpray').AsFloat
    + DataSet.FieldByName('PaintSpray').AsFloat
    + DataSet.FieldByName('Glazing').AsFloat
    + DataSet.FieldByName('FinishTouchup').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('CabinetMasking').AsFloat
    + DataSet.FieldByName('LoadingTowline').AsFloat
    + DataSet.FieldByName('SandingStainWiping').AsFloat
    + DataSet.FieldByName('UnloadingTowline').AsFloat
    + DataSet.FieldByName('CabinetCleaning').AsFloat
    + DataSet.FieldByName('DoorQA').AsFloat
    + DataSet.FieldByName('MoldingQA').AsFloat
    + DataSet.FieldByName('CabinetQA').AsFloat
    + DataSet.FieldByName('StainSpray').AsFloat
    + DataSet.FieldByName('SealerPrimerSpray').AsFloat
    + DataSet.FieldByName('ClearTonerSpray').AsFloat
    + DataSet.FieldByName('PaintSpray').AsFloat
    + DataSet.FieldByName('Glazing').AsFloat
    + DataSet.FieldByName('FinishTouchup').AsFloat
    + DataSet.FieldByName('Other').AsFloat;
end;

procedure TdmTrainingMain.qryFollowupAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['LogInDate']  := Now;
    FieldValues['LoggedInBy'] := gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['EmployeeID'] := frmTrainingDEF.sEmployeeID;
  end;    // with
  frmTrainingDEF.btnPost.Enabled := True;
  frmTrainingDEF.btnCancel.Enabled := True;
end;

procedure TdmTrainingMain.qryLineSandingAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryLineSandingCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('Sanding').AsFloat
    + DataSet.FieldByName('PanelInstall').AsFloat
    + DataSet.FieldByName('SandingQA').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('Sanding').AsFloat
    + DataSet.FieldByName('PanelInstall').AsFloat
    + DataSet.FieldByName('SandingQA').AsFloat
    + DataSet.FieldByName('Other').AsFloat;
end;

procedure TdmTrainingMain.qryMillingAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryMillingCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('BeamSaw').AsFloat
    + DataSet.FieldByName('BeamSaw_380').AsFloat
    + DataSet.FieldByName('GreenBrown_BookCutting').AsFloat
    + DataSet.FieldByName('EdgeBanding').AsFloat
    + DataSet.FieldByName('PointToPoint').AsFloat
    + DataSet.FieldByName('Doweling').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat
    + DataSet.FieldByName('DrawerDowelDado').AsFloat
    + DataSet.FieldByName('Stacking').AsFloat
    + DataSet.FieldByName('BeamSawStockParts').AsFloat
    + DataSet.FieldByName('EdgeBandStockParts').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('BeamSaw').AsFloat
    + DataSet.FieldByName('BeamSaw_380').AsFloat
    + DataSet.FieldByName('GreenBrown_BookCutting').AsFloat
    + DataSet.FieldByName('EdgeBanding').AsFloat
    + DataSet.FieldByName('PointToPoint').AsFloat
    + DataSet.FieldByName('Doweling').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('DrawerDowelDado').AsFloat
    + DataSet.FieldByName('Stacking').AsFloat
    + DataSet.FieldByName('BeamSawStockParts').AsFloat
    + DataSet.FieldByName('EdgeBandStockParts').AsFloat;
end;

procedure TdmTrainingMain.qryMoldingAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryMoldingCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('FeedGangRip').AsFloat
    + DataSet.FieldByName('TailingGangRip').AsFloat
    + DataSet.FieldByName('FeedMolding').AsFloat
    + DataSet.FieldByName('PullMolding').AsFloat
    + DataSet.FieldByName('Tooling').AsFloat
    + DataSet.FieldByName('SetupMolder').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('FeedGangRip').AsFloat
    + DataSet.FieldByName('TailingGangRip').AsFloat
    + DataSet.FieldByName('FeedMolding').AsFloat
    + DataSet.FieldByName('PullMolding').AsFloat
    + DataSet.FieldByName('Tooling').AsFloat
    + DataSet.FieldByName('SetupMolder').AsFloat
    + DataSet.FieldByName('Other').AsFloat;
end;

procedure TdmTrainingMain.qryNailingAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryNailingCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('Stacking').AsFloat
    + DataSet.FieldByName('NailingCabinet').AsFloat
    + DataSet.FieldByName('NailingIsland').AsFloat
    + DataSet.FieldByName('NailingFrameless').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat
//    + DataSet.FieldByName('Sanding').AsFloat
//    + DataSet.FieldByName('PanelEnds').AsFloat
    + DataSet.FieldByName('CustomItemsNailing').AsFloat;
//    + DataSet.FieldByName('BaseQAComplete').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('Stacking').AsFloat
    + DataSet.FieldByName('NailingCabinet').AsFloat
    + DataSet.FieldByName('NailingIsland').AsFloat
    + DataSet.FieldByName('NailingFrameless').AsFloat
    + DataSet.FieldByName('Other').AsFloat
//    + DataSet.FieldByName('Sanding').AsFloat
//    + DataSet.FieldByName('PanelEnds').AsFloat
    + DataSet.FieldByName('CustomItemsNailing').AsFloat;
//    + DataSet.FieldByName('BaseQAComplete').AsFloat;
end;

procedure TdmTrainingMain.qryPerformanceAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['LogInDate']      := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['EmployeeID']     := frmTrainingDEF.sEmployeeID;
    FieldValues['PerformanceDate']:= Now;
  end;    // with
  frmTrainingDEF.btnPost.Enabled := True;
  frmTrainingDEF.btnCancel.Enabled := True;
end;

procedure TdmTrainingMain.qryRefFormAfterInsert(DataSet: TDataSet);
begin
  frmTrainingReference.btnPost.Enabled := True;
end;

procedure TdmTrainingMain.qryStorageAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryStorageCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('LoadingTrucks').AsFloat
    + DataSet.FieldByName('ReceivingSupplies').AsFloat
    + DataSet.FieldByName('StoringCabinets').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat
    + DataSet.FieldByName('Absent').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('LoadingTrucks').AsFloat
    + DataSet.FieldByName('ReceivingSupplies').AsFloat
    + DataSet.FieldByName('StoringCabinets').AsFloat
    + DataSet.FieldByName('Other').AsFloat;
end;

procedure TdmTrainingMain.qryTrainingDEFNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Delivery').AsBoolean := False;
end;

procedure TdmTrainingMain.qryTrainingHoursAfterInsert(DataSet: TDataSet);
begin
  frmTrainingHistory.btnPost.Enabled := True;
  frmTrainingHistory.btnCancel.Enabled := True;
end;

procedure TdmTrainingMain.qryTrainingTimeAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryTrainingTimeCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('Hours').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('Hours').AsFloat;
end;

procedure TdmTrainingMain.qryTransfersAfterInsert(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldValues['LoggedInDate']   := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID; //.Identification.LocalUserName;
    FieldValues['EmployeeID']     := qryTrainingDEF.FieldByName('ID').AsInteger;
    FieldValues['Transfer_From']  := qryTrainingDEF.FieldByName('SubDept').AsString;
  end;    // with
  frmTrainingTransfers.btnPost.Enabled := True;
  frmTrainingTransfers.btnCancel.Enabled := True;
end;

procedure TdmTrainingMain.qryWorkOrderAfterInsert(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldValues['TrainingDate']  := frmTrainingMain.cbTrainingDate.Text;
  end;    // with
end;

procedure TdmTrainingMain.qryWorkOrderCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cTotalHours').AsFloat :=
    DataSet.FieldByName('WorkOrderItems').AsFloat
    + DataSet.FieldByName('Other').AsFloat
    + DataSet.FieldByName('Absent').AsFloat
    + DataSet.FieldByName('Tardy').AsFloat
    + DataSet.FieldByName('NonWorked').AsFloat
    + DataSet.FieldByName('Safety').AsFloat
    - DataSet.FieldByName('Overtime').AsFloat;

  DataSet.FieldByName('cTotalWorked').AsFloat :=
    DataSet.FieldByName('WorkOrderItems').AsFloat
    + DataSet.FieldByName('Other').AsFloat;
end;

procedure TdmTrainingMain.SetDBServer(strDBServer: String);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER dmApplianceTracking.SetDBServer(' + strDBServer + ')';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TADOConnection then
    begin
      with TADOConnection(Components[I]) do
      begin
        AppLog.Msg:= '    Changing connection for ' + Name;
        Close;
        Connected := False;
        Applog.Msg:= '      Original ConnectionString = ' + ConnectionString;
        sServer:= gasBinder.ExtractServerName(ConnectionString);
        ConnectionString:= StringReplace(ConnectionString,sServer,strDBServer,[]);
        Applog.Msg:= '      New ConnectionString = ' + ConnectionString;
      end;
    end;
  end;
  Self.sServer:= strDBServer;
  AppLog.msg := '    DB Server changed from: ' + sServer + ' to:' + strDBServer;
  AppLog.Msg := '  EXIT dmApplianceTracking.SetDBServer(' + strDBServer + ')';
end;

procedure TdmTrainingMain.SetEmployeePhotoPath(const Value: String);
begin
  FEmployeePhotoPath := Value;
end;

procedure TdmTrainingMain.UpdateEvalStage;
var
  sSql, sToday, sOneWeek, sTwoWeeks, sFourWeeks: string;
begin
  sToday := DateToStr(Now);
  sOneWeek := DateToStr(Now + 7);
  sTwoWeeks := DateToStr(Now + 14);
  sFourWeeks := DateToStr(Now + 28);

  //UPDATE Eval Stage
  sSql :=
    'UPDATE Training_Employees SET EvalStage = ''0 - Pending Evaluations'' WHERE ((EvalComplete = 0) OR (EvalComplete IS NULL))  ';
  ADOCommand1.CommandText := sSql;
  ADOCommand1.Execute;
  sSql := 'UPDATE Training_Employees SET EvalStage = ''1 - Upcoming Evaluations'' WHERE (EvalDate <= '''
    + sFourWeeks + ''' ) ';
  ADOCommand1.CommandText := sSql;
  ADOCommand1.Execute;
  sSql := 'UPDATE Training_Employees SET EvalStage = ''2 - Process Evaluation Packets'' WHERE (EvalDate <= '''
    + sTwoWeeks + ''' ) ';
  ADOCommand1.CommandText := sSql;
  ADOCommand1.Execute;
  sSql := 'UPDATE Training_Employees SET EvalStage = ''3 - Evaluations Due'' WHERE (EvalDate <= '''
    + sOneWeek + ''' ) ';
  ADOCommand1.CommandText := sSql;
  ADOCommand1.Execute;
  sSql :=
    'UPDATE Training_Employees SET EvalStage = ''4 - Completed Evaluations'' WHERE (EvalComplete = 1) ';
  ADOCommand1.CommandText := sSql;
  ADOCommand1.Execute;
end;

end.

