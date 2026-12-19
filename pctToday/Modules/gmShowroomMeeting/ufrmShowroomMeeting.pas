unit ufrmShowroomMeeting;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData,  dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, cxGridExportLink,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxPC, PCTExpandAll, PCTCollapseAll,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, cxTextEdit,
  cxCalendar, Data.Win.ADODB, cxCheckBox, cxHyperLinkEdit, cxTimeEdit,
  cxCurrencyEdit, Midaslib, cxGridCustomPopupMenu, cxGridPopupMenu,
  System.DateUtils, cxDateUtils, System.ImageList, Vcl.ImgList, cxImageList,
  cxVariants, dxScrollbarAnnotations, cxImageComboBox, System.Types,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxBarBuiltInMenu, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmShowroomMeeting = class(TPCTSecureForm)
    pnlMain: TPanel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    ToolButton5: TToolButton;
    dxPrintMeetings: TdxComponentPrinter;
    dxPrintMeetingsLink1: TdxGridReportLink;
    dsMeetings: TDataSource;
    pmMeetings: TcxGridPopupMenu;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    dsTours: TDataSource;

    pmTours: TcxGridPopupMenu;
    dxPrintTours: TdxComponentPrinter;
    dxPrintToursLink1: TdxGridReportLink;
    dsJobandContractor: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    grdJobs: TcxGrid;
    tvJobs: TcxGridDBTableView;
    tvJobsShowroomMeetingID: TcxGridDBColumn;
    tvJobsJobID: TcxGridDBColumn;
    tvJobsLoggedIn_Date: TcxGridDBColumn;
    tvJobsLoggedIn_By: TcxGridDBColumn;
    tvJobsjobnum: TcxGridDBColumn;
    tvJobsPart: TcxGridDBColumn;
    tvJobsContractor: TcxGridDBColumn;
    tvJobsArchitect: TcxGridDBColumn;
    tvJobsDesigner: TcxGridDBColumn;
    tvJobsjob_name: TcxGridDBColumn;
    tvJobsJob_location: TcxGridDBColumn;
    tvJobsPCTContractorRep: TcxGridDBColumn;
    tvJobsPDSContractorRep: TcxGridDBColumn;
    tvJobsPCTJobRep: TcxGridDBColumn;
    tvJobsPDSSalesRep: TcxGridDBColumn;
    tvJobsScheduledBy: TcxGridDBColumn;
    tvJobsbidtype: TcxGridDBColumn;
    tvJobscustomerjobstatus: TcxGridDBColumn;
    tvJobsCabinetJobStage: TcxGridDBColumn;
    tvJobsCurrentCabAmount: TcxGridDBColumn;
    tvJobsCabLostBidReason: TcxGridDBColumn;
    tvJobsCabLostBidDetail: TcxGridDBColumn;
    tvJobsCabLostBidComments: TcxGridDBColumn;
    tvJobsCabAwardedTo: TcxGridDBColumn;
    tvJobsCabMeetingStatus: TcxGridDBColumn;
    tvJobsCabMeetingAmount: TcxGridDBColumn;
    tvJobsCounterTopStage: TcxGridDBColumn;
    tvJobsCttMeetingStatus: TcxGridDBColumn;
    tvJobsCttMeetingAmount: TcxGridDBColumn;
    tvJobsApplianceStage: TcxGridDBColumn;
    tvJobsAppMeetingStatus: TcxGridDBColumn;
    tvJobsAppMeetingAmount: TcxGridDBColumn;
    tvJobsbidamount: TcxGridDBColumn;
    tvJobslfbid: TcxGridDBColumn;
    tvJobsDayOfWeek: TcxGridDBColumn;
    tvJobsAppointment_Start: TcxGridDBColumn;
    tvJobsAppointment_End: TcxGridDBColumn;
    tvJobsLocation: TcxGridDBColumn;
    tvJobsAttendeeCount: TcxGridDBColumn;
    tvJobsMeetingNumber: TcxGridDBColumn;
    tvJobsMeeting_Type: TcxGridDBColumn;
    tvJobsLunchNeeded: TcxGridDBColumn;
    tvJobsID: TcxGridDBColumn;
    tvJobsAppointmentComments: TcxGridDBColumn;
    tvJobsComments: TcxGridDBColumn;
    tvJobsFollowUpID: TcxGridDBColumn;
    tvJobsContact: TcxGridDBColumn;
    tvJobsNextFollowUp: TcxGridDBColumn;
    tvJobsActionTaken: TcxGridDBColumn;
    tvJobsJobFolderLink: TcxGridDBColumn;
    tvJobsCancelledDate: TcxGridDBColumn;
    tvJobsCancelledBy: TcxGridDBColumn;
    tvJobsCancelledReason: TcxGridDBColumn;
    tvJobssales_initial: TcxGridDBColumn;
    tvJobsMeetingCount: TcxGridDBColumn;
    tvTour: TcxGridDBTableView;
    tvTourCompanyName: TcxGridDBColumn;
    tvTourCustomer_Type: TcxGridDBColumn;
    tvTourPrimary_Const_Type: TcxGridDBColumn;
    tvTourContractorStatus: TcxGridDBColumn;
    tvTourAreas: TcxGridDBColumn;
    tvTourScheduledBy: TcxGridDBColumn;
    tvTourShowroomTourID: TcxGridDBColumn;
    tvTourContractorID: TcxGridDBColumn;
    tvTourMeetingLoggedIn_Date: TcxGridDBColumn;
    tvTourMeetingLoggedIn_By: TcxGridDBColumn;
    tvTourAppointment_Start: TcxGridDBColumn;
    tvTourAppointment_Time: TcxGridDBColumn;
    tvTourAppointment_End: TcxGridDBColumn;
    tvTourMeeting_Type: TcxGridDBColumn;
    tvTourLocation: TcxGridDBColumn;
    tvTourLunchNeeded: TcxGridDBColumn;
    tvTourAppointmentComments: TcxGridDBColumn;
    tvTourCancelledDate: TcxGridDBColumn;
    tvTourCancelledBy: TcxGridDBColumn;
    tvTourCancelledReason: TcxGridDBColumn;
    tvTourFollowUpComments: TcxGridDBColumn;
    tvTourNextFollowUp: TcxGridDBColumn;
    tvTourSales_Person: TcxGridDBColumn;
    tvTourTourCount: TcxGridDBColumn;
    tvJobsandTours: TcxGridDBTableView;
    tvJobsandToursKeyField: TcxGridDBColumn;
    tvJobsandToursMeetingorTour: TcxGridDBColumn;
    tvJobsandToursShowroomMeetingID: TcxGridDBColumn;
    tvJobsandToursJobID: TcxGridDBColumn;
    tvJobsandToursContractorID: TcxGridDBColumn;
    tvJobsandToursShowroomTourID: TcxGridDBColumn;
    tvJobsandToursLoggedIn_Date: TcxGridDBColumn;
    tvJobsandToursLoggedIn_By: TcxGridDBColumn;
    tvJobsandToursjobnum: TcxGridDBColumn;
    tvJobsandToursPart: TcxGridDBColumn;
    tvJobsandToursContractor: TcxGridDBColumn;
    tvJobsandToursArchitect: TcxGridDBColumn;
    tvJobsandToursDesigner: TcxGridDBColumn;
    tvJobsandToursjob_name: TcxGridDBColumn;
    tvJobsandToursJob_location: TcxGridDBColumn;
    tvJobsandToursPCTJobRep: TcxGridDBColumn;
    tvJobsandToursScheduledBy: TcxGridDBColumn;
    tvJobsandToursbidtype: TcxGridDBColumn;
    tvJobsandTourscustomerjobstatus: TcxGridDBColumn;
    tvJobsandToursCabinetJobStage: TcxGridDBColumn;
    tvJobsandToursCurrentCabAmount: TcxGridDBColumn;
    tvJobsandToursCabLostBidReason: TcxGridDBColumn;
    tvJobsandToursCabLostBidDetail: TcxGridDBColumn;
    tvJobsandToursCabLostBidComments: TcxGridDBColumn;
    tvJobsandToursCabAwardedTo: TcxGridDBColumn;
    tvJobsandToursCabMeetingStatus: TcxGridDBColumn;
    tvJobsandToursCabMeetingAmount: TcxGridDBColumn;
    tvJobsandToursOfferCabinets: TcxGridDBColumn;
    tvJobsandToursOfferApplinaces: TcxGridDBColumn;
    tvJobsandToursOfferCounterTops: TcxGridDBColumn;
    tvJobsandToursOfferFlooring: TcxGridDBColumn;
    tvJobsandToursOfferServices: TcxGridDBColumn;
    tvJobsandToursOfferWindowCoverings: TcxGridDBColumn;
    tvJobsandToursCounterTopStage: TcxGridDBColumn;
    tvJobsandToursCttMeetingStatus: TcxGridDBColumn;
    tvJobsandToursCttMeetingAmount: TcxGridDBColumn;
    tvJobsandToursApplianceStage: TcxGridDBColumn;
    tvJobsandToursAppMeetingStatus: TcxGridDBColumn;
    tvJobsandToursAppMeetingAmount: TcxGridDBColumn;
    tvJobsandToursbidamount: TcxGridDBColumn;
    tvJobsandTourslfbid: TcxGridDBColumn;
    tvJobsandToursDayOfWeek: TcxGridDBColumn;
    tvJobsandToursAppointment_Start: TcxGridDBColumn;
    tvJobsandToursAppointment_End: TcxGridDBColumn;
    tvJobsandToursLocation: TcxGridDBColumn;
    tvJobsandToursAttendeeCount: TcxGridDBColumn;
    tvJobsandToursMeetingNumber: TcxGridDBColumn;
    tvJobsandToursMeeting_Type: TcxGridDBColumn;
    tvJobsandToursLunchNeeded: TcxGridDBColumn;
    tvJobsandToursID: TcxGridDBColumn;
    tvJobsandToursAppointmentComments: TcxGridDBColumn;
    tvJobsandToursComments: TcxGridDBColumn;
    tvJobsandToursFollowUpID: TcxGridDBColumn;
    tvJobsandToursContact: TcxGridDBColumn;
    tvJobsandToursNextFollowUp: TcxGridDBColumn;
    tvJobsandToursActionTaken: TcxGridDBColumn;
    tvJobsandToursJobFolderLink: TcxGridDBColumn;
    tvJobsandToursCancelledDate: TcxGridDBColumn;
    tvJobsandToursCancelledBy: TcxGridDBColumn;
    tvJobsandToursCancelledReason: TcxGridDBColumn;
    tvJobsandToursMeetingCount: TcxGridDBColumn;
    lvJobs: TcxGridLevel;
    lvTour: TcxGridLevel;
    lvJobsandTours: TcxGridLevel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvJobsandToursBidPerLF: TcxGridDBColumn;
    tvJobsandToursCabSoldDate: TcxGridDBColumn;
    tvJobsandToursCabLostBidDate: TcxGridDBColumn;
    tvJobsandToursCabLostSoldDate: TcxGridDBColumn;
    tvJobsBidPerLF: TcxGridDBColumn;
    tvJobsCabLostBidDate: TcxGridDBColumn;
    tvJobsCabLostSoldDate: TcxGridDBColumn;
    tvJobsCabSoldDate: TcxGridDBColumn;
    tvJobsSMBD: TcxGridDBColumn;
    tvJobsandToursSMBD: TcxGridDBColumn;
    btnExporttoExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    tvJobsandToursCabSoldAmount: TcxGridDBColumn;
    tvJobsCabSoldAmount: TcxGridDBColumn;
    tvJobsandToursbidsubmitted: TcxGridDBColumn;
    tvJobsbidsubmitted: TcxGridDBColumn;
    tvJobsandToursAppSalesRep: TcxGridDBColumn;
    tvJobsandToursCFSalesRep: TcxGridDBColumn;
    tvJobsandToursPlan: TcxGridDBColumn;
    qryMeetings: TFDQuery;
    qryTours: TFDQuery;
    qryJobandContractor: TFDQuery;
    lvWalkIns: TcxGridLevel;
    tvWalkIns: TcxGridDBTableView;
    tvWalkinsID: TcxGridDBColumn;
    tvWalkinsName: TcxGridDBColumn;
    tvWalkinsStreetNumber: TcxGridDBColumn;
    tvWalkinsStreetName: TcxGridDBColumn;
    tvWalkinsSuitePOBox: TcxGridDBColumn;
    tvWalkinsCity: TcxGridDBColumn;
    tvWalkinsState: TcxGridDBColumn;
    tvWalkinsZip: TcxGridDBColumn;
    tvWalkinsPhone: TcxGridDBColumn;
    tvWalkinsEmail: TcxGridDBColumn;
    tvWalkinsSalesRep: TcxGridDBColumn;
    tvWalkinsContractorID: TcxGridDBColumn;
    tvWalkinsContractorName: TcxGridDBColumn;
    tvWalkinsRemodel: TcxGridDBColumn;
    tvWalkinsNewConstruction: TcxGridDBColumn;
    tvWalkinsAddition: TcxGridDBColumn;
    tvWalkinsKitchen: TcxGridDBColumn;
    tvWalkinsBath: TcxGridDBColumn;
    tvWalkinsEnertainmentCenter: TcxGridDBColumn;
    tvWalkinsWholeHouse: TcxGridDBColumn;
    tvWalkinsCabinets: TcxGridDBColumn;
    tvWalkinsAppliances: TcxGridDBColumn;
    tvWalkinsSolidSurfaces: TcxGridDBColumn;
    tvWalkinsFlooring: TcxGridDBColumn;
    tvWalkinsNotes: TcxGridDBColumn;
    tvWalkinsLoggedBy: TcxGridDBColumn;
    tvWalkinsLoggedDate: TcxGridDBColumn;
    tvWalkinsClosedBy: TcxGridDBColumn;
    tvWalkinsClosedDate: TcxGridDBColumn;
    tvWalkinsClosedReason: TcxGridDBColumn;
    tvWalkinsLocation: TcxGridDBColumn;
    tvWalkinsWalkInDate: TcxGridDBColumn;
    tvWalkinsWalkInTime: TcxGridDBColumn;
    qryWalkins: TFDQuery;
    dsWalkins: TDataSource;
    tvWalkinsMeetingWithFullName: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    MetWithList1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvJobsDblClick(Sender: TObject);
    procedure tvJobsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvJobsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure tvToursCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvToursEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobsLocationStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobscustomerjobstatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTourEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobsandToursDblClick(Sender: TObject);
    procedure tvJobsandToursEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobsandToursLocationStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobsandTourscustomerjobstatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobsandToursMeetingorTourStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobsandToursOfferCabinetsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvTourDblClick(Sender: TObject);
    procedure tvJobsDataControllerSummaryAfterSummary(ASender: TcxDataSummary);
    procedure tvJobsandToursDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure btnExporttoExcelClick(Sender: TObject);
    procedure grdJobsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvWalkinsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvWalkinsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvWalkinsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvWalkinsDblClick(Sender: TObject);
    procedure tvWalkinsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWalkinsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure qryWalkinsAfterOpen(DataSet: TDataSet);
    procedure MetWithList1Click(Sender: TObject);

  private
    { Private declarations }
    FCaller: String;
    HitColumn: Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
  public
    { Public declarations }
  end;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

var
  frmShowroomMeeting: TfrmShowroomMeeting;

implementation

uses uGasBinder, udmShowroomMeeting, ufrmShowroomJobDEF,
  ufrmShowroomTourDEF, uGridOperations, ufrmNewMeetingorTour, ufrmWalkinsDEF,
  ufrmMetWithDEF;

{$R *.dfm}

procedure TfrmShowroomMeeting.btnExporttoExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdJobs, False, True, True, 'xls');
  end;
end;

procedure TfrmShowroomMeeting.btnNewClick(Sender: TObject);
var
  frmShowroomJobDEF : TfrmShowroomJobDEF;
  frmShowroomTourDEF: TfrmShowroomTourDEF;
  frmNewMeetingorTour: TfrmNewMeetingorTour;
  frmWalkinsDEF : TfrmWalkinsDEF;
  bMeeting, bTour, bWalkIn :boolean;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if grdJobs.ActiveView = tvJobs then
  begin
    frmShowroomJobDEF := TfrmShowroomJobDEF.Create(Self);
    try
      frmShowroomJobDEF.ShowroomMeetingID := -2;
      frmShowroomJobDEF.UserID := gasBinder.UserID;
      frmShowroomJobDEF.ShowModal;
    finally
      frmShowroomJobDEF.Release;
    end;
    tvJobs.DataController.Groups.FullExpand;
  end
  else
  if grdJobs.ActiveView = tvTour then
  begin
    frmShowroomTourDEF := TfrmShowroomTourDEF.Create(self);
    try
      frmShowroomTourDEF.ShowroomTourID := -2;
      frmShowroomTourDEF.UserID := gasBinder.UserID;
      frmShowroomTourDEF.ShowModal;
    finally
      frmShowroomTourDEF.Release;
    end;
    tvTour.DataController.Groups.FullExpand;
  end
  else
  if grdJobs.ActiveView = tvWalkIns then
  begin
    frmWalkinsDEF := TfrmWalkinsDEF.Create(self);
    try
      frmWalkinsDEF.ID := 0;
      frmWalkinsDEF.UserID := gasBinder.UserID;
      frmWalkinsDEF.ShowModal;
    finally
      frmWalkinsDEF.Release;
    end;
    tvWalkIns.DataController.Groups.FullExpand;
  end
  else
  if grdJobs.ActiveView = tvJobsandTours then
  begin
    frmNewMeetingorTour := TfrmNewMeetingorTour.Create(Self);
    try
      frmNewMeetingorTour.ShowModal;
      bMeeting := frmNewMeetingorTour.Meeting;
      bTour := frmNewMeetingorTour.Tour;
      bWalkIn := frmNewMeetingorTour.WalkIn;
    finally
      frmNewMeetingorTour.Release;
    end;

    if bMeeting then
    begin
      frmShowroomJobDEF := TfrmShowroomJobDEF.Create(Self);
      try
        frmShowroomJobDEF.ShowroomMeetingID := -2;
        frmShowroomJobDEF.UserID := gasBinder.UserID;
        frmShowroomJobDEF.ShowModal;
      finally
        frmShowroomJobDEF.Release;
      end;
      tvJobs.DataController.Groups.FullExpand;
    end
    else
    if bTour then
    begin
      frmShowroomTourDEF := TfrmShowroomTourDEF.Create(self);
      try
        frmShowroomTourDEF.ShowroomTourID := -2;
        frmShowroomTourDEF.UserID := gasBinder.UserID;
        frmShowroomTourDEF.WalkIn := True;
        frmShowroomTourDEF.ShowModal;
      finally
        frmShowroomTourDEF.Release;
      end;
      tvTour.DataController.Groups.FullExpand;
    end
    else
    if bTour or bWalkIn then
    begin
      frmWalkinsDEF := TfrmWalkinsDEF.Create(self);
      try
        frmWalkinsDEF.ID := 0;
        frmWalkinsDEF.UserID := gasBinder.UserID;
        frmWalkinsDEF.ShowModal;
      finally
        frmWalkinsDEF.Release;
      end;
      tvWalkIns.DataController.Groups.FullExpand;
    end
  end;
  btnRefresh.Click;
  Screen.Cursor := crDefault;
end;

function TfrmShowroomMeeting.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmShowroomMeeting.FormCreate(Sender: TObject);
begin
  FormRev := '2.1y';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmShowroomMeeting.FormShow(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  grdJobs.ActiveLevel := lvJobsandTours;

  qryJobandContractor.Close;
  qryJobandContractor.Open;

  for I := 1 to System.ParamCount do
  begin
    if Pos('CALLER',UpperCase(ParamStr(I))) > 0 then
    begin
      if Pos('FOLLOWUP',UpperCase(ParamStr(I))) > 0 then
        FCaller := 'FOLLOWUP'
      else
        FCaller := 'NEW';
    end;
  end;

  tvJobs.DataController.Filter.BeginUpdate;
  try
    tvJobs.DataController.Filter.Root.Clear;
    tvJobs.DataController.Filter.Root.AddItem
          (tvJobsAppointment_Start, foGreaterEqual, DateToStr(Date), DateToStr(Date));
    tvJobs.DataController.Filter.Root.AddItem
          (tvJobsCancelledDate, foEqual, NULL, 'Not Cancelled');
  finally
    tvJobs.DataController.Filter.Active := True;
    tvJobs.DataController.Filter.EndUpdate;
  end;
  tvJobs.DataController.Groups.FullExpand;
  SaveGridToRegistry(tvJobs);

  tvTour.DataController.Filter.BeginUpdate;
  try
    tvTour.DataController.Filter.Root.Clear;
    tvTour.DataController.Filter.Root.AddItem
          (tvTourAppointment_Start, foGreaterEqual, DateToStr(Date), DateToStr(Date));
    tvTour.DataController.Filter.Root.AddItem
          (tvTourCancelledDate, foEqual, NULL, 'Not Cancelled');
  finally
    tvTour.DataController.Filter.Active := True;
    tvTour.DataController.Filter.EndUpdate;
  end;
  tvTour.DataController.Groups.FullExpand;
  SaveGridToRegistry(tvTour);

  tvJobsandTours.DataController.Filter.BeginUpdate;
  try
    tvJobsandTours.DataController.Filter.Root.Clear;
    tvJobsandTours.DataController.Filter.Root.AddItem
          (tvJobsandToursAppointment_Start, foGreaterEqual, DateToStr(Date), DateToStr(Date));
    tvJobsandTours.DataController.Filter.Root.AddItem
          (tvJobsandToursCancelledDate, foEqual, NULL, 'Not Cancelled');
  finally
    tvJobsandTours.DataController.Filter.Active := True;
    tvJobsandTours.DataController.Filter.EndUpdate;
  end;
  tvJobsandTours.DataController.Groups.FullExpand;
  SaveGridToRegistry(tvJobsandTours);

  tvWalkins.DataController.Groups.FullExpand;
  SaveGridToRegistry(tvWalkins);
end;

function TfrmShowroomMeeting.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmShowroomMeeting.grdJobsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  if ALevel = lvJobs then
  begin
    if not(qryMeetings.Active) then qryMeetings.Open;
  end
  else
  if ALevel = lvTour then
  begin
    if not(qryTours.Active) then qryTours.Open;
  end
  else
  if ALevel = lvWalkins then
  begin
    if not(qryWalkIns.Active) then qryWalkIns.Open;
  end;
end;

procedure TfrmShowroomMeeting.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShowroomMeeting.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShowroomMeeting.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShowroomMeeting.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShowroomMeeting.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdJobs.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShowroomMeeting.MetWithList1Click(Sender: TObject);
var
  frmMetWithDEF: TfrmMetWithDEF;
begin
  inherited;
  frmMetWithDEF := TfrmMetWithDEF.Create(self);
  try
    frmMetWithDEF.ShowModal;
  finally
  end;
    frmMetWithDEF.Release;
end;

procedure TfrmShowroomMeeting.qryWalkinsAfterOpen(DataSet: TDataSet);
begin
  inherited;
  tvWalkins.DataController.Groups.FullExpand;
end;

function TfrmShowroomMeeting.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

procedure TfrmShowroomMeeting.tvJobsandTourscustomerjobstatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmShowroomMeeting.styGreen;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmShowroomMeeting.styYellow;
  if Length(VarToStr(ARecord.Values[AItem.Index])) = 0 then
  begin
    UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MeetingorTour');
    if (UhOhColumn <> nil) and
       (ContainsText(VarToStr(ARecord.Values[UhOhColumn.Index]),'Meet')) then
    aStyle := dmShowroomMeeting.styRed;
  end;
end;

procedure TfrmShowroomMeeting.tvJobsandToursDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colBidAmount, colBidLF, colBidPerLF: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvJobsandTours.GridView = tvJobsandTours then
    begin
      colBidAmount    := tvJobsandToursbidamount;
      colBidLF        := tvJobsandToursLFbid;
      colBidPerLF     := tvJobsandToursBidPerLF;
    end;

    ASummary := lvJobsandTours.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidLF)];
    if ((V1 > 0) AND (V2 > 0)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvJobsandTours.GridView = tvJobsandTours then
        Result := tvJobsandTours.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colBidAmount, colBidLF, colBidPerLF: TcxGridColumn;
    begin
    // year to date view
      if lvJobsandTours.GridView = tvJobsandTours then
      begin
        colBidAmount    := tvJobsandToursbidamount;
        colBidLF        := tvJobsandToursLFbid;
        colBidPerLF     := tvJobsandToursBidPerLF;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidLF)];
      AResult := 0;
      if ((V1 > 0) AND (V2 > 0)) then
      begin
        if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidPerLF)] := AResult;
      end;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmShowroomMeeting.tvJobsandToursDblClick(Sender: TObject);
var
  iRecordID : integer;
  sShowroomTourID, sContractorID : String;
  sShowroomMeetingID, sJobID: String;
  sMeetingorTour: string;
  frmShowroomJobDEF : TfrmShowroomJobDEF;
  frmShowroomTourDEF : TfrmShowroomTourDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvJobsandTours.Controller.SelectedRecords[0].RecordIndex;
//  FBookMark := TcxGridDBTableView(grdJobs.ActiveView).DataController.DataSet.BookMark;
  sMeetingorTour := VarToStr(tvJobsandTours.DataController.GetValue(iRecordID, tvJobsandToursMeetingorTour.Index));
  if ContainsText(sMeetingorTour,'Tour') then
  begin
    sShowroomTourID := tvJobsandTours.DataController.GetValue(iRecordID, tvJobsandToursShowroomTourID.Index);
    sContractorID := tvJobsandTours.DataController.GetValue(iRecordID, tvJobsandToursContractorID.Index);
    frmShowroomTourDEF := TfrmShowroomTourDEF.Create(Self);
    try
      frmShowroomTourDEF.ShowroomTourID := StrToInt(sShowroomTourID);
      frmShowroomTourDEF.ContractorID := StrToInt(sContractorID);
      frmShowroomTourDEF.UserID := gasBinder.UserID;
      frmShowroomTourDEF.ShowModal;
    finally
      frmShowroomTourDEF.Release;
    end;
    btnRefresh.Click;
    tvJobsandTours.DataController.Search.Locate(tvJobsandToursMeetingorTour.Index, sMeetingorTour)
  end
//  else
//  if ContainsText(sMeetingorTour,'Walk') then
//  begin
//    sShowroomTourID := tvJobsandTours.DataController.GetValue(iRecordID, tvJobsandToursShowroomTourID.Index);
//    sContractorID := tvJobsandTours.DataController.GetValue(iRecordID, tvJobsandToursContractorID.Index);
//    frmWalkinsDEF := TfrmWalkinsDEF.Create(Self);
//    try
//      frmWalkinsDEF.ShowroomTourID := StrToInt(sShowroomTourID);
//      frmWalkinsDEF.ContractorID := StrToInt(sContractorID);
//      frmWalkinsDEF.UserID := gasBinder.UserID;
//      frmWalkinsDEF.ShowModal;
//    finally
//      frmWalkinsDEF.Release;
//    end;
//    tvJobsandTours.DataController.Search.Locate(tvJobsandToursMeetingorTour.Index, sMeetingorTour)
//  end
  else
  if ContainsText(sMeetingorTour,'Job') then
  begin
    sShowroomMeetingID := tvJobsandTours.DataController.GetValue(iRecordID, tvJobsandToursShowroomMeetingID.Index);
    sJobID := tvJobsandTours.DataController.GetValue(iRecordID, tvJobsandToursJobID.Index);
    frmShowroomJobDEF := TfrmShowroomJobDEF.Create(Self);
    try
      frmShowroomJobDEF.ShowroomMeetingID := StrToInt(sShowroomMeetingID);
      frmShowroomJobDEF.JobID := StrToInt(sJobID);
      frmShowroomJobDEF.UserID := gasBinder.UserID;
      frmShowroomJobDEF.ShowModal;
    finally
      frmShowroomJobDEF.Release;
    end;
    btnRefresh.Click;
    tvJobsandTours.DataController.Search.Locate(tvJobsandToursJobID.Index, sJobID)
  end;
//  TcxGridDBTableView(grdJobs.ActiveView).DataController.DataSet.BookMark := FBookMark;
  tvJobsandTours.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomMeeting.tvJobsandToursEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvJobsandToursJobFolderLink then AAllow := True;
end;

procedure TfrmShowroomMeeting.tvJobsandToursLocationStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Brentwood')) then aStyle := dmShowroomMeeting.styBrentwood
  else
    if (ContainsText(cellValue, 'Pleasanton')) then aStyle := dmShowroomMeeting.styPleasanton;
end;

procedure TfrmShowroomMeeting.tvJobsandToursMeetingorTourStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Tour') then aStyle := dmShowroomMeeting.styBold;
end;

procedure TfrmShowroomMeeting.tvJobsandToursOfferCabinetsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'True') then aStyle := dmShowroomMeeting.styBold;
end;

procedure TfrmShowroomMeeting.tvJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmShowroomMeeting.tvJobsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmShowroomMeeting.tvJobscustomerjobstatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  aStyle := dmShowroomMeeting.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmShowroomMeeting.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmShowroomMeeting.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmShowroomMeeting.styYellow;
end;

procedure TfrmShowroomMeeting.tvJobsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);
    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else
  if (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmShowroomMeeting.tvJobsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colBidAmount, colBidLF, colBidPerLF: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvJobs.GridView = tvJobs then
    begin
      colBidAmount    := tvJobsbidamount;
      colBidLF        := tvJobsLFbid;
      colBidPerLF     := tvJobsBidPerLF;
    end;

    ASummary := lvJobs.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidLF)];
    if ((V1 > 0) AND (V2 > 0)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvJobs.GridView = tvJobs then
        Result := tvJobs.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colBidAmount, colBidLF, colBidPerLF: TcxGridColumn;
    begin
    // year to date view
      if lvJobs.GridView = tvJobs then
      begin
        colBidAmount    := tvJobsbidamount;
        colBidLF        := tvJobsLFbid;
        colBidPerLF     := tvJobsBidPerLF;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidLF)];
      AResult := 0;
      if ((V1 > 0) AND (V2 > 0)) then
      begin
        if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidPerLF)] := AResult;
      end;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmShowroomMeeting.tvJobsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sShowroomMeetingID, sJobID: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  iRecordID := tvJobs.Controller.SelectedRecords[0].RecordIndex;
  sShowroomMeetingID := tvJobs.DataController.GetValue(iRecordID, tvJobsShowroomMeetingID.Index);
  sJobID := tvJobs.DataController.GetValue(iRecordID, tvJobsJobID.Index);

  try
    if frmShowroomJobDEF = nil then
      Application.CreateForm(TfrmShowroomJobDEF, frmShowroomJobDEF);

    frmShowroomJobDEF.ShowroomMeetingID := StrToInt(sShowroomMeetingID);
    frmShowroomJobDEF.JobID := StrToInt(sJobID);
    frmShowroomJobDEF.UserID := gasBinder.UserID;
    frmShowroomJobDEF.ShowModal;
  finally
    FreeAndNil(frmShowroomJobDEF);
  end;
  btnRefresh.Click;
  tvJobs.DataController.Groups.FullExpand;
  tvJobs.DataController.Search.Locate(tvJobsShowroomMeetingID.Index, sShowroomMeetingID);
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomMeeting.tvJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvJobsJobFolderLink then AAllow := True;
end;

procedure TfrmShowroomMeeting.tvJobsLocationStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Brentwood')) then aStyle := dmShowroomMeeting.styBrentwood
  else
    if (ContainsText(cellValue, 'Pleasanton')) then aStyle := dmShowroomMeeting.styPleasanton;
end;

procedure TfrmShowroomMeeting.tvJobsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmShowroomMeeting.tvTourDblClick(Sender: TObject);
var
  iRecordID : integer;
  sShowroomTourID, sContractorID : String;
  aBookMark: TcxBookMark;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ABookMark := qryTours.Bookmark;

  iRecordID := tvTour.Controller.SelectedRecords[0].RecordIndex;
  sShowroomTourID := tvTour.DataController.GetValue(iRecordID, tvTourShowroomTourID.Index);
  sContractorID := tvTour.DataController.GetValue(iRecordID, tvTourContractorID.Index);

  try
    if frmShowroomTourDEF = nil then
      Application.CreateForm(TfrmShowroomTourDEF, frmShowroomTourDEF);

    frmShowroomTourDEF.ShowroomTourID := StrToInt(sShowroomTourID);
    frmShowroomTourDEF.ContractorID := StrToInt(sContractorID);
    frmShowroomTourDEF.UserID := gasBinder.UserID;
    frmShowroomTourDEF.ShowModal;
  finally
    FreeAndNil(frmShowroomTourDEF);
  end;
  btnRefresh.Click;

  qryTours.Bookmark := aBookMark;
  tvTour.DataController.Groups.FullExpand;

  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomMeeting.tvTourEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmShowroomMeeting.tvToursCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmShowroomMeeting.tvToursEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmShowroomMeeting.tvWalkinsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmShowroomMeeting.tvWalkinsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmShowroomMeeting.tvWalkinsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);
    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else
  if (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdJobs.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmShowroomMeeting.tvWalkinsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmWalkinsDEF : TfrmWalkinsDEF;
begin
  inherited;
  if tvWalkins.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvWalkins.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvWalkins.DataController.GetValue(iRecordID, tvWalkinsID.Index));

  frmWalkinsDEF := TfrmWalkinsDEF.Create(self);
  try
    frmWalkinsDEF.ID := StrToIntDef(sID,0);
    frmWalkinsDEF.UserID := gasBinder.UserID;
    frmWalkinsDEF.ShowModal;
  finally
    frmWalkinsDEF.Release;
    qryWalkins.Close;
    qryWalkins.Open();
    Screen.Cursor := crDefault;
  end;
  tvWalkins.DataController.Search.Locate(tvWalkinsID.Index, sID);
end;

procedure TfrmShowroomMeeting.tvWalkinsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmShowroomMeeting.tvWalkinsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

end.
