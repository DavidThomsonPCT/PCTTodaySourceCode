unit ufrmPlanLotInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, Data.DB,
  Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxDBEdit, cxTextEdit, cxCurrencyEdit, cxLabel, cxCalendar, cxMemo,
  System.UITypes, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Grids,
  Vcl.DBGrids, dxUIAClasses, cxImageComboBox;

type
  TfrmPlanLotInfo = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    datProductionInfo: TADODataSet;
    dsProductionInfo: TDataSource;
    cxLabel44: TcxLabel;
    cxLabel4: TcxLabel;
    edLotNum: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxLabel51: TcxLabel;
    edElevation: TcxDBTextEdit;
    cxLabel52: TcxLabel;
    cxLabel53: TcxLabel;
    cxLabel48: TcxLabel;
    edtUnitType: TcxDBTextEdit;
    cbArchitecturalLayout: TcxDBComboBox;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel5: TcxLabel;
    mRevisionComments: TcxDBMemo;
    edtRevisionDate: TcxDBDateEdit;
    edtRevisionBy: TcxDBTextEdit;
    cbPlanID: TcxDBLookupComboBox;
    qryPlans: TADODataSet;
    dsPlans: TDataSource;
    qryPlanInfo: TADODataSet;
    dsPlanInfo: TDataSource;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    edtStructuralOptions: TcxDBTextEdit;
    edtBuildingNumber: TcxDBTextEdit;
    qryGarageLayOut: TADODataSet;
    edtGarageLocation: TcxDBTextEdit;
    cxLabel74: TcxLabel;
    cbAccessibilityRequirements: TcxDBImageComboBox;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datProductionInfoNewRecord(DataSet: TDataSet);
    procedure mRevisionCommentsPropertiesChange(Sender: TObject);
    procedure datProductionInfoBeforePost(DataSet: TDataSet);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure cbPlanIDPropertiesChange(Sender: TObject);
    procedure cbLayoutPropertiesChange(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    function GetGarageLocation(const aLayout: String): String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPlanLotInfo: TfrmPlanLotInfo;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmPlanLotInfo.acCancelExecute(Sender: TObject);
begin
  datProductionInfo.Cancel;
  datJobInfo.Cancel;
end;

procedure TfrmPlanLotInfo.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if datProductionInfo.State in [dsInsert, dsEdit] then datProductionInfo.Post;
    if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  end;
end;

procedure TfrmPlanLotInfo.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductionInfo.Active and (datProductionInfo.State in [dsInsert, dsEdit])) or
    (datJobInfo.Active and (datJobInfo.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPlanLotInfo.cbLayoutPropertiesChange(Sender: TObject);
begin
  if not(datProductionInfo.State in [dsEdit, dsInsert]) then datProductionInfo.Edit;
  datProductionInfo.FieldByName('GarageLocation').AsString := GetGarageLocation(cbArchitecturalLayout.Text);
end;

procedure TfrmPlanLotInfo.cbPlanIDPropertiesChange(Sender: TObject);
var
  iPlanID: integer;
begin
  iPlanID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qryPlanInfo.Close;
  qryPlanInfo.Parameters.ParamByName('PlanID').Value := iPlanID;
  qryPlanInfo.Open;
end;

procedure TfrmPlanLotInfo.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if Length(datProductionInfo.FieldByName('RevisionComments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Revision Comments.', mtError, [mbOK], 0);
    Abort;
  end;
  datProductionInfo.Edit;
  datProductionInfo.Post;
end;

procedure TfrmPlanLotInfo.datProductionInfoBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('RevisionComments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Revision Comments.', mtError, [mbOK], 0);
    Abort;
  end;
  DataSet.FieldByName('RevisionDate').AsDateTime := Now;
  DataSet.FieldByName('RevisionBy').AsString := FUserID;
end;

procedure TfrmPlanLotInfo.datProductionInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmPlanLotInfo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if(datProductionInfo.State in [dsInsert, dsEdit]) or
     (datJobInfo.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if(datProductionInfo.State in [dsInsert, dsEdit]) then datProductionInfo.Post;
      if (datJobInfo.State in [dsInsert, dsEdit]) then datJobInfo.Post;
    end;
  end;
end;

procedure TfrmPlanLotInfo.FormShow(Sender: TObject);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

  qryPlans.Close;
  qryPlans.Parameters.ParamByName('ProjectID').Value := datJobInfo.FieldByName('ProjectID').AsInteger;
  qryPlans.Open;

  datProductionInfo.Close;
  datProductionInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datProductionInfo.Open;
end;

function TfrmPlanLotInfo.GetGarageLocation(const aLayout: String): String;
begin
  Result := '';
  qryGarageLayOut.Close;
  qryGarageLayOut.Parameters.ParamByName('Layout').Value := aLayout;
  qryGarageLayOut.Parameters.ParamByName('ProjectID').Value := datJobInfo.FieldByName('ProjectID').AsInteger;
  qryGarageLayOut.Parameters.ParamByName('PlanID').Value := datProductionInfo.FieldByName('PlanID').AsInteger;
  qryGarageLayOut.Open;
  if qryGarageLayOut.RecordCount = 1 then
    Result := qryGarageLayOut.FieldByName('GarageLocation').AsString;
  qryGarageLayOut.Close;
end;

procedure TfrmPlanLotInfo.mRevisionCommentsPropertiesChange(Sender: TObject);
begin
  if Length(mRevisionComments.Text) > 0 then
  begin
    if datProductionInfo.State in [dsInsert, dsEdit] then
    begin
      datProductionInfo.FieldByName('RevisionDate').AsDateTime := Now;
      datProductionInfo.FieldByName('RevisionBy').AsString := FUserID;
    end;

  end;
end;

end.
