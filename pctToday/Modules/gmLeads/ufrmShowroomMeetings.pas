unit ufrmShowroomMeetings;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, cxTimeEdit,
  cxImageComboBox, cxHyperLinkEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Data.Win.ADODB, PCTExpandAll, PCTCollapseAll, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxClasses, System.ImageList, Vcl.ImgList, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, System.StrUtils, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxExtDBEditorLnks, dxPSPrVwAdv, dxPSPrVwRibbon;

type
  TfrmShowroomMeetings = class(TForm)
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    styFixed: TcxStyle;
    styRequired: TcxStyle;
    styBrentwood: TcxStyle;
    styPleasanton: TcxStyle;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    styRed: TcxStyle;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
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
    qryJobandContractor: TADODataSet;
    dsJobandContractor: TDataSource;
    grdJobs: TcxGrid;
    tvJobsandTours: TcxGridDBTableView;
    tvJobsandToursKeyField: TcxGridDBColumn;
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
    tvJobsandToursPCTContractorRep: TcxGridDBColumn;
    tvJobsandToursPDSContractorRep: TcxGridDBColumn;
    tvJobsandToursPCTJobRep: TcxGridDBColumn;
    tvJobsandToursPDSSalesRep: TcxGridDBColumn;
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
    tvJobsandToursMeetingorTour: TcxGridDBColumn;
    tvJobsandToursAppointment_Start: TcxGridDBColumn;
    tvJobsandToursAppointment_End: TcxGridDBColumn;
    tvJobsandToursLocation: TcxGridDBColumn;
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
    tvJobsandToursAttendeeCount: TcxGridDBColumn;
    tvJobsandToursMeetingNumber: TcxGridDBColumn;
    tvJobsandToursMeeting_Type: TcxGridDBColumn;
    tvJobsandToursLunchNeeded: TcxGridDBColumn;
    tvJobsandToursID: TcxGridDBColumn;
    tvJobsandToursAppointmentComments: TcxGridDBColumn;
    tvJobsandToursFollowUpID: TcxGridDBColumn;
    tvJobsandToursContact: TcxGridDBColumn;
    tvJobsandToursActionTaken: TcxGridDBColumn;
    tvJobsandToursJobFolderLink: TcxGridDBColumn;
    tvJobsandToursCancelledDate: TcxGridDBColumn;
    tvJobsandToursCancelledBy: TcxGridDBColumn;
    tvJobsandToursCancelledReason: TcxGridDBColumn;
    tvJobsandTourssales_initial: TcxGridDBColumn;
    tvJobsandToursMeetingCount: TcxGridDBColumn;
    lvJobsandTours: TcxGridLevel;
    dxPrintMeetings: TdxComponentPrinter;
    dxPrintMeetingsLink1: TdxGridReportLink;
    procedure FormShow(Sender: TObject);
    procedure tvJobsandToursMeetingorTourStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobsandToursCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvJobsandToursEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobsandTourscustomerjobstatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobsandToursLocationStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobsandToursOfferApplinacesStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FJobID: integer;
    FContractorID: integer;
    procedure SetJobID(const Value: integer);
    procedure SetContractorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property ContractorID: integer read FContractorID write SetContractorID;
  end;

var
  frmShowroomMeetings: TfrmShowroomMeetings;

implementation

{$R *.dfm}

uses udmProductLines, uGridOperations;

{ TfrmShowroomMeetings }

procedure TfrmShowroomMeetings.FormShow(Sender: TObject);
begin

  tvJobsandTours.DataController.Filter.BeginUpdate;
  try
    tvJobsandTours.DataController.Filter.Root.Clear;
    tvJobsandTours.DataController.Filter.Root.AddItem
          (tvJobsandToursMeetingorTour, foEqual, 'Job Meeting', 'Job Meeting');
  finally
    tvJobsandTours.DataController.Filter.Active := True;
    tvJobsandTours.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvJobsandTours);

  qryJobandContractor.Close;
  qryJobandContractor.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobandContractor.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryJobandContractor.Open;

  tvJobsandTours.DataController.Groups.FullExpand;
end;

procedure TfrmShowroomMeetings.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmShowroomMeetings.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmShowroomMeetings.tvJobsandToursCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmShowroomMeetings.tvJobsandTourscustomerjobstatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  aStyle := styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := styYellow;

  if Length(VarToStr(ARecord.Values[AItem.Index])) = 0 then
  begin
    UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MeetingorTour');
    if (UhOhColumn <> nil) and
       (ContainsText(VarToStr(ARecord.Values[UhOhColumn.Index]),'Meet')) then
    aStyle := styRed;
  end;
end;

procedure TfrmShowroomMeetings.tvJobsandToursEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobsandToursJobFolderLink then AAllow := True;
end;

procedure TfrmShowroomMeetings.tvJobsandToursLocationStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Brentwood')) then aStyle := styBrentwood
  else
    if (ContainsText(cellValue, 'Pleasanton')) then aStyle := styPleasanton;
end;

procedure TfrmShowroomMeetings.tvJobsandToursMeetingorTourStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Tour') then aStyle := styBold;
end;

procedure TfrmShowroomMeetings.tvJobsandToursOfferApplinacesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'True') then aStyle := styBold;
end;

end.

