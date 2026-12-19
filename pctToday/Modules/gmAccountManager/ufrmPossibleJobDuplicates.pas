unit ufrmPossibleJobDuplicates;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxCurrencyEdit,
  Vcl.StdCtrls, cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxDBLookupComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, System.StrUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.UITypes, Vcl.Menus, System.DateUtils, dxPSContainerLnk,
  cxButtons, cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet;

type
  TfrmPossibleJobDuplicates = class(TForm)
    dsJobInfo: TDataSource;
    dsPossibleDups: TDataSource;
    dsNotDups: TDataSource;
    pnlTop: TPanel;
    pnlJobInfo: TJvCaptionPanel;
    pnlPossible: TJvCaptionPanel;
    pnlNotPossible: TJvCaptionPanel;

    grdMatches: TcxGrid;
    tvMatches: TcxGridDBTableView;
    lvMatches: TcxGridLevel;
    tvMatchesJobID: TcxGridDBColumn;
    tvMatchesJobNum: TcxGridDBColumn;
    tvMatchesPart: TcxGridDBColumn;
    tvMatchesContractorID: TcxGridDBColumn;
    tvMatchesContractor: TcxGridDBColumn;
    tvMatchesArchitectID: TcxGridDBColumn;
    tvMatchesArcitect: TcxGridDBColumn;
    tvMatchesDesignerID: TcxGridDBColumn;
    tvMatchesDesigner: TcxGridDBColumn;
    tvMatchesJob_Location: TcxGridDBColumn;
    tvMatchesAccountManagerID: TcxGridDBColumn;
    tvMatchesJobAcctManager: TcxGridDBColumn;
    tvMatchesJob_Name: TcxGridDBColumn;
    tvMatchesSales_Initial: TcxGridDBColumn;
    tvMatchesPermitID: TcxGridDBColumn;
    tvMatchesBidDate: TcxGridDBColumn;
    tvMatchesBidAmount: TcxGridDBColumn;
    tvMatchesBidLF: TcxGridDBColumn;
    tvMatchesSoldDate: TcxGridDBColumn;
    tvMatchesSoldAmount: TcxGridDBColumn;
    tvMatchesSoldLF: TcxGridDBColumn;
    tvMatchesFinalizedDate: TcxGridDBColumn;
    tvMatchesFinalizedAmount: TcxGridDBColumn;
    tvMatchesGrossFinalizedAmount: TcxGridDBColumn;
    tvMatchesGrossFinalizedLF: TcxGridDBColumn;
    tvMatchesDescription: TcxGridDBColumn;
    tvMatchesCustomerJobStatus: TcxGridDBColumn;
    tvMatchesStreet_Num: TcxGridDBColumn;
    tvMatchesStreet_Name: TcxGridDBColumn;
    tvMatchesLoginDate: TcxGridDBColumn;
    tvMatchesCabinetJobStage: TcxGridDBColumn;
    tvMatchesCurrentDate: TcxGridDBColumn;
    tvMatchesCurrentAmount: TcxGridDBColumn;
    tvMatchesCurrentLF: TcxGridDBColumn;
    tvMatchesPossibleMatches: TcxGridDBColumn;
    tvMatchesLinkedCount: TcxGridDBColumn;
    tvMatchesClosedReason: TcxGridDBColumn;
    tvMatchesClosedDetail: TcxGridDBColumn;
    tvMatchesClosedDate: TcxGridDBColumn;
    tvMatchesProjectType: TcxGridDBColumn;
    tvMatchesClosedComments: TcxGridDBColumn;
    tvMatchesPermitLinked: TcxGridDBColumn;
    tvMatchesMeetingCount: TcxGridDBColumn;

    grdJobInfo: TcxGrid;
    tvJobInfo: TcxGridDBTableView;
    lvJobInfo: TcxGridLevel;
    tvJobInfoJobID: TcxGridDBColumn;
    tvJobInfoJobNum: TcxGridDBColumn;
    tvJobInfoPart: TcxGridDBColumn;
    tvJobInfoContractorID: TcxGridDBColumn;
    tvJobInfoContractor: TcxGridDBColumn;
    tvJobInfoArchitectID: TcxGridDBColumn;
    tvJobInfoArcitect: TcxGridDBColumn;
    tvJobInfoDesignerID: TcxGridDBColumn;
    tvJobInfoDesigner: TcxGridDBColumn;
    tvJobInfoJob_Location: TcxGridDBColumn;
    tvJobInfoAccountManagerID: TcxGridDBColumn;
    tvJobInfoJobAcctManager: TcxGridDBColumn;
    tvJobInfoJob_Name: TcxGridDBColumn;
    tvJobInfoSales_Initial: TcxGridDBColumn;
    tvJobInfoPermitID: TcxGridDBColumn;
    tvJobInfoBidDate: TcxGridDBColumn;
    tvJobInfoBidAmount: TcxGridDBColumn;
    tvJobInfoBidLF: TcxGridDBColumn;
    tvJobInfoSoldDate: TcxGridDBColumn;
    tvJobInfoSoldAmount: TcxGridDBColumn;
    tvJobInfoSoldLF: TcxGridDBColumn;
    tvJobInfoFinalizedDate: TcxGridDBColumn;
    tvJobInfoFinalizedAmount: TcxGridDBColumn;
    tvJobInfoGrossFinalizedAmount: TcxGridDBColumn;
    tvJobInfoGrossFinalizedLF: TcxGridDBColumn;
    tvJobInfoDescription: TcxGridDBColumn;
    tvJobInfoCustomerJobStatus: TcxGridDBColumn;
    tvJobInfoStreet_Num: TcxGridDBColumn;
    tvJobInfoStreet_Name: TcxGridDBColumn;
    tvJobInfoLoginDate: TcxGridDBColumn;
    tvJobInfoCabinetJobStage: TcxGridDBColumn;
    tvJobInfoCurrentDate: TcxGridDBColumn;
    tvJobInfoCurrentAmount: TcxGridDBColumn;
    tvJobInfoCurrentLF: TcxGridDBColumn;
    tvJobInfoPossibleMatches: TcxGridDBColumn;
    tvJobInfoLinkedCount: TcxGridDBColumn;
    tvJobInfoClosedReason: TcxGridDBColumn;
    tvJobInfoClosedDetail: TcxGridDBColumn;
    tvJobInfoClosedDate: TcxGridDBColumn;
    tvJobInfoProjectType: TcxGridDBColumn;
    tvJobInfoClosedComments: TcxGridDBColumn;
    tvJobInfoPermitLinked: TcxGridDBColumn;
    tvJobInfoMeetingCount: TcxGridDBColumn;

    grdNotMatches: TcxGrid;
    tvNotMatches: TcxGridDBTableView;
    lvNotMatches: TcxGridLevel;
    tvNotMatchesJobID: TcxGridDBColumn;
    tvNotMatchesJobNum: TcxGridDBColumn;
    tvNotMatchesPart: TcxGridDBColumn;
    tvNotMatchesContractorID: TcxGridDBColumn;
    tvNotMatchesContractor: TcxGridDBColumn;
    tvNotMatchesArchitectID: TcxGridDBColumn;
    tvNotMatchesArcitect: TcxGridDBColumn;
    tvNotMatchesDesignerID: TcxGridDBColumn;
    tvNotMatchesDesigner: TcxGridDBColumn;
    tvNotMatchesJob_Location: TcxGridDBColumn;
    tvNotMatchesAccountManagerID: TcxGridDBColumn;
    tvNotMatchesJobAcctManager: TcxGridDBColumn;
    tvNotMatchesJob_Name: TcxGridDBColumn;
    tvNotMatchesSales_Initial: TcxGridDBColumn;
    tvNotMatchesPermitID: TcxGridDBColumn;
    tvNotMatchesBidDate: TcxGridDBColumn;
    tvNotMatchesBidAmount: TcxGridDBColumn;
    tvNotMatchesBidLF: TcxGridDBColumn;
    tvNotMatchesSoldDate: TcxGridDBColumn;
    tvNotMatchesSoldAmount: TcxGridDBColumn;
    tvNotMatchesSoldLF: TcxGridDBColumn;
    tvNotMatchesFinalizedDate: TcxGridDBColumn;
    tvNotMatchesFinalizedAmount: TcxGridDBColumn;
    tvNotMatchesGrossFinalizedAmount: TcxGridDBColumn;
    tvNotMatchesGrossFinalizedLF: TcxGridDBColumn;
    tvNotMatchesDescription: TcxGridDBColumn;
    tvNotMatchesCustomerJobStatus: TcxGridDBColumn;
    tvNotMatchesStreet_Num: TcxGridDBColumn;
    tvNotMatchesStreet_Name: TcxGridDBColumn;
    tvNotMatchesLoginDate: TcxGridDBColumn;
    tvNotMatchesCabinetJobStage: TcxGridDBColumn;
    tvNotMatchesCurrentDate: TcxGridDBColumn;
    tvNotMatchesCurrentAmount: TcxGridDBColumn;
    tvNotMatchesCurrentLF: TcxGridDBColumn;
    tvNotMatchesPossibleMatches: TcxGridDBColumn;
    tvNotMatchesLinkedCount: TcxGridDBColumn;
    tvNotMatchesClosedReason: TcxGridDBColumn;
    tvNotMatchesClosedDetail: TcxGridDBColumn;
    tvNotMatchesClosedDate: TcxGridDBColumn;
    tvNotMatchesProjectType: TcxGridDBColumn;
    tvNotMatchesClosedComments: TcxGridDBColumn;
    tvNotMatchesPermitLinked: TcxGridDBColumn;
    tvNotMatchesMeetingCount: TcxGridDBColumn;
    pmJobInfo: TPopupMenu;
    ProductInputForm1: TMenuItem;
    PermitForm1: TMenuItem;
    pmPossible: TPopupMenu;
    ProductInputForm2: TMenuItem;
    PermitForm2: TMenuItem;
    pmNotPossible: TPopupMenu;
    ProductInputForm3: TMenuItem;
    PermitForm3: TMenuItem;
    cxStyleRepository1: TcxStyleRepository;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    styOrange: TcxStyle;
    btnLink: TcxButton;
    btnNotPossible: TcxButton;
    btnUnlink: TcxButton;
    N1: TMenuItem;
    UnexcludetheseJobs2: TMenuItem;
    JvCaptionPanel1: TJvCaptionPanel;
    dsLinked: TDataSource;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    Splitter3: TSplitter;

    grdLinked: TcxGrid;
    tvLinked: TcxGridDBTableView;
    lvLinked: TcxGridLevel;
    tvLinkedJobID: TcxGridDBColumn;
    tvLinkedJobNum: TcxGridDBColumn;
    tvLinkedPart: TcxGridDBColumn;
    tvLinkedContractorID: TcxGridDBColumn;
    tvLinkedContractor: TcxGridDBColumn;
    tvLinkedArchitectID: TcxGridDBColumn;
    tvLinkedArcitect: TcxGridDBColumn;
    tvLinkedDesignerID: TcxGridDBColumn;
    tvLinkedDesigner: TcxGridDBColumn;
    tvLinkedJob_Location: TcxGridDBColumn;
    tvLinkedAccountManagerID: TcxGridDBColumn;
    tvLinkedJobAcctManager: TcxGridDBColumn;
    tvLinkedJob_Name: TcxGridDBColumn;
    tvLinkedSales_Initial: TcxGridDBColumn;
    tvLinkedPermitID: TcxGridDBColumn;
    tvLinkedBidDate: TcxGridDBColumn;
    tvLinkedBidAmount: TcxGridDBColumn;
    tvLinkedBidLF: TcxGridDBColumn;
    tvLinkedSoldDate: TcxGridDBColumn;
    tvLinkedSoldAmount: TcxGridDBColumn;
    tvLinkedSoldLF: TcxGridDBColumn;
    tvLinkedFinalizedDate: TcxGridDBColumn;
    tvLinkedFinalizedAmount: TcxGridDBColumn;
    tvLinkedGrossFinalizedAmount: TcxGridDBColumn;
    tvLinkedGrossFinalizedLF: TcxGridDBColumn;
    tvLinkedDescription: TcxGridDBColumn;
    tvLinkedCustomerJobStatus: TcxGridDBColumn;
    tvLinkedStreet_Num: TcxGridDBColumn;
    tvLinkedStreet_Name: TcxGridDBColumn;
    tvLinkedLoginDate: TcxGridDBColumn;
    tvLinkedCabinetJobStage: TcxGridDBColumn;
    tvLinkedCurrentDate: TcxGridDBColumn;
    tvLinkedCurrentAmount: TcxGridDBColumn;
    tvLinkedCurrentLF: TcxGridDBColumn;
    tvLinkedPossibleMatches: TcxGridDBColumn;
    tvLinkedLinkedCount: TcxGridDBColumn;
    tvLinkedClosedReason: TcxGridDBColumn;
    tvLinkedClosedDetail: TcxGridDBColumn;
    tvLinkedClosedDate: TcxGridDBColumn;
    tvLinkedProjectType: TcxGridDBColumn;
    tvLinkedClosedComments: TcxGridDBColumn;
    tvLinkedPermitLinked: TcxGridDBColumn;
    tvLinkedMeetingCount: TcxGridDBColumn;

    pmLinked: TPopupMenu;
    N2: TMenuItem;
    UnlinkJob1: TMenuItem;
    ProductInputForm4: TMenuItem;
    PermitForm4: TMenuItem;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    Separator1: TToolButton;
    Timer1: TTimer;
    tvJobInfoLinkedDate: TcxGridDBColumn;
    tvJobInfoLinkedBy: TcxGridDBColumn;
    tvLinkedLinkedBy: TcxGridDBColumn;
    tvLinkedLinkedDate: TcxGridDBColumn;
    qryNotDups: TFDQuery;
    qryJobInfo: TFDQuery;
    qryLinked: TFDQuery;
    cmdUnLinkJob: TFDCommand;
    cmdUnExclude: TFDCommand;
    cmdExclude: TFDCommand;
    cmdLinkJobs: TFDCommand;
    qryPossibleDups: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure tvJobInfoEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobInfoCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMatchesLoginDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMatchesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure pmJobInfoPopup(Sender: TObject);
    procedure pmPossiblePopup(Sender: TObject);
    procedure pmNotPossiblePopup(Sender: TObject);
    procedure ProductInputForm1Click(Sender: TObject);
    procedure ProductInputForm2Click(Sender: TObject);
    procedure ProductInputForm3Click(Sender: TObject);
    procedure PermitForm1Click(Sender: TObject);
    procedure PermitForm2Click(Sender: TObject);
    procedure PermitForm3Click(Sender: TObject);
    procedure UnexcludetheseJobs2Click(Sender: TObject);
    procedure UnlinkJob1Click(Sender: TObject);
    procedure pmLinkedPopup(Sender: TObject);
    procedure tvNotMatchesCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvLinkedCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvMatchesCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvJobInfoCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnUnlinkClick(Sender: TObject);
    procedure ProductInputForm4Click(Sender: TObject);
    procedure PermitForm4Click(Sender: TObject);
    procedure btnLinkClick(Sender: TObject);
    procedure btnNotPossibleClick(Sender: TObject);
    procedure tvJobInfoCabinetJobStageStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobInfoColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvLinkedColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvMatchesColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvNotMatchesColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
  private
    FJobID: integer;
    FStreetNumber, FCity, FStreetInitial, FUserID: String;
    FActiveView : String;
    procedure SetJobID(const Value: integer);
    procedure SetStreetNumber(const Value: string);
    procedure SetCity(const Value: string);
    procedure SetStreetIitial(const Value: string);
    procedure GetDupsAndNotDups;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property StreetNumber: string read FStreetNumber write SetStreetNumber;
    property City: string read FCity write SetCity;
    property StreetInitial: string read FStreetInitial write SetStreetIitial;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPossibleJobDuplicates: TfrmPossibleJobDuplicates;

implementation

{$R *.dfm}

uses udmAccountManager, ufrmProductLines, ufrmPermitMaintenance, uGridOperations;

{ TfrmPossibleJobDuplicates }

procedure TfrmPossibleJobDuplicates.btnLinkClick(Sender: TObject);
var
  i, RecordID, iLinkJobID: Integer;
begin
  if tvMatches.Controller.SelectedRecordCount = 0 then
  begin
    MessageDlg('Please Select at least 1 Job record to Link.', mtError, [mbOK], 0);
    exit;
  end;

  if (MessageDlg('Are you sure you want to link these Jobs?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

  Screen.Cursor := crHourGlass;

  for i := 0 to tvMatches.Controller.SelectedRecordCount - 1 do
  begin
    RecordID:= tvMatches.Controller.SelectedRecords[i].RecordIndex;
    iLinkJobID := StrTointDef(VarToStr(tvMatches.DataController.GetValue(RecordID, tvMatchesJobID.Index)),0);

    cmdLinkJobs.ParamByName('JobID').Value := FJobID;
    cmdLinkJobs.ParamByName('LinkJobID').Value := iLinkJobID;
    cmdLinkJobs.ParamByName('UserID').Value := FUserID;
    cmdLinkJobs.Execute;
  end;

  GetDupsAndNotDups;

  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.btnNotPossibleClick(Sender: TObject);
var
  i, j, RecordID, iLinkJobID, iJobID: Integer;
begin
  if tvMatches.Controller.SelectedRecordCount = 0 then
  begin
    MessageDlg('Please Select at least 1 Job record to Exclude.', mtError, [mbOK], 0);
    exit;
  end;

  if (MessageDlg('Are you sure you want to mark these Jobs as not Dups?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

  Screen.Cursor := crHourGlass;

  for i := 0 to tvMatches.Controller.SelectedRecordCount - 1 do
  begin
    RecordID:= tvMatches.Controller.SelectedRecords[i].RecordIndex;
    iLinkJobID := StrTointDef(VarToStr(tvMatches.DataController.GetValue(RecordID, tvMatchesJobID.Index)),0);

    cmdExclude.ParamByName('JobID').Value := FJobID;
    cmdExclude.ParamByName('LinkJobID').Value := iLinkJobID;
    cmdExclude.Execute;
  end;

//  GetDupsAndNotDups;
//  for i := 0 to tvNotMatches.DataController.FilteredRecordCount - 1 do
//  begin
//    iLinkJobID := StrTointDef(VarToStr(tvNotMatches.DataController.DisplayTexts[tvNotMatches.DataController.FilteredRecordIndex[j], 0]),0);
//    for j := 0 to tvLinked.DataController.FilteredRecordCount - 1 do
//    begin
//      iJobID := StrTointDef(VarToStr(tvLinked.DataController.DisplayTexts[tvLinked.DataController.FilteredRecordIndex[j], 0]),0);
//      cmdExclude.Parameters.ParamByName('JobID').Value := iJobID;
//      cmdExclude.Parameters.ParamByName('LinkJobID').Value := iLinkJobID;
//      cmdExclude.Execute;
//    end;
//  end;
//  GetDupsAndNotDups;
//
//  for i := 0 to tvLinked.DataController.FilteredRecordCount - 1 do
//  begin
//    iLinkJobID := StrTointDef(VarToStr(tvLinked.DataController.DisplayTexts[tvLinked.DataController.FilteredRecordIndex[j], 0]),0);
//    for j := 0 to tvNotMatches.DataController.FilteredRecordCount - 1 do
//    begin
//      iJobID := StrTointDef(VarToStr(tvNotMatches.DataController.DisplayTexts[tvNotMatches.DataController.FilteredRecordIndex[j], 0]),0);
//      cmdExclude.Parameters.ParamByName('JobID').Value := iJobID;
//      cmdExclude.Parameters.ParamByName('LinkJobID').Value := iLinkJobID;
//      cmdExclude.Execute;
//    end;
//  end;

  GetDupsAndNotDups;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.btnUnlinkClick(Sender: TObject);
var
  i, RecordID, iLinkJobID: Integer;
begin
  if FActiveView = 'tvNotMatches' then
  begin
    if tvNotMatches.Controller.SelectedRecordCount = 0 then
    begin
      MessageDlg('Please Select at least 1 Job put back to Possible', mtError, [mbOK], 0);
      exit;
    end;

    if (MessageDlg('Are you sure you want to mark these Jobs as not Dups?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

    Screen.Cursor := crHourGlass;

    for i := 0 to tvNotMatches.Controller.SelectedRecordCount - 1 do
    begin
      RecordID:= tvNotMatches.Controller.SelectedRecords[i].RecordIndex;
      iLinkJobID := StrTointDef(VarToStr(tvNotMatches.DataController.GetValue(RecordID, tvNotMatchesJobID.Index)),0);

      cmdUnExclude.ParamByName('JobID').Value := FJobID;
      cmdUnExclude.ParamByName('LinkJobID').Value := iLinkJobID;
      cmdUnExclude.Execute;
    end;
  end;

  if FActiveView = 'tvLinked' then
  begin
    if tvLinked.Controller.SelectedRecordCount = 0 then
    begin
      MessageDlg('Please Select at least 1 Job record to UnLink.', mtError, [mbOK], 0);
      exit;
    end;

    if (MessageDlg('Are you sure you want to link these Jobs?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

    Screen.Cursor := crHourGlass;

    for i := 0 to tvLinked.Controller.SelectedRecordCount - 1 do
    begin
      RecordID:= tvLinked.Controller.SelectedRecords[i].RecordIndex;
      iLinkJobID := StrTointDef(VarToStr(tvLinked.DataController.GetValue(RecordID, tvLinkedJobID.Index)),0);

      cmdUnLinkJob.ParamByName('JobID').Value := iLinkJobID;
      cmdUnLinkJob.Execute;
    end;
  end;

  GetDupsAndNotDups;
  FActiveView := '';
//  btnUnlink.Enabled := Length(FActiveView) > 0;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.FormShow(Sender: TObject);
begin
//  btnUnlink.Enabled := Length(FActiveView) > 0;
//  with tvMatches.DataController.Filter do
//  begin
//    try
//      BeginUpdate;
//      Active := False;
//      Root.Clear;
//      Root.BoolOperatorKind := fboAND;
//      Root.AddItem(tvMatchesStreet_Name, foLike, FStreetInitial+'%', FStreetInitial+'%');
//      Active := True;
//    finally
//      EndUpdate;
//    end;
//  end;

  SaveGridtoRegistry(tvJobInfo);
  SaveGridtoRegistry(tvLinked);
  SaveGridtoRegistry(tvMatches);
  SaveGridtoRegistry(tvNotMatches);

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  GetDupsAndNotDups;
end;

procedure TfrmPossibleJobDuplicates.GetDupsAndNotDups;
begin
  qryPossibleDups.Close;
  qryPossibleDups.ParamByName('JobID').Value := FJobID;
  qryPossibleDups.ParamByName('City').Value := FCity;
  qryPossibleDups.ParamByName('StreetNumber').Value := FStreetNumber;
  qryPossibleDups.ParamByName('StreetInitial').Value := FStreetInitial;
  qryPossibleDups.Open;

  qryLinked.Close;
  qryLinked.ParamByName('JobID').Value := FJobID;
  qryLinked.Open;

  qryNotDups.Close;
  qryNotDups.ParamByName('JobID').Value := FJobID;
  qryNotDups.Open;
end;

procedure TfrmPossibleJobDuplicates.PermitForm1Click(Sender: TObject);
var
  iRecordID: integer;
  frmPermitMaint : TfrmPermitMaint;
  iPermitID: Integer;
begin
  if tvJobInfo.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvJobInfo.Controller.SelectedRecords[0].RecordIndex;
  iPermitID := StrToIntDef(VarToStr(tvJobInfo.DataController.GetValue(iRecordID, tvJobInfoPermitID.Index)),0);

  Screen.Cursor := crSQLWait;
  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvJobInfo.DataController.GetValue(iRecordID, tvJobInfoContractor.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvJobInfo.DataController.GetValue(iRecordID, tvJobInfoContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvJobInfo.DataController.GetValue(iRecordID, tvJobInfoPermitID.Index)), 0);
    frmPermitMaint.UserID := FUserID;
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.PermitForm2Click(Sender: TObject);
var
  iRecordID: integer;
  frmPermitMaint : TfrmPermitMaint;
  iPermitID: Integer;
begin
  inherited;
  if tvMatches.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
  iPermitID := StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesPermitID.Index)),0);

  Screen.Cursor := crSQLWait;
  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesContractor.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesPermitID.Index)), 0);
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.PermitForm3Click(Sender: TObject);
var
  iRecordID: integer;
  frmPermitMaint : TfrmPermitMaint;
  iPermitID: Integer;
begin
  inherited;
  if tvNotMatches.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvNotMatches.Controller.SelectedRecords[0].RecordIndex;
  iPermitID := StrToIntDef(VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesPermitID.Index)),0);

  Screen.Cursor := crSQLWait;
  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesContractor.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesPermitID.Index)), 0);
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.PermitForm4Click(Sender: TObject);
var
  iRecordID: integer;
  frmPermitMaint : TfrmPermitMaint;
  iPermitID: Integer;
begin
  inherited;
  if tvLinked.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvLinked.Controller.SelectedRecords[0].RecordIndex;
  iPermitID := StrToIntDef(VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedPermitID.Index)),0);

  Screen.Cursor := crSQLWait;
  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedContractor.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedPermitID.Index)), 0);
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.pmJobInfoPopup(Sender: TObject);
var
  iRecordID: integer;
  sPermitID: String;
begin
  inherited;
  if tvJobInfo.Controller.SelectedRecordCount < 1 then
  begin
    PermitForm1.Enabled := False;
    exit;
  end;

  iRecordID := tvJobInfo.Controller.SelectedRecords[0].RecordIndex;
  sPermitID := VarToStr(tvJobInfo.DataController.GetValue(iRecordID, tvJobInfoPermitID.Index));

  PermitForm1.Enabled := (Length(sPermitID) > 0) and (sPermitID <> '0');
end;

procedure TfrmPossibleJobDuplicates.pmLinkedPopup(Sender: TObject);
var
  iRecordID: integer;
  sPermitID: String;
begin
  inherited;
  if tvLinked.Controller.SelectedRecordCount < 1 then
  begin
    PermitForm4.Enabled := False;
    exit;
  end;

  iRecordID := tvLinked.Controller.SelectedRecords[0].RecordIndex;
  sPermitID := VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedPermitID.Index));

  PermitForm4.Enabled := (Length(sPermitID) > 0) and (sPermitID <> '0');
end;

procedure TfrmPossibleJobDuplicates.pmNotPossiblePopup(Sender: TObject);
var
  iRecordID: integer;
  sPermitID: String;
begin
  inherited;
  if tvNotMatches.Controller.SelectedRecordCount < 1 then
  begin
    PermitForm3.Enabled := False;
    exit;
  end;

  iRecordID := tvNotMatches.Controller.SelectedRecords[0].RecordIndex;
  sPermitID := VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesPermitID.Index));

  PermitForm3.Enabled := (Length(sPermitID) > 0) and (sPermitID <> '0');
end;

procedure TfrmPossibleJobDuplicates.pmPossiblePopup(Sender: TObject);
var
  iRecordID: integer;
  sPermitID: String;
begin
  inherited;
  if tvMatches.Controller.SelectedRecordCount < 1 then
  begin
    PermitForm2.Enabled := False;
    exit;
  end;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
  sPermitID := VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesPermitID.Index));

  PermitForm2.Enabled := (Length(sPermitID) > 0) and (sPermitID <> '0');
end;

procedure TfrmPossibleJobDuplicates.ProductInputForm1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmProductLines : TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvJobInfo.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobInfo.DataController.GetValue(iRecordID, tvJobInfoJobID.Index));
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.Show;
  finally
//    frmProductLines.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.ProductInputForm2Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmProductLines : TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesJobID.Index));
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.Show;
  finally
//    frmProductLines.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.ProductInputForm3Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmProductLines : TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvNotMatches.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesJobID.Index));
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.Show;
  finally
//    frmProductLines.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.ProductInputForm4Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmProductLines : TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvLinked.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedJobID.Index));
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.Show;
  finally
//    frmProductLines.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.SetCity(const Value: string);
begin
  FCity := Value;
end;

procedure TfrmPossibleJobDuplicates.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmPossibleJobDuplicates.SetStreetIitial(const Value: string);
begin
  FStreetInitial := Value;
end;

procedure TfrmPossibleJobDuplicates.SetStreetNumber(const Value: string);
begin
  FStreetNumber := Value;
end;

procedure TfrmPossibleJobDuplicates.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmPossibleJobDuplicates.tvJobInfoCabinetJobStageStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'03') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'04') or
       ContainsText(VarToStr(ARecord.Values[AItem.Index]),'05') or
        ContainsText(VarToStr(ARecord.Values[AItem.Index]),'06') or
         ContainsText(VarToStr(ARecord.Values[AItem.Index]),'07') or
          ContainsText(VarToStr(ARecord.Values[AItem.Index]),'08') then
    aStyle := dmAccountManager.styGreen;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'09') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'10') or
       ContainsText(VarToStr(ARecord.Values[AItem.Index]),'11') then
    aStyle := dmAccountManager.styRed;
end;

procedure TfrmPossibleJobDuplicates.tvJobInfoCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  FActiveView := (Sender AS TcxCustomGridTableView).Name;
//  btnUnlink.Enabled := False;
  btnRefreshGrid.GridLink := grdJobInfo;
  btnResetGrid.GridLink := grdJobInfo;
end;

procedure TfrmPossibleJobDuplicates.tvJobInfoColumnPosChanged(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
var
  I: Integer;
begin
  for I := 0 to tvJobInfo.ColumnCount - 1 do
  begin
    tvMatches.Columns[i].Visible := tvJobInfo.Columns[i].Visible;
    tvLinked.Columns[i].Visible := tvJobInfo.Columns[i].Visible;
    tvNotMatches.Columns[i].Visible := tvJobInfo.Columns[i].Visible;
  end;
end;

procedure TfrmPossibleJobDuplicates.tvJobInfoCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  aStyle := dmAccountManager.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmAccountManager.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmAccountManager.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmAccountManager.styYellow;
end;

procedure TfrmPossibleJobDuplicates.tvJobInfoEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPossibleJobDuplicates.tvLinkedCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  FActiveView := (Sender AS TcxCustomGridTableView).Name;
//  btnUnlink.Enabled := True;
  btnRefreshGrid.GridLink := grdLinked;
  btnResetGrid.GridLink := grdLinked;
end;

procedure TfrmPossibleJobDuplicates.tvLinkedColumnPosChanged(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
var
  I: Integer;
begin
  for I := 0 to tvLinked.ColumnCount - 1 do
  begin
    tvMatches.Columns[i].Visible := tvLinked.Columns[i].Visible;
    tvJobInfo.Columns[i].Visible := tvLinked.Columns[i].Visible;
    tvNotMatches.Columns[i].Visible := tvLinked.Columns[i].Visible;
  end;
end;

procedure TfrmPossibleJobDuplicates.tvMatchesCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  FActiveView := (Sender AS TcxCustomGridTableView).Name;
//  btnUnlink.Enabled := False;
  btnRefreshGrid.GridLink := grdMatches;
  btnResetGrid.GridLink := grdMatches;
end;

procedure TfrmPossibleJobDuplicates.tvMatchesColumnPosChanged(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
var
  I: Integer;
begin
  for I := 0 to tvMatches.ColumnCount - 1 do
  begin
    tvLinked.Columns[i].Visible := tvMatches.Columns[i].Visible;
    tvJobInfo.Columns[i].Visible := tvMatches.Columns[i].Visible;
    tvNotMatches.Columns[i].Visible := tvMatches.Columns[i].Visible;
  end;
end;

procedure TfrmPossibleJobDuplicates.tvMatchesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPossibleJobDuplicates.tvMatchesLoginDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Days: integer;
begin
  if qryJobInfo.FieldByName('LoginDate').IsNull then exit;
  if Length(VarToStr(ARecord.Values[AItem.Index])) = 0 then exit;

  Days := DaysBetween(qryJobInfo.FieldByName('LoginDate').AsDateTime, ARecord.Values[AItem.Index]);
  if ABS(Days) > (365 * 2) then AStyle := dmAccountManager.styRed;
end;

procedure TfrmPossibleJobDuplicates.tvNotMatchesCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  FActiveView := (Sender AS TcxCustomGridTableView).Name;
//  btnUnlink.Enabled := True;
  btnRefreshGrid.GridLink := grdNotMatches;
  btnResetGrid.GridLink := grdNotMatches;
end;

procedure TfrmPossibleJobDuplicates.tvNotMatchesColumnPosChanged(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
var
  I: Integer;
begin
  for I := 0 to tvNotMatches.ColumnCount - 1 do
  begin
    tvLinked.Columns[i].Visible := tvNotMatches.Columns[i].Visible;
    tvJobInfo.Columns[i].Visible := tvNotMatches.Columns[i].Visible;
    tvMatches.Columns[i].Visible := tvNotMatches.Columns[i].Visible;
  end;
end;

procedure TfrmPossibleJobDuplicates.UnexcludetheseJobs2Click(Sender: TObject);
var
  i, RecordID, iLinkJobID: Integer;
begin
  if tvNotMatches.Controller.SelectedRecordCount = 0 then
  begin
    MessageDlg('Please Select at least 1 Job record to Exclude.', mtError, [mbOK], 0);
    exit;
  end;

  if (MessageDlg('Are you sure you want to mark these Jobs as not Dups?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

  Screen.Cursor := crHourGlass;

  for i := 0 to tvNotMatches.Controller.SelectedRecordCount - 1 do
  begin
    RecordID:= tvNotMatches.Controller.SelectedRecords[i].RecordIndex;
    iLinkJobID := StrTointDef(VarToStr(tvNotMatches.DataController.GetValue(RecordID, tvNotMatchesJobID.Index)),0);

    cmdUnExclude.ParamByName('JobID').Value := FJobID;
    cmdUnExclude.ParamByName('LinkJobID').Value := iLinkJobID;
    cmdUnExclude.Execute;
  end;

  GetDupsAndNotDups;

  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobDuplicates.UnlinkJob1Click(Sender: TObject);
var
  i, RecordID, iLinkJobID: Integer;
begin
  if tvLinked.Controller.SelectedRecordCount = 0 then
  begin
    MessageDlg('Please Select at least 1 Job record to UnLink.', mtError, [mbOK], 0);
    exit;
  end;

  if (MessageDlg('Are you sure you want to link these Jobs?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

  Screen.Cursor := crHourGlass;

  for i := 0 to tvLinked.Controller.SelectedRecordCount - 1 do
  begin
    RecordID:= tvLinked.Controller.SelectedRecords[i].RecordIndex;
    iLinkJobID := StrTointDef(VarToStr(tvLinked.DataController.GetValue(RecordID, tvLinkedJobID.Index)),0);

    cmdUnLinkJob.ParamByName('JobID').Value := iLinkJobID;
    cmdUnLinkJob.Execute;
  end;

  GetDupsAndNotDups;

  Screen.Cursor := crDefault;
end;

end.

