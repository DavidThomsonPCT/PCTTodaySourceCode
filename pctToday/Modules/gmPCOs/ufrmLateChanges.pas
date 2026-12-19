unit ufrmLateChanges;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDropDownEdit, cxCalendar,
  cxDBEdit, cxMaskEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxTextEdit, cxLabel, cxMemo, Vcl.StdCtrls, ShellAPI, Vcl.Menus,
  System.UITypes, cxCheckBox, System.StrUtils, JvExControls, JvLabel,
  JvDBControls;

type
  TfrmLateChanges = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel2: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtBuilderName: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    cbPCOID: TcxDBLookupComboBox;
    cxLabel3: TcxLabel;
    edtLotNum: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtPlan: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    edtLateChangeRequestDate: TcxDBDateEdit;
    edtLateChangeRequestBy: TcxDBTextEdit;
    mLateChangeComments: TcxDBMemo;
    cxLabel9: TcxLabel;
    datProductionData: TFDQuery;
    dsProductionData: TDataSource;
    cbLateChangeCategoryID: TcxDBLookupComboBox;
    qryLateChangeCategories: TFDQuery;
    dsLateChangeCategories: TDataSource;
    gbComplete: TGroupBox;
    cxLabel13: TcxLabel;
    edtLateChangeCompleteDate: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    edtLateChangeCompleteBy: TcxDBTextEdit;
    cxLabel19: TcxLabel;
    mLateChangeCompleteComments: TcxDBMemo;
    btnAdmin: TToolButton;
    qryPCONumbers: TFDQuery;
    dsPCONumbers: TDataSource;
    qryAllowAdmin: TFDQuery;
    btnProjectSetup: TButton;
    btnProjectPCOs: TButton;
    btnProjectFolderLink: TButton;
    btnJobFolderLink: TButton;
    MainMenu1: TMainMenu;
    Module1: TMenuItem;
    LateChangeCategories1: TMenuItem;
    cxLabel15: TcxLabel;
    edtFinalizedStage: TcxDBTextEdit;
    datDepartments: TFDQuery;
    dsDepartments: TDataSource;
    GroupBox3: TGroupBox;
    pnlCabinetDesign: TPanel;
    ckCabinetDesign: TcxDBCheckBox;
    ckCabinetDesignComplete: TcxDBCheckBox;
    mCabinetDesignComments: TcxDBMemo;
    cxLabel16: TcxLabel;
    edtCabinetDesignCompleteDate: TcxDBDateEdit;
    cxLabel17: TcxLabel;
    edtCabinetDesignCompleteBy: TcxDBTextEdit;
    pnlSelectionsProcessinf: TPanel;
    pnlOrderProcessing: TPanel;
    pnlSalesEngineering: TPanel;
    pnlManufacturing: TPanel;
    pnlShipping: TPanel;
    ckSelectionsProcessing: TcxDBCheckBox;
    ckSelectionsProcessingComplete: TcxDBCheckBox;
    mSelectionsProcessingComments: TcxDBMemo;
    cxLabel22: TcxLabel;
    edtSelectionsProcessingCompleteDate: TcxDBDateEdit;
    cxLabel23: TcxLabel;
    edtSelectionsProcessingCompleteBy: TcxDBTextEdit;
    ckOrderProcessing: TcxDBCheckBox;
    ckOrderProcessingComplete: TcxDBCheckBox;
    mOrderProcessingComments: TcxDBMemo;
    cxLabel24: TcxLabel;
    edtOrderProcessingCompleteDate: TcxDBDateEdit;
    cxLabel25: TcxLabel;
    edtOrderProcessingCompleteBy: TcxDBTextEdit;
    ckSalesEngineering: TcxDBCheckBox;
    ckSalesEngineeringComplete: TcxDBCheckBox;
    mSalesEngineeringCommenst: TcxDBMemo;
    cxLabel26: TcxLabel;
    edtSalesEngineeringCompleteDate: TcxDBDateEdit;
    cxLabel27: TcxLabel;
    edtSalesEngineeringCompleteBy: TcxDBTextEdit;
    ckManufacturing: TcxDBCheckBox;
    ckManufacturingComplete: TcxDBCheckBox;
    mManufacturingComments: TcxDBMemo;
    cxLabel28: TcxLabel;
    cxLabel29: TcxLabel;
    edtManufacturingCompleteDate: TcxDBDateEdit;
    edtManufacturingCompleteBy: TcxDBTextEdit;
    ckShipped: TcxDBCheckBox;
    ckShippedComplete: TcxDBCheckBox;
    mShippedComments: TcxDBMemo;
    cxLabel30: TcxLabel;
    edtShippedCompleteDate: TcxDBDateEdit;
    cxLabel31: TcxLabel;
    edtShippedCompleteBy: TcxDBTextEdit;
    cxLabel18: TcxLabel;
    cxLabel32: TcxLabel;
    cxLabel33: TcxLabel;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtLateChangeRequestDatePropertiesChange(Sender: TObject);
    procedure edtLateChangeCompleteDatePropertiesChange(Sender: TObject);
    procedure btnProjectSetupClick(Sender: TObject);
    procedure btnProjectPCOsClick(Sender: TObject);
    procedure btnProjectFolderLinkClick(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure LateChangeCategories1Click(Sender: TObject);
    procedure datDepartmentsNewRecord(DataSet: TDataSet);
    procedure ckSelectionsProcessingCompletePropertiesChange(Sender: TObject);
    procedure ckOrderProcessingCompletePropertiesChange(Sender: TObject);
    procedure ckSalesEngineeringCompletePropertiesChange(Sender: TObject);
    procedure ckManufacturingCompletePropertiesChange(Sender: TObject);
    procedure ckShippedCompletePropertiesChange(Sender: TObject);
    procedure datProductionDataAfterOpen(DataSet: TDataSet);
    procedure datProductionDataAfterPost(DataSet: TDataSet);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    FDoAffected: boolean;
    function AllowAdmin(const aUserID: String): boolean;
    procedure AffectedDepartments(const aStage: String);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmLateChanges: TfrmLateChanges;

implementation

{$R *.dfm}

uses udmPCOs, ufrmProjectPlansAmendments, ufrmProjectPCOs, ufrmLateChangeCategories;

procedure TfrmLateChanges.acCancelExecute(Sender: TObject);
begin
  datProductionData.Cancel;
  datDepartments.Cancel;
end;

procedure TfrmLateChanges.acSaveExecute(Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then datProductionData.Post;
  if datDepartments.State in dsEditModes then datDepartments.Post;
end;

procedure TfrmLateChanges.AffectedDepartments(const aStage: String);
begin
  if not(datDepartments.State in dsEditModes) then datDepartments.Edit;
  if ContainsText(aStage,'1 - Unreleased') then
  begin
     datDepartments.FieldByName('Selections').AsBoolean := True;
     datDepartments.FieldByName('OrderProcessing').AsBoolean := True;
  end
  else
  if ContainsText(aStage,'2 - Released') then
  begin
     datDepartments.FieldByName('Selections').AsBoolean := True;
     datDepartments.FieldByName('CabinetDesign').AsBoolean := True;
     datDepartments.FieldByName('OrderProcessing').AsBoolean := True;
  end
  else
  if ContainsText(aStage,'3 - Selections Complete') then
  begin
     datDepartments.FieldByName('Selections').AsBoolean := True;
     datDepartments.FieldByName('CabinetDesign').AsBoolean := True;
     datDepartments.FieldByName('SelectionsProcessing').AsBoolean := True;
     datDepartments.FieldByName('OrderProcessing').AsBoolean := True;
  end
  else
  if ContainsText(aStage,'4 - Order Processing') then
  begin
     datDepartments.FieldByName('Selections').AsBoolean := True;
     datDepartments.FieldByName('CabinetDesign').AsBoolean := True;
     datDepartments.FieldByName('SelectionsProcessing').AsBoolean := True;
     datDepartments.FieldByName('OrderProcessing').AsBoolean := True;
  end
  else
  if ContainsText(aStage,'5 - Green Folder Complete') then
  begin
     datDepartments.FieldByName('Selections').AsBoolean := True;
     datDepartments.FieldByName('CabinetDesign').AsBoolean := True;
     datDepartments.FieldByName('SelectionsProcessing').AsBoolean := True;
     datDepartments.FieldByName('OrderProcessing').AsBoolean := True;
     datDepartments.FieldByName('SalesEngineering').AsBoolean := True;
  end
  else
  if ContainsText(aStage,'6 - Manufacturing') then
  begin
     datDepartments.FieldByName('Selections').AsBoolean := True;
     datDepartments.FieldByName('CabinetDesign').AsBoolean := True;
     datDepartments.FieldByName('SelectionsProcessing').AsBoolean := True;
     datDepartments.FieldByName('OrderProcessing').AsBoolean := True;
     datDepartments.FieldByName('SalesEngineering').AsBoolean := True;
     datDepartments.FieldByName('Manufacturing').AsBoolean := True;
  end
  else
  if ContainsText(aStage,'7 - Shipped') then
  begin
     datDepartments.FieldByName('Selections').AsBoolean := True;
     datDepartments.FieldByName('CabinetDesign').AsBoolean := True;
     datDepartments.FieldByName('SelectionsProcessing').AsBoolean := True;
     datDepartments.FieldByName('OrderProcessing').AsBoolean := True;
     datDepartments.FieldByName('SalesEngineering').AsBoolean := True;
     datDepartments.FieldByName('Manufacturing').AsBoolean := True;
     datDepartments.FieldByName('Shipped').AsBoolean := True;
  end;
end;

procedure TfrmLateChanges.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductionData.Active and (datProductionData.State in dsEditModes)) or
    (datDepartments.Active and (datDepartments.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmLateChanges.AllowAdmin(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowAdmin.Close;
  qryAllowAdmin.ParamByName('UserID').AsString := aUserID;
  qryAllowAdmin.Open;
  if qryAllowAdmin.RecordCount = 1 then
  begin
    Result := qryAllowAdmin.FieldByName('AllowLotSales').AsBoolean;
  end;
  qryAllowAdmin.Close;
end;

procedure TfrmLateChanges.btnAdminClick(Sender: TObject);
begin
  cbPCOID.Enabled := btnAdmin.Down;
end;

procedure TfrmLateChanges.btnJobFolderLinkClick(Sender: TObject);
begin
  if Length(qryJobInfo.FieldByName('JobFolderLink').AsString) = 0 then
    MessageDlg('No Job Folder Link', mtError, [mbOK],0)
  else
    ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmLateChanges.btnProjectFolderLinkClick(Sender: TObject);
begin
  if Length(qryJobInfo.FieldByName('ProjectFolderLink').AsString) = 0 then
    MessageDlg('No Project Folder Link', mtError, [mbOK],0)
  else
    ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('ProjectFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmLateChanges.btnProjectPCOsClick(Sender: TObject);
var
  frmProjectPCOs : TfrmProjectPCOs;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  frmProjectPCOs := TfrmProjectPCOs.Create(self);
  try
    frmProjectPCOs.ProjectID := qryJobInfo.FieldByName('ProjectID').AsInteger;
    frmProjectPCOs.UserID := FUserID;
    frmProjectPCOs.ShowModal;
  finally
    frmProjectPCOs.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLateChanges.btnProjectSetupClick(Sender: TObject);
var
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;
begin
  frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
  try
    frmProjectPlansAmendments.ProjectID := qryJobInfo.FieldByName('ProjectID').AsInteger;
    frmProjectPlansAmendments.UserID := FUserID;
    frmProjectPlansAmendments.ShowModal;
  finally
    frmProjectPlansAmendments.Close;
  end;
end;

procedure TfrmLateChanges.ckManufacturingCompletePropertiesChange(
  Sender: TObject);
begin
  if datDepartments.State in dsEditModes then
  begin
    if VarToStr(TcxDBCheckBox(Sender).EditingValue) = 'True' then
    begin
      edtManufacturingCompleteBy.Text := FUserID;
      edtManufacturingCompleteDate.Date := Now;
    end
    else
    begin
      edtManufacturingCompleteBy.Clear;
      edtManufacturingCompleteDate.Clear;
    end;
  end;
end;

procedure TfrmLateChanges.ckOrderProcessingCompletePropertiesChange(
  Sender: TObject);
begin
  if datDepartments.State in dsEditModes then
  begin
    if VarToStr(TcxDBCheckBox(Sender).EditingValue) = 'True' then
    begin
      edtOrderProcessingCompleteBy.Text := FUserID;
      edtOrderProcessingCompleteDate.Date := Now;
    end
    else
    begin
      edtOrderProcessingCompleteBy.Clear;
      edtOrderProcessingCompleteDate.Clear;
    end;
  end;
end;

procedure TfrmLateChanges.ckSalesEngineeringCompletePropertiesChange(
  Sender: TObject);
begin
  if datDepartments.State in dsEditModes then
  begin
    if VarToStr(TcxDBCheckBox(Sender).EditingValue) = 'True' then
    begin
      edtSalesEngineeringCompleteBy.Text := FUserID;
      edtSalesEngineeringCompleteDate.Date := Now;
    end
    else
    begin
      edtSalesEngineeringCompleteBy.Clear;
      edtSalesEngineeringCompleteDate.Clear;
    end;
  end;
end;

procedure TfrmLateChanges.ckSelectionsProcessingCompletePropertiesChange(
  Sender: TObject);
begin
  if datDepartments.State in dsEditModes then
  begin
    if VarToStr(TcxDBCheckBox(Sender).EditingValue) = 'True' then
    begin
      edtSelectionsProcessingCompleteBy.Text := FUserID;
      edtSelectionsProcessingCompleteDate.Date := Now;
    end
    else
    begin
      edtSelectionsProcessingCompleteBy.Clear;
      edtSelectionsProcessingCompleteDate.Clear;
    end;
  end;
end;

procedure TfrmLateChanges.ckShippedCompletePropertiesChange(Sender: TObject);
begin
  if datDepartments.State in dsEditModes then
  begin
    if VarToStr(TcxDBCheckBox(Sender).EditingValue) = 'True' then
    begin
      edtShippedCompleteBy.Text := FUserID;
      edtShippedCompleteDate.Date := Now;
    end
    else
    begin
      edtShippedCompleteBy.Clear;
      edtShippedCompleteDate.Clear;
    end;
  end;
end;

procedure TfrmLateChanges.datDepartmentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmLateChanges.datProductionDataAfterOpen(DataSet: TDataSet);
begin
  FDoAffected := DataSet.FieldByName('LateChangeRequestDate').IsNull;
end;

procedure TfrmLateChanges.datProductionDataAfterPost(DataSet: TDataSet);
begin
  if FDoAffected then AffectedDepartments(edtFinalizedStage.Text);
end;

procedure TfrmLateChanges.edtLateChangeCompleteDatePropertiesChange(
  Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(edtLateChangeCompleteDate.EditingValue)) <> 0 then
    begin
      edtLateChangeCompleteBy.Text := FUserID;
    end
    else
    begin
      edtLateChangeCompleteBy.Clear;
    end;
  end;
end;

procedure TfrmLateChanges.edtLateChangeRequestDatePropertiesChange(
  Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(edtLateChangeRequestDate.EditingValue)) <> 0 then
    begin
      edtLateChangeRequestBy.Text := FUserID;
    end
    else
    begin
      edtLateChangeRequestBy.Clear;
    end;
  end;
end;

procedure TfrmLateChanges.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datProductionData.State in dsEditModes) or (datDepartments.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datProductionData.State in dsEditModes) then datProductionData.Post;
      if (datDepartments.State in dsEditModes) then datDepartments.Post;
    end
    else
    begin
      datProductionData.Cancel;
    end;
  end;
end;

procedure TfrmLateChanges.FormShow(Sender: TObject);
begin
  qryLateChangeCategories.Close;
  qryLateChangeCategories.Open();

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryPCONumbers.Close;
  qryPCONumbers.ParamByName('ProjectID').AsInteger :=  qryJobInfo.FieldByName('ProjectID').AsInteger;
  qryPCONumbers.open();

  datProductionData.Close;
  datProductionData.ParamByName('JobID').AsInteger := FJobID;
  datProductionData.Open();

  datDepartments.Close;
  datDepartments.ParamByName('JobID').AsInteger := FJobID;
  datDepartments.Open();

  btnAdmin.Enabled := AllowAdmin(FUserID);
end;

procedure TfrmLateChanges.LateChangeCategories1Click(Sender: TObject);
var
  frmLateChangeCategories: TfrmLateChangeCategories;
begin
  frmLateChangeCategories := TfrmLateChangeCategories.Create(Self);
  try
    frmLateChangeCategories.ShowModal;
  finally
    frmLateChangeCategories.Release;
  end;

end;

procedure TfrmLateChanges.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  pnlCabinetDesign.Visible := DataSet.FieldByName('pd_MeetingRequiredBox').AsBoolean;
end;

end.


