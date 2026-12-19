unit ufrmWorkOrderForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics,cxMemo, cxDBEdit, cxDropDownEdit, cxLabel, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxCalendar, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxDBLookupComboBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, PCTPrint, uHandleQuotes, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  Data.Win.ADODB, System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  System.UITypes, cxLookupEdit, cxDBLookupEdit, dxPSPrVwAdv, dxPSPrVwRibbon,
  cxCurrencyEdit;

type
  TfrmWorkOrderForm = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    Label5: TLabel;
    edContractor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    lblLFSizeFinal: TcxLabel;
    edLFSizeFinal: TcxDBTextEdit;
    edCommittedInstall: TcxDBDateEdit;
    nlPartsInfo: TJvCaptionPanel;
    grdParts: TcxGrid;
    tvParts: TcxGridDBTableView;
    tvPartsID: TcxGridDBColumn;
    tvPartsJobID: TcxGridDBColumn;
    tvPartsjobnum: TcxGridDBColumn;
    tvPartspart: TcxGridDBColumn;
    tvPartswonum: TcxGridDBColumn;
    tvPartsQuantity: TcxGridDBColumn;
    tvPartsCategory: TcxGridDBColumn;
    tvPartsParts: TcxGridDBColumn;
    tvPartsInstructions: TcxGridDBColumn;
    tvPartsWood_Type: TcxGridDBColumn;
    tvPartsFinish_Type: TcxGridDBColumn;
    tvPartsFinish_Color: TcxGridDBColumn;
    tvPartsType: TcxGridDBColumn;
    tvPartsCommitDate: TcxGridDBColumn;
    tvPartsLoggedInBy: TcxGridDBColumn;
    tvPartsLoggedInDate: TcxGridDBColumn;
    lvParts: TcxGridLevel;
    tvPartsMfgNotes: TcxGridDBColumn;
    tvPartsFinishNotes: TcxGridDBColumn;
    tvPartsMfgDate: TcxGridDBColumn;
    tvPartsFinishDate: TcxGridDBColumn;
    tvPartsQADate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    tvPartsglKeyField: TcxGridDBColumn;
    cbHighlight: TcxDBCheckBox;
    edConstructionType: TcxDBTextEdit;
    Label6: TLabel;
    Label7: TLabel;
    edPunchDelComp: TcxDBDateEdit;
    Label8: TLabel;
    edPunchInstComp: TcxDBDateEdit;
    stCommittedInstall: TStaticText;
    qryAllowScoreForm: TADOQuery;
    qryWoodType: TADOQuery;
    dsWoodType: TDataSource;
    dsFinishType: TDataSource;
    qryFinishType: TADOQuery;
    qryFinishColor: TADOQuery;
    dsFinishColor: TDataSource;
    dsCategory: TDataSource;
    qryCategory: TADOQuery;
    cmd: TADOCommand;
    imgList: TImageList;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datWorkOrder: TADODataSet;
    dsWorkOrder: TDataSource;
    datParts: TADODataSet;
    dsParts: TDataSource;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    cmdUpdateWorkOrder: TADOCommand;
    tvPartswoComments: TcxGridDBColumn;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TToolButton;
    ToolButton3: TToolButton;
    btnWoScore: TToolButton;
    lbWONum: TLabel;
    pnlWorkorder: TJvCaptionPanel;
    lblLoggedInBy: TLabel;
    lblLoggedInDate: TLabel;
    lblReasonForMissing: TcxLabel;
    lblReceived: TcxLabel;
    lblEngineered: TcxLabel;
    lblManufactured: TcxLabel;
    lblFinished: TcxLabel;
    lblComDelivery: TcxLabel;
    lblCompleted: TcxLabel;
    lblComInstall: TcxLabel;
    lblDelivered: TcxLabel;
    lblInstalled: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel13: TcxLabel;
    cxLabel6: TcxLabel;
    lblPerComplete: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel12: TcxLabel;
    qryClass: TADODataSet;
    dsClass: TDataSource;
    lbStatus: TLabel;
    edCommittedDelivery: TcxDBDateEdit;
    edTargetShop: TcxDBDateEdit;
    edDelCommit: TcxDBDateEdit;
    edInstCommit: TcxDBDateEdit;
    cbMfgComplete: TcxDBComboBox;
    edWoReceived: TcxDBDateEdit;
    edwoEngineered: TcxDBDateEdit;
    edwoManufactured: TcxDBDateEdit;
    edWOFinished: TcxDBDateEdit;
    edMfgCompletedate: TcxDBDateEdit;
    edWODelivered: TcxDBDateEdit;
    edWoInstalled: TcxDBDateEdit;
    cblClass: TcxDBLookupComboBox;
    edtwoBinNum: TcxDBTextEdit;
    memMfgMissingReasons: TcxDBMemo;
    memComments: TcxDBMemo;
    cbMissingDept: TcxDBComboBox;
    cbMissingProcess: TcxDBComboBox;
    edCSLoggedInDate: TcxDBDateEdit;
    edtCSLoggedInBy: TcxDBTextEdit;
    tvPartsCompletedDate: TcxGridDBColumn;
    tvPartsCompletedQty: TcxGridDBColumn;
    tvPartsLocationCode: TcxGridDBColumn;
    updwobinnum: TADOCommand;
    procedure FormShow(Sender: TObject);
    procedure edCSCompletePropertiesCloseUp(Sender: TObject);
    procedure tvPartsMfgNeededPropertiesEditValueChanged(Sender: TObject);
    procedure tvPartsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvPartsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvPartsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPartsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnAdminClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String ;
    procedure btnPrintClick(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datPartsNewRecord(DataSet: TDataSet);
    procedure datPartsBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datWorkOrderBeforePost(DataSet: TDataSet);
  private
    FWONum: String;
    FJobID: integer;
    FJobNum: integer;
    FPart: String;
    procedure SetWONum(const Value: String);
    function IsAdmin(const aUserID: String): boolean;
    procedure SetJobID(const Value: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetWorkOrder(const aWONum: String);
    procedure GetParts(const aWONum: String);
    procedure GetLookups;
    { Private declarations }
  public
    { Public declarations }
    property WONum: String read FWONum write SetWONum;
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmWorkOrderForm: TfrmWorkOrderForm;

implementation
uses udmMfgQuantities, uGasBinder;

{$R *.dfm}

procedure TfrmWorkOrderForm.acCancelExecute(Sender: TObject);
begin
  inherited;
  datWorkOrder.Cancel;
  datParts.Cancel;
end;

procedure TfrmWorkOrderForm.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
  if datParts.State in [dsEdit, dsInsert] then datParts.Post;
  cmdUpdateWorkOrder.Parameters.ParamByName('WONum').Value := FWONum;
  cmdUpdateWorkOrder.Execute;
end;

procedure TfrmWorkOrderForm.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datWorkOrder.Active and (datWorkOrder.State in [dsInsert, dsEdit])) or
    (datParts.Active and (datParts.State in [dsInsert, dsEdit]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWorkOrderForm.btnAdminClick(Sender: TObject);
begin
  inherited;
  //unlock all fields
  edWOFinished.Enabled := btnAdmin.Down;
  edwoManufactured.Enabled := btnAdmin.Down;
  edwoEngineered.Enabled := btnAdmin.Down;
  edWOReceived.Enabled := btnAdmin.Down;
  cbMfgComplete.Enabled := btnAdmin.Down;
  cbMissingDept.Enabled := btnAdmin.Down;
end;

procedure TfrmWorkOrderForm.btnPrintClick(Sender: TObject);
begin
  inherited;
  edCommittedInstall.Visible := False;
  stCommittedInstall.Caption := edCommittedInstall.Text;
  stCommittedInstall.Visible := True;

  dxComponentPrinter1.Print(True, nil, nil);

  edCommittedInstall.Visible := True;
  stCommittedInstall.Caption := edCommittedInstall.Text;
  stCommittedInstall.Visible := False;
end;

procedure TfrmWorkOrderForm.datPartsBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('Category').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Category'' field for the Part Information.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Finish_Type').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Finish Type'' field for the Part Information.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmWorkOrderForm.datPartsNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsString := IntToStr(FJobID);
  DataSet.FieldByName('JobNum').AsString := IntToStr(FJobNum);
  DataSet.FieldByName('Part').AsString := FPart;
  DataSet.FieldByName('wonum').AsString := FWONum;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
end;

procedure TfrmWorkOrderForm.datWorkOrderBeforePost(DataSet: TDataSet);
begin
  if (ContainsText(DataSet.FieldByName('mfg_complete').AsString,'Yes')) and
       DataSet.FieldByName('mfg_complete').IsNull then
  begin
    MessageDlg('Please enter the Complete Date.', mtError, [mbOK], 0);
    abort;
  end;

  if not(DataSet.FieldByName('woCompleteDate').IsNull) and
          (Length(DataSet.FieldByName('mfg_complete').AsString) = 0) then
  begin
    MessageDlg('Please enter Yes/No for 100% Complete.', mtError, [mbOK], 0);
    Abort;
  end;

  if (ContainsText(DataSet.FieldByName('mfg_complete').AsString,'Yes')) then
    DataSet.FieldByName('mfg_percent').AsFloat := 1
  else
  if (ContainsText(DataSet.FieldByName('mfg_complete').AsString,'No')) then
    DataSet.FieldByName('mfg_percent').AsFloat := 0;

  if not(DataSet.FieldByName('woCompleteDate').IsNull) then
  begin
    DataSet.FieldByName('Stage_3_Complete_DT').AsDateTime := Now;
    DataSet.FieldByName('Stage_3_CompleteBy').AsString := gasBinder.UserID;
  end;
end;

procedure TfrmWorkOrderForm.edCSCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if cbMfgComplete.Text = 'No' then
  begin
    cbMissingDept.Enabled := True;
    cbMissingProcess.Enabled := True;
  end;
end;

procedure TfrmWorkOrderForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datWorkOrder.State in [dsEdit, dsInsert]) or (datParts.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Post;
      if (datParts.State in [dsEdit, dsInsert]) then datParts.Post;
    end
    else
    begin
      datWorkOrder.Cancel;
      datParts.Cancel;
    end;
  end;
end;

procedure TfrmWorkOrderForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with tvParts.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    addItem(nil,tvPartsCategory, foNotEqual, 'Instructions', 'Instructions');
    Active := True;
  end;

  lbWONum.Caption := 'WO#:'+FWONum;
  GetJobInfo(FJobID);
  GetWorkOrder(FWONum);
  GetParts(FWONum);
  GetLookups;

  //lock down fields if not blank
  if edwoFinished.Text <> '' then edwoFinished.Enabled := False;
  if edwoManufactured.Text <> '' then edwoManufactured.Enabled := False;
  if edwoEngineered.Text <> '' then edwoEngineered.Enabled := False;
  if edWOReceived.Text <> '' then edWOReceived.Enabled := False;
  if cbMfgComplete.Text <> '' then cbMfgComplete.Enabled := True;

  //New Golden Key Method
  btnAdmin.Enabled := ISAdmin(gasbinder.UserID);
end;

procedure TfrmWorkOrderForm.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;
  FJobNum := qryJobInfo.FieldByName('JobNum').AsInteger;
  FPart := qryJobInfo.FieldByName('Part').AsString;
end;

procedure TfrmWorkOrderForm.GetLookups;
begin
  qryWoodType.Close;
  qryWoodType.Parameters.ParamByName('JobNum').Value := FJobNum;
  qryWoodType.Open;

  qryFinishType.Close;
  qryFinishType.Open;

  qryFinishColor.Close;
  qryFinishColor.Parameters.ParamByName('JobNum').Value := FJobNum;
  qryFinishColor.Open;

  qryCategory.Close;
  qryCategory.Open;

  qryClass.Close;
  qryClass.Open;
end;

procedure TfrmWorkOrderForm.GetParts(const aWONum: String);
begin
  datParts.Close;
  datParts.Parameters.ParamByName('WONum').Value := aWONum;
  datParts.Open;
end;

procedure TfrmWorkOrderForm.GetWorkOrder(const aWONum: String);
begin
  updwobinnum.Parameters.ParamByName('WONum').Value := aWONum;
  updwobinnum.Execute;

  datWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('WONum').Value := aWONum;
  datWorkOrder.Open;

  if datWorkOrder.FieldByName('wobinnum').AsString = 'Completed' then
    lbStatus.Caption := 'Status'
  else
    lbStatus.Caption := 'Bin #';
end;

function TfrmWorkOrderForm.IsAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowScoreForm.Close;
  qryAllowScoreForm.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowScoreForm.Open;
  if qryAllowScoreForm.RecordCount = 1 then
  begin
    if qryAllowScoreForm.FieldByName('AllowScoreForm').AsBoolean then
      Result := True;
  end;
  qryAllowScoreForm.Close;
end;

procedure TfrmWorkOrderForm.tvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmWorkOrderForm.tvPartsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmWorkOrderForm.tvPartsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if edwoEngineered.Text <> '' then AAllow := False;
  if ((AItem =  tvPartsMfgNotes) or (AItem = tvPartsFinishNotes)) then AAllow := True;
  if ((AItem =  tvPartsMfgDate) or
       (AItem = tvPartsFinishDate) or
        (AItem = tvPartsQADate) or
          (AItem = tvPartsglKeyField)) then AAllow := False;

  if btnAdmin.Down then AAllow := True;
end;

procedure TfrmWorkOrderForm.tvPartsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmWorkOrderForm.tvPartsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP)  then Abort;
end;

procedure TfrmWorkOrderForm.tvPartsMfgNeededPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
end;

procedure TfrmWorkOrderForm.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmWorkOrderForm.SetWONum(const Value: String);
begin
  FWONum := Value;
end;

function TfrmWorkOrderForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
