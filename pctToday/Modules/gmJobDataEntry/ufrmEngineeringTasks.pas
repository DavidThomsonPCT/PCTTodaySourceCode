unit ufrmEngineeringTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore,
  cxGraphics, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxMaskEdit,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls, cxCheckBox, cxDBEdit,
  cxMemo, cxDropDownEdit, cxTextEdit, cxContainer, cxLabel, ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ADODB, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, ComCtrls, ToolWin, DBClient, Provider,
  ActnList, Midaslib, RecError, Grids, DBGrids, cxCurrencyEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations;

type
  TfrmEngineeringTasks = class(TForm)
    qryPartsTasks: TADODataSet;
    dsPartsTasks: TDataSource;
    qryEngineeringParts: TADODataSet;
    dsEngineeringParts: TDataSource;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    pnlMain: TPanel;
    pnlBasicJobInfo: TJvCaptionPanel;
    lblJobNum: TcxLabel;
    edJobNum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    pnlEngineeringParts: TJvCaptionPanel;
    datTasksQty: TADODataSet;
    dspTasksQty: TDataSetProvider;
    cdsTasksQty: TClientDataSet;
    dsTasksQty: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    datPartsQty: TADODataSet;
    dspPartsQty: TDataSetProvider;
    cdsPartsQty: TClientDataSet;
    dsPartsQty: TDataSource;
    qryHoursCompleted: TADODataSet;
    cmdUpdatePCJobData: TADOCommand;
    qryJobData: TADODataSet;
    dsJobData: TDataSource;
    grdPartsQty: TcxGrid;
    tvPartsQty: TcxGridDBTableView;
    tvPartsQtyPartsQtyID: TcxGridDBColumn;
    tvPartsQtyJobID: TcxGridDBColumn;
    tvPartsQtyPartID: TcxGridDBColumn;
    tvPartsQtyTotalPartQty: TcxGridDBColumn;
    tvPartsQtyComments: TcxGridDBColumn;
    lvPartsQty: TcxGridLevel;
    qryTasksQty: TADODataSet;
    dsqryTasksQty: TDataSource;
    lvTasks: TcxGridLevel;
    tvTasks: TcxGridDBTableView;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksPartID: TcxGridDBColumn;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksTotalTaskQty: TcxGridDBColumn;
    tvTasksRemainingTaskQty: TcxGridDBColumn;
    tvTasksPercentComplete: TcxGridDBColumn;
    tvTasksPart: TcxGridDBColumn;
    tvTasksPartType: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksWorkStation: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksWorkCell: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksTotalBaselineHours: TcxGridDBColumn;
    tvTasksCompletedTaskQty: TcxGridDBColumn;
    datPartsQtyPartsQtyID: TAutoIncField;
    datPartsQtyJobID: TIntegerField;
    datPartsQtyPartID: TIntegerField;
    datPartsQtyTotalPartQty: TFloatField;
    datPartsQtyComments: TMemoField;
    cmdCreateManufJobQuantities: TADOCommand;
    datPartsQtyPartTypeID: TIntegerField;
    Label1: TLabel;
    cbHasPreOrderMaterials: TcxDBCheckBox;
    datPCJobData: TADODataSet;
    dspPCJobData: TDataSetProvider;
    cdsPCJobData: TClientDataSet;
    dsPCJobData: TDataSource;
    cmdCreateMTO: TADOCommand;
    conMPCS: TADOConnection;
    btnEmail: TButton;
    spSendSQLEmail: TADOStoredProc;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cdsTasksQtyNewRecord(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure cdsPartsQtyNewRecord(DataSet: TDataSet);
    procedure cdsJobDataReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure tvPartsQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTasksTotalBaselineHoursGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvPartsQtyTotalPartQtyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvPartsQtyColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvPartsQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvPartsQtyEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure cdsPCJobDataAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure btnEmailClick(Sender: TObject);
    procedure cbHasPreOrderMaterialsClick(Sender: TObject);
  private
    FJobID: Integer;
    FPartID: Integer;
    HasTasks: boolean;

    { Private declarations }
    function AddHrs(AText: string): string;
    procedure GetLongLeadData(var aLongLeadMaterial, aLongLeadComments: String);
    function HoursHaveBeenCompleted(const sJobID: integer): boolean;
    procedure GetLookupData();
    procedure GetJobData(const aJobID: integer);
    procedure GetPartsTasks(const aPartID: integer);
    procedure GetPartsQty(const aJobID: integer);
    procedure GetTasksQty(const aJobID: integer);
    procedure SetJobID(const Value: Integer);
    procedure UpdateTasks;
    procedure AddTasksQty;
    procedure SendSQLEmail();
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
  end;

var
  frmEngineeringTasks: TfrmEngineeringTasks;

implementation

uses udmJobDataEntry, ugasBinder;

{$R *.dfm}
const
  REVIEW_PARTID = 5;
  REVIEW_LABORID = 443;

procedure TfrmEngineeringTasks.acCancelExecute(Sender: TObject);
begin
  // inherited;
  if cdsPartsQty.State in [dsEdit, dsInsert] then cdsPartsQty.Post;
  cdsPartsQty.CancelUpdates;

  if cdsTasksQty.State in [dsEdit, dsInsert] then cdsTasksQty.Post;
  cdsTasksQty.CancelUpdates;

  if cdsPCJobData.State in [dsEdit, dsInsert] then cdsPCJobData.Post;
  cdsPCJobData.CancelUpdates;
end;

procedure TfrmEngineeringTasks.acSaveExecute(Sender: TObject);
var
  sLongLeadMaterial, sLongLeadComments: string;
begin
  // inherited;
  Screen.Cursor := crSQLWait;
  try
    GetLongLeadData(sLongLeadMaterial, sLongLeadComments);

    if cdsPartsQty.State in [dsEdit, dsInsert] then cdsPartsQty.Post;
    if cdsPartsQty.ChangeCount > 0 then cdsPartsQty.ApplyUpdates(0);
    cdsPartsQty.Refresh;

    if cdsPCJobData.State in [dsEdit, dsInsert] then cdsPCJobData.Post;
    if cdsPCJobData.ChangeCount > 0 then cdsPCJobData.ApplyUpdates(0);
    cdsPCJobData.Refresh;

    cmdUpdatePCJobData.CommandText :=
        'UPDATE PCJobData '+
        ' SET LongLeadMaterial = '+sLongLeadMaterial +
          ' ,LongLeadComments = '+QuotedStr(sLongLeadComments) +
        ' WHERE ID = '+IntToStr(FJobID);
    cmdUpdatePCJobData.Execute;

    UpdateTasks;

    qryTasksQty.Close;
    qryTasksQty.Parameters.ParamByName('JobID').Value := FJobID;
    qryTasksQty.Open;

    // Create 'Dummy' Manuf_Job_Quantities record
    cmdCreateManufJobQuantities.Parameters.ParamByName('JobID').Value := FJobID;
    cmdCreateManufJobQuantities.Execute;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmEngineeringTasks.AddHrs(AText: string): string;
begin
  Result := '';
  if AText <> '' then
    Result := Format('%2.2f',[StrToFloatDef(AText,0)]) + ' Hrs'
end;

procedure TfrmEngineeringTasks.AddTasksQty;
begin
  Screen.Cursor := crSQLWait;
  cdsPartsQty.First;
  while not cdsPartsQty.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.Parameters.ParamByName('PartID').Value := cdsPartsQty.FieldByName('PartID').AsString;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
        if cdsTasksQty.Locate('PartID;Task_ID',VarArrayOf([qryPartsTasks.FieldByName('PartID').AsInteger,qryPartsTasks.FieldByName('LaborID').AsInteger]),[]) then
        begin
          cdsTasksQty.Edit;
          cdsTasksQty.FieldByName('TotalQty').AsInteger := cdsPartsQty.FieldByName('TotalPartQty').AsInteger;
          cdsTasksQty.Post;
        end
        else
        begin
          cdsTasksQty.Insert;
          cdsTasksQty.FieldByName('PartID').AsInteger  := qryPartsTasks.FieldByName('PartID').AsInteger;
          cdsTasksQty.FieldByName('Task_ID').AsInteger := qryPartsTasks.FieldByName('LaborID').AsInteger;
          cdsTasksQty.FieldByName('TotalQty').AsInteger := cdsPartsQty.FieldByName('TotalPartQty').AsInteger;
          cdsTasksQty.Post;
        end;
      qryPartsTasks.Next;
    end;
    cdsPartsQty.Next;
  end;
  cdsPartsQty.First;
  qryPartsTasks.Close;
  Screen.Cursor := crDefault;
end;

procedure TfrmEngineeringTasks.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  // inherited;
  if (cdsPartsQty.Active) or (cdsTasksQty.Active) or (cdsPCJobData.Active)then
  begin
    acCancel.Enabled :=
      ((cdsPartsQty.ChangeCount > 0) or (cdsPartsQty.State in [dsEdit, dsInsert])) or
      ((cdsTasksQty.ChangeCount > 0) or (cdsTasksQty.State in [dsEdit, dsInsert])) or
      ((cdsPCJobData.ChangeCount  > 0) or (cdsPCJobData.State  in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsPartsQty.ChangeCount > 0) or (cdsPartsQty.State in [dsEdit, dsInsert])) or
      ((cdsTasksQty.ChangeCount > 0) or (cdsTasksQty.State in [dsEdit, dsInsert])) or
      ((cdsPCJobData.ChangeCount  > 0) or (cdsPCJobData.State  in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmEngineeringTasks.btnEmailClick(Sender: TObject);
begin
  SendSQLEmail;
end;

procedure TfrmEngineeringTasks.cbHasPreOrderMaterialsClick(Sender: TObject);
begin
  btnEmail.Enabled := cbHasPreOrderMaterials.Checked;
end;

procedure TfrmEngineeringTasks.cdsJobDataReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  // inherited;
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TfrmEngineeringTasks.cdsPartsQtyNewRecord(DataSet: TDataSet);
begin
  // inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmEngineeringTasks.cdsPCJobDataAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  // inherited;
  if cdsPCJobData.FieldByName('HasPreOrderMaterials').AsBoolean then
  begin
    cmdCreateMTO.Parameters.ParamByName('JobID').Value := FJobID;
    cmdCreateMTO.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
    cmdCreateMTO.Execute;
  end;
end;

procedure TfrmEngineeringTasks.cdsTasksQtyNewRecord(DataSet: TDataSet);
begin
  // inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmEngineeringTasks.FormCreate(Sender: TObject);
begin
//  AppLog.Msg := 'ENTER FormCreate';
//  FormRev := '0.2w';
//  inherited;
//  AppLog.Msg  := 'EXIT FormCreate';
end;

procedure TfrmEngineeringTasks.FormShow(Sender: TObject);
var
  HoursCompleted: boolean;
begin
  // inherited;
  HoursCompleted := HoursHaveBeenCompleted(FJobID);

  pnlBasicJobInfo.Enabled := Not(HoursCompleted);

  GetLookupData();
  GetJobData(FJobID);
  GetPartsQty(FJobID);
  GetTasksQty(FJobID);

  btnEmail.Enabled := cbHasPreOrderMaterials.Checked;
end;

procedure TfrmEngineeringTasks.GetJobData(const aJobID: integer);
begin
  qryJobData.Close;
  qryJobData.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobData.Open;

  cdsPCJobData.Close;
  datPCJobData.Parameters.ParamByName('ID').Value := FJobID;
  cdsPCJobData.Open;

end;

procedure TfrmEngineeringTasks.GetLongLeadData(var aLongLeadMaterial,
  aLongLeadComments: String);
begin
  if cdsPartsQty.Locate('PartID',REVIEW_PARTID,[]) then
  begin
    if cdsPartsQty.FieldByName('TotalPartQty').AsFloat > 0 then
      aLongLeadMaterial := '1'
    else
      aLongLeadMaterial := '0';

    aLongLeadComments := cdsPartsQty.FieldByName('Comments').AsString;
  end
  else
  begin
    aLongLeadMaterial := '0';
  end;
end;

procedure TfrmEngineeringTasks.GetLookupData;
begin
  qryEngineeringParts.Close;
  qryEngineeringParts.Open;

  qryPartsTasks.Close;
  qryPartsTasks.Open;
end;

procedure TfrmEngineeringTasks.GetPartsQty(const aJobID: integer);
begin
  cdsPartsQty.Close;
  datPartsQty.Parameters.ParamByName('JobID').Value := aJobID;
  cdsPartsQty.Open;

  HasTasks := cdsPartsQty.RecordCount <> 0;
end;

procedure TfrmEngineeringTasks.GetPartsTasks(const aPartID: integer);
begin
  qryPartsTasks.Close;
  qryPartsTasks.Parameters.ParamByName('PartID').Value := aPartID;
  qryPartsTasks.Open;
end;

procedure TfrmEngineeringTasks.GetTasksQty(const aJobID: integer);
begin
  cdsTasksQty.Close;
  cdsTasksQty.Open;

  qryTasksQty.Close;
  qryTasksQty.Parameters.ParamByName('JobID').Value := aJobID;
  qryTasksQty.Open;
end;

function TfrmEngineeringTasks.HoursHaveBeenCompleted(
  const sJobID: integer): boolean;
begin
  Result := false;
  qryHoursCompleted.Close;
  qryHoursCompleted.Parameters.ParamByName('JobID').Value := sJobID;
  qryHoursCompleted.Open;
  if qryHoursCompleted.RecordCount = 1 then
  begin
    Result := qryHoursCompleted.Fields[0].AsInteger = 1;
  end;
end;

procedure TfrmEngineeringTasks.SendSQLEmail();
var
  slBody, slAttachments: TStringList;
  sRecipients, sPath, sFileName, sSubject: String;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'Pre/Special Order Materials for Job#: '+qryJobData.FieldByName('JobNumPart').AsString;

  sRecipients := 'alanmcneil@precisioncabinets.com';
//  sRecipients := 'SQLDEV03@precisioncabinets.com';

  with slBody do
  begin
    Add('This Job# '+qryJobData.FieldByName('JobNumPart').AsString+' has Pre Order Materials <br>');
    Add('<br>');
    Add('====================================================================');
  end;

  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  try
    spSendSQLEmail.ExecProc;
    MessageDlg('Email Sent.', mtInformation, [mbOK], 0);
  except on E: Exception do
  end;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmEngineeringTasks.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmEngineeringTasks.tvPartsQtyColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  // inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmEngineeringTasks.tvPartsQtyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  I: integer;
begin
  // inherited;
    if (sender.Controller.FocusedRecordIndex = -1) then
      AAllow := True
    else
      if (sender.Controller.FocusedRecordIndex > -1) and ((AItem = tvPartsQtyTotalPartQty) OR (AItem = tvPartsQtyComments)) then
        AAllow := True
      else
        AAllow := False;
end;

procedure TfrmEngineeringTasks.tvPartsQtyEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  // inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmEngineeringTasks.tvPartsQtyKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  // inherited;
  if tvPartsQty.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmEngineeringTasks.tvPartsQtyTotalPartQtyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  iQty: Real;
begin
  // inherited;
  Error := False;
  with TcxCurrencyEdit(Sender).Properties, TcxCurrencyEdit(Sender) do
  begin
    if DisplayValue = '0' then
    begin
      if (MessageDlg('Are you sure you want 0 this Qty?', mtConfirmation, [mbYes,mbNo], 0) = mrNo) then
        DisplayValue := EditValue;
        PostMessage(Self.Handle, WM_SetFocus, 0,0);
    end;
  end;
end;

procedure TfrmEngineeringTasks.tvTasksTotalBaselineHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  // inherited;
  if AText <> '' then
    AText := AddHrs(AText);
end;

procedure TfrmEngineeringTasks.UpdateTasks;
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
begin
  // for each PartsQty, get PartsTasks,
  cdsTasksQty.Close;
  datTasksQty.Parameters.ParamByName('JobID').Value := cdsPartsQty.FieldByName('JobID').AsInteger;
  cdsTasksQty.Open;

  cdsPartsQty.First;
  while not cdsPartsQty.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.Parameters.ParamByName('PartID').Value := cdsPartsQty.FieldByName('PartID').AsInteger;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
      PartsQtyID := cdsPartsQty.FieldByName('PartsQtyID').AsInteger;
      JobID := cdsPartsQty.FieldByName('JobID').AsInteger;
      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
      PartID := cdsPartsQty.FieldByName('PartID').AsInteger;

      if cdsTasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
      begin
        cdsTasksQty.Edit;
        cdsTasksQty.FieldByName('TotalQty').AsFloat := cdsPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsTasksQty.Post;
      end
      else
      begin
        cdsTasksQty.Insert;
        cdsTasksQty.FieldByName('JobID').AsInteger := JobID;
        cdsTasksQty.FieldByName('TotalQty').AsFloat := cdsPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsTasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
        cdsTasksQty.FieldByName('PartID').AsInteger := PartID;
        cdsTasksQty.FieldByName('Task_ID').AsInteger := LaborID;
        cdsTasksQty.Post;
      end;
      qryPartsTasks.Next;
    end;
    cdsPartsQty.Next;
  end;
  if cdsTasksQty.State in [dsEdit, dsInsert] then cdsTasksQty.Post;
  if cdsTasksQty.ChangeCount > 0 then cdsTasksQty.ApplyUpdates(0);
end;

end.
