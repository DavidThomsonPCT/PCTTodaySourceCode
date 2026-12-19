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
  System.UITypes, dxPScxExtDBEditorLnks, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxUIAClasses, dxPSLbxLnk;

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
    pnlCustomerService: TJvCaptionPanel;
    Label2: TLabel;
    edClosedByCS: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edCSComplete: TcxDBComboBox;
    cxLabel7: TcxLabel;
    edCSMissingItems: TcxDBTextEdit;
    memCSMissingComments: TcxDBMemo;
    edLoggedInByCS: TcxDBTextEdit;
    edLoggedInDateCS: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    edCScommit: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel21: TcxLabel;
    memCSMissingReasons: TcxDBMemo;
    cxLabel22: TcxLabel;
    edCSBin: TcxDBTextEdit;
    cxLabel29: TcxLabel;
    edEngineered: TcxDBDateEdit;
    cxLabel30: TcxLabel;
    edManufactured: TcxDBDateEdit;
    cxLabel31: TcxLabel;
    edFinished: TcxDBDateEdit;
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
    memPartsComment: TcxDBMemo;
    cxLabel38: TcxLabel;
    tvPartsMfgNotes: TcxGridDBColumn;
    tvPartsFinishNotes: TcxGridDBColumn;
    tvPartsMfgDate: TcxGridDBColumn;
    tvPartsFinishDate: TcxGridDBColumn;
    tvPartsQADate: TcxGridDBColumn;
    cxLabel34: TcxLabel;
    cbDepartment: TcxDBComboBox;
    cxLabel35: TcxLabel;
    cbProcess: TcxDBComboBox;
    edWOReceived: TcxDBDateEdit;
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
    memwocomments: TcxDBMemo;
    cxLabel3: TcxLabel;
    procedure FormShow(Sender: TObject);
    procedure edMfgCompletePropertiesCloseUp(Sender: TObject);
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
    procedure edWoReceivedMFGPropertiesEditValueChanged(Sender: TObject);
    procedure edWOReceivedPropertiesEditValueChanged(Sender: TObject);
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
uses udmScorecard, uGasBinder;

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
  edFinished.Enabled := btnAdmin.Down;
  edManufactured.Enabled := btnAdmin.Down;
  edEngineered.Enabled := btnAdmin.Down;
  edWOReceived.Enabled := btnAdmin.Down;
  edClosedByCS.Enabled := btnAdmin.Down;
  cbDepartment.Enabled := btnAdmin.Down;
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
       DataSet.FieldByName('mfg_completedate').IsNull then
  begin
    MessageDlg('Please enter the Actual Complete Date.', mtError, [mbOK], 0);
    abort;
  end;

  if not(DataSet.FieldByName('mfg_completedate').IsNull) and
          (Length(DataSet.FieldByName('mfg_complete').AsString) = 0) then
  begin
    MessageDlg('Please enter Yes/No for 100% Complete.', mtError, [mbOK], 0);
    Abort;
  end;

  if (ContainsText(DataSet.FieldByName('mfg_complete').AsString,'Yes')) then
    DataSet.FieldByName('mfg_percent').AsFloat := 1;

  if (ContainsText(DataSet.FieldByName('mfg_complete').AsString,'No')) then
    DataSet.FieldByName('mfg_percent').AsFloat := 0;

  if not(DataSet.FieldByName('mfg_completedate').IsNull) then
  begin
    DataSet.FieldByName('Stage_3_Complete_DT').AsDateTime := Now;
    DataSet.FieldByName('Stage_3_CompleteBy').AsString := gasBinder.UserID;
  end;
end;

procedure TfrmWorkOrderForm.edCSCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edCSComplete.Text = 'No' then
  begin
    edCSMissingItems.Enabled     := True;
    memCSMissingComments.Enabled := True;
    memCSMissingReasons.Enabled  := True;
    edCSBin.Enabled              := True;
    cbDepartment.Enabled         := True;
    cbProcess.Enabled            := True;
  end;

  if ContainsText(edCSComplete.Text,'Yes') then
  begin
    edClosedByCS.Enabled         := True;
    edCSBin.Enabled              := True;
    Toolbar1.SetFocus;
  end;

  if edLoggedInDateCS.Text = '' then edLoggedInDateCS.Text  := DateToStr(Now);
  if edLoggedInByCS.Text = '' then edLoggedInByCS.Text      := gasBinder.UserID;
end;

procedure TfrmWorkOrderForm.edMfgCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;


procedure TfrmWorkOrderForm.edWoReceivedMFGPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmWorkOrderForm.edWOReceivedPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if edLoggedInDateCS.Text = '' then edLoggedInDateCS.Text  := DateToStr(Now);
  if edLoggedInByCS.Text = '' then edLoggedInByCS.Text      := gasBinder.UserID;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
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
  if edFinished.Text <> '' then edFinished.Enabled := False;
  if edManufactured.Text <> '' then edManufactured.Enabled := False;
  if edEngineered.Text <> '' then edEngineered.Enabled := False;
  if edWOReceived.Text <> '' then edWOReceived.Enabled := False;
  if edCSComplete.Text <> '' then edClosedByCS.Enabled := True;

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
end;

procedure TfrmWorkOrderForm.GetParts(const aWONum: String);
begin
  datParts.Close;
  datParts.Parameters.ParamByName('WONum').Value := aWONum;
  datParts.Open;
end;

procedure TfrmWorkOrderForm.GetWorkOrder(const aWONum: String);
begin
  datWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('WONum').Value := aWONum;
  datWorkOrder.Open;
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
  if edEngineered.Text <> '' then AAllow := False;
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
