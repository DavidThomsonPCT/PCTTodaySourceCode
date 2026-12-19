unit ufrmLotSelectionVersions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxButtonEdit, System.UITypes, cxEditRepositoryItems,
  PCTRefreshButton, cxDropDownEdit, System.Actions, Vcl.ActnList, PCTResetGrid,
  cxVariants, cxDataUtils, cxContainer, cxDBEdit, cxLabel, cxCheckBox,
  Vcl.Menus, Vcl.StdCtrls, cxButtons;

type
  TfrmLotSelectionVersions = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnNewVersion: TToolButton;
    tvVersions: TcxGridDBTableView;
    lvVersions: TcxGridLevel;
    grdVersions: TcxGrid;
    dsVersions: TDataSource;
    datNewVersion: TFDQuery;
    datFinalVersion: TFDQuery;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    ToolButton2: TToolButton;
    qryVersions: TFDQuery;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtBuilder: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtJobName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    btnRefresh: TPCTRefreshButton;
    tvVersionsJobID: TcxGridDBColumn;
    tvVersionsProposalRevsionStatusDate: TcxGridDBColumn;
    tvVersionsComments: TcxGridDBColumn;
    tvVersionsFinalVersionDate: TcxGridDBColumn;
    tvVersionsFinalVersionBy: TcxGridDBColumn;
    tvVersionsLoginDate: TcxGridDBColumn;
    tvVersionsLoginBy: TcxGridDBColumn;
    tvVersionsProjectOptions: TcxGridDBColumn;
    tvVersionsLotOptions: TcxGridDBColumn;
    tvVersionsCurrentAmount: TcxGridDBColumn;
    tvVersionsVersionID: TcxGridDBColumn;
    tvVersionsVersionNumber: TcxGridDBColumn;
    tvVersionsProposalRevisionStatus: TcxGridDBColumn;
    tvVersionsVersionStatusID: TcxGridDBColumn;
    tvVersionsMeetingRequiredBox: TcxGridDBColumn;
    cxEditRepository1: TcxEditRepository;
    btnFinalYes: TcxEditRepositoryButtonItem;
    btnFinalNo: TcxEditRepositoryButtonItem;
    tvVersionsFinalize: TcxGridDBColumn;
    tvVersionsFinalized: TcxGridDBColumn;
    qryRevisionStatus: TFDQuery;
    btnOptionsMenu: TcxButton;
    pmPORequest: TPopupMenu;
    PORequest1: TMenuItem;
    lvHistory: TcxGridLevel;
    tvHistory: TcxGridDBTableView;
    qryHistory: TFDQuery;
    dsHistory: TDataSource;
    tvHistoryVersionID: TcxGridDBColumn;
    tvHistoryVersionNumber: TcxGridDBColumn;
    tvHistoryProposalRevisionStatus: TcxGridDBColumn;
    tvHistoryProposalRevisionStatusDate: TcxGridDBColumn;
    tvHistoryComments: TcxGridDBColumn;
    btnBuyerCancelled: TcxButton;
    updBuyerCancelled: TFDCommand;
    datChangeLog: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure tvVersionsDblClick(Sender: TObject);
    procedure tvVersionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewVersionClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure tvVersionsProposalRevisionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvVersionsFinalizeGetProperties(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure btnOptionsMenuClick(Sender: TObject);
    procedure PORequest1Click(Sender: TObject);
    procedure btnBuyerCancelledClick(Sender: TObject);
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure qryVersionsAfterOpen(DataSet: TDataSet);
    procedure qryHistoryAfterOpen(DataSet: TDataSet);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    FRetailVersion: boolean;
    FVersionID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmLotSelectionVersions: TfrmLotSelectionVersions;

implementation

{$R *.dfm}

uses udmOptionsSelector, ufrmOptionsSelectorDEF, ufrmPrintCustomerCopy,
  ufrmPrintPORequest;

procedure TfrmLotSelectionVersions.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled :=
    ((FUserID = 'Paul') or (FUserID = 'AustinP') or (FUserID = 'AndrewB') or (FUserID = 'JakeS') or (FUserID = 'DavidT'));

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryVersions.Close;
  qryVersions.ParamByName('JobID').AsInteger := FJobID;
  qryVersions.Open();

  qryHistory.Close;
  qryHistory.ParamByName('JobID').AsInteger := FJobID;
  qryHistory.Open();
end;

procedure TfrmLotSelectionVersions.PORequest1Click(Sender: TObject);
var
  frmPrintPORequest: TfrmPrintPORequest;
  iRecordID : integer;
  sJobID, sVersionID: String;
begin
  inherited;
  if tvVersions.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvVersions.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsJobID.Index));
  sVersionID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsVersionID.Index));

  Screen.Cursor := crHourGlass;
  frmPrintPORequest := TfrmPrintPORequest.Create(self);
  try
    frmPrintPORequest.JobID := StrToIntDef(sJobID,0);
    frmPrintPORequest.VersionID := StrToIntDef(sVersionID,0);
    frmPrintPORequest.ShowModal;
  finally
    frmPrintPORequest.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLotSelectionVersions.qryHistoryAfterOpen(DataSet: TDataSet);
begin
  tvHistory.DataController.Groups.FullExpand
end;

procedure TfrmLotSelectionVersions.qryVersionsAfterOpen(DataSet: TDataSet);
begin
  qryRevisionStatus.Close;
  qryRevisionStatus.ParamByName('JobID').AsInteger := FJobID;
  qryRevisionStatus.Open();

  btnNewVersion.Enabled :=
    (qryRevisionStatus.RecordCount = 0) or
    ((qryRevisionStatus.FieldByName('VersionCount').AsInteger = qryRevisionStatus.FieldByName('CancelledCount').AsInteger) or
     (qryRevisionStatus.FieldByName('VersionCount').AsInteger = qryRevisionStatus.FieldByName('NeverApprovedCount').AsInteger));

  btnBuyerCancelled.Enabled := (qryRevisionStatus.RecordCount > 0) and
    ((qryRevisionStatus.FieldByName('VersionCount').AsInteger = qryRevisionStatus.FieldByName('CancelledCount').AsInteger) or
     (qryRevisionStatus.FieldByName('CustomerApprovedCount').AsInteger = 0));

  qryRevisionStatus.Close;
end;

procedure TfrmLotSelectionVersions.btnAdminClick(Sender: TObject);
begin
  btnRefresh.Click;
end;

procedure TfrmLotSelectionVersions.btnBuyerCancelledClick(Sender: TObject);
begin
  updBuyerCancelled.ParamByName('JobID').AsInteger := FJobID;
  updBuyerCancelled.Execute();

  qryVersions.Close;
  qryVersions.ParamByName('JobID').AsInteger := FJobID;
  qryVersions.Open();

  qryHistory.Close;
  qryHistory.ParamByName('JobID').AsInteger := FJobID;
  qryHistory.Open();
end;

procedure TfrmLotSelectionVersions.btnNewVersionClick(Sender: TObject);
var
  frmOptionsSelectorDEF : TfrmOptionsSelectorDEF;
//  FVersionID : integer;
begin
  inherited;

  datNewVersion.Close;
  datNewVersion.ParamByName('JobID').AsInteger := FJobID;
  datNewVersion.ParamByName('UserID').AsString := FUserID;
  datNewVersion.Open();
  FVersionID  := datNewVersion.FieldByName('VersionID').AsInteger;

  frmOptionsSelectorDEF := TfrmOptionsSelectorDEF.Create(self);
  try
    frmOptionsSelectorDEF.JobID := FJobID;
    frmOptionsSelectorDEF.VersionID := FVersionID;
    frmOptionsSelectorDEF.UserID := FUserID;
    frmOptionsSelectorDEF.RetailVersion := qryJobInfo.FieldByName('MeetingRequiredBox').AsBoolean;
    frmOptionsSelectorDEF.ShowModal;
  finally
    frmOptionsSelectorDEF.Release;

    qryVersions.Close;
    qryVersions.ParamByName('JobID').AsInteger := FJobID;
    qryVersions.Open();

    qryHistory.Close;
    qryHistory.ParamByName('JobID').AsInteger := FJobID;
    qryHistory.Open();

    datChangeLog.Close;
    datChangeLog.Open();
    datChangeLog.Insert;
    datCHangeLog.Post;

    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLotSelectionVersions.btnOptionsMenuClick(Sender: TObject);
var
  frmPrintCustomerCopy: TfrmPrintCustomerCopy;
  sJobID, sVersionID: String;
  iRecordID: integer;
begin
  if tvVersions.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvVersions.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsJobID.Index));
  sVersionID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsVersionID.Index));

  frmPrintCustomerCopy := TfrmPrintCustomerCopy.Create(self);
  try
    frmPrintCustomerCopy.JobID :=  StrToIntDef(sJobID,0);;
    frmPrintCustomerCopy.VersionID := StrToIntDef(sVersionID,0);
    frmPrintCustomerCopy.ShowModal;
  finally
    frmPrintCustomerCopy.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLotSelectionVersions.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('VersionID').AsInteger := FVersionID;
  DataSet.FieldByName('StatusID').AsInteger := 1;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('Comments').AsString := 'New Version Created';
end;

procedure TfrmLotSelectionVersions.tvHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmLotSelectionVersions.tvVersionsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sVersionID, sVersionStatus: String;
  frmOptionsSelectorDEF: TfrmOptionsSelectorDEF;
  bMeetingRequired: boolean;
begin
  inherited;
  if tvVersions.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvVersions.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsJobID.Index));
  sVersionID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsVersionID.Index));
  sVersionStatus := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsProposalRevisionStatus.Index));
  bMeetingRequired :=  (VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsMeetingRequiredBox.Index)) = 'True');

  frmOptionsSelectorDEF := TfrmOptionsSelectorDEF.Create(self);
  try
    frmOptionsSelectorDEF.JobID := StrToIntDef(sJobID,0);
    frmOptionsSelectorDEF.VersionID := StrToIntDef(sVersionID,0);
    frmOptionsSelectorDEF.UserID := FUserID;
    frmOptionsSelectorDEF.RetailVersion := bMeetingRequired; // FRetailVersion;
    frmOptionsSelectorDEF.ShowModal;
  finally
    frmOptionsSelectorDEF.Release;

    qryVersions.Close;
    qryVersions.ParamByName('JobID').AsInteger := FJobID;
    qryVersions.Open();

    qryHistory.Close;
    qryHistory.ParamByName('JobID').AsInteger := FJobID;
    qryHistory.Open();

    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLotSelectionVersions.tvVersionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvVersionsFinalize then AAllow := True;
end;

procedure TfrmLotSelectionVersions.tvVersionsFinalizeGetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if VarToStr(ARecord.Values[tvVersionsFinalized.Index]) = 'No' then
    AProperties := btnFinalYes.Properties
  else
    AProperties := btnFinalNo.Properties;
end;

procedure TfrmLotSelectionVersions.tvVersionsProposalRevisionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if VarToStr(ARecord.Values[AItem.Index]) = 'Active' then AStyle := dmOptionsSelector .styActive;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Submitted' then AStyle := dmOptionsSelector.stySubmitted;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Customer Approved' then AStyle := dmOptionsSelector.styCustomerApproved;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Builder Approved' then AStyle := dmOptionsSelector.styBuilderApproved;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Cancelled' then AStyle := dmOptionsSelector.styCancelled;
end;

end.
