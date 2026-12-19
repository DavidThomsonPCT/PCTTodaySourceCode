unit ufrmReleaseInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, Data.DB,
  Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxDBEdit, cxTextEdit, cxCurrencyEdit, cxLabel, cxCalendar, cxMemo,
  System.UITypes, cxImageComboBox, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, dxUIAClasses;

type
  TfrmReleaseInfo = class(TForm)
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
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel5: TcxLabel;
    mRevisionComments: TcxDBMemo;
    edtRevisionDate: TcxDBDateEdit;
    edtRevisionBy: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edRelease: TcxDBTextEdit;
    cxLabel40: TcxLabel;
    edtpd_ConstructionReleaseDate: TcxDBDateEdit;
    cxLabel58: TcxLabel;
    edBuildSequence: TcxDBTextEdit;
    cxLabel57: TcxLabel;
    qryAmendments: TADODataSet;
    dsAmendments: TDataSource;
    qryBasePrice: TADODataSet;
    dsBasePrice: TDataSource;
    qryStakeHolder: TADODataSet;
    dsStakeHolder: TDataSource;
    qryGetProjectRoles: TADODataSet;
    edtSalesReleaseDate: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    edtProjectedReleaseDate: TcxDBDateEdit;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datProductionInfoNewRecord(DataSet: TDataSet);
    procedure mRevisionCommentsPropertiesChange(Sender: TObject);
    procedure datProductionInfoBeforePost(DataSet: TDataSet);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure cbPlanAmendmentIDPropertiesCloseUp(Sender: TObject);
    procedure GetBasePrice;
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    FReleased: boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmReleaseInfo: TfrmReleaseInfo;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmReleaseInfo.acCancelExecute(Sender: TObject);
begin
  datProductionInfo.Cancel;
  datJobInfo.Cancel;
end;

procedure TfrmReleaseInfo.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if datProductionInfo.State in [dsInsert, dsEdit] then datProductionInfo.Post;
    if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  end;
end;

procedure TfrmReleaseInfo.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductionInfo.Active and (datProductionInfo.State in [dsInsert, dsEdit])) or
    (datJobInfo.Active and (datJobInfo.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmReleaseInfo.cbPlanAmendmentIDPropertiesCloseUp(Sender: TObject);
begin
  GetBasePrice;
end;

procedure TfrmReleaseInfo.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  FReleased := not(DataSet.FieldByName('pd_ConstructionReleaseDate').IsNull);
end;

procedure TfrmReleaseInfo.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if Length(datProductionInfo.FieldByName('ReleaseRevisionComments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Revision Comments.', mtError, [mbOK], 0);
    Abort;
  end;

  if datProductionInfo.FieldByName('HasStructuralOptions').AsBoolean then
  begin
    MessageDlg('Please enter Structural Options.', mtError, [mbOK], 0);
    Abort;
  end;

  if not(FReleased) and not(DataSet.FieldByName('pd_ConstructionReleaseDate').IsNull) then
  begin
    qryGetProjectRoles.Close;
    qryGetProjectRoles.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('ID').AsInteger;
    qryGetProjectRoles.Open;
    if qryGetProjectRoles.RecordCount = 1 then
    begin
      if Length(DataSet.FieldByName('Role_Buyer').AsString) = 0 then
        DataSet.FieldByName('Role_Buyer').AsString := qryGetProjectRoles.FieldByName('Role_Buyer').AsString;

//      if Length(DataSet.FieldByName('Role_Contractor').AsString) = 0 then
//        DataSet.FieldByName('Role_Contractor').AsString := qryGetProjectRoles.FieldByName('Role_Contractor').AsString;

      if Length(DataSet.FieldByName('Role_CustomerService').AsString) = 0 then
        DataSet.FieldByName('Role_CustomerService').AsString := qryGetProjectRoles.FieldByName('Role_CustomerService').AsString;

      if Length(DataSet.FieldByName('Role_Designer').AsString) = 0 then
        DataSet.FieldByName('Role_Designer').AsString := qryGetProjectRoles.FieldByName('Role_Designer').AsString;

      if Length(DataSet.FieldByName('Role_JobSuper').AsString) = 0 then
        DataSet.FieldByName('Role_JobSuper').AsString := qryGetProjectRoles.FieldByName('Role_JobSuper').AsString;

      if Length(DataSet.FieldByName('Role_Other').AsString) = 0 then
        DataSet.FieldByName('Role_Other').AsString := qryGetProjectRoles.FieldByName('Role_Other').AsString;

//      if Length(DataSet.FieldByName('Role_Owner').AsString) = 0 then
//        DataSet.FieldByName('Role_Owner').AsString := qryGetProjectRoles.FieldByName('Role_Owner').AsString;

      if Length(DataSet.FieldByName('Role_Owner_2').AsString) = 0 then
        DataSet.FieldByName('Role_Owner_2').AsString := qryGetProjectRoles.FieldByName('Role_Owner_2').AsString;
    end;
    qryGetProjectRoles.Close;
  end;

  datProductionInfo.Edit;
  datProductionInfo.Post;
end;

procedure TfrmReleaseInfo.datProductionInfoBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ReleaseRevisionComments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Revision Comments.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('HasStructuralOptions').AsBoolean) and
      (Length(DataSet.FieldByName('StructuralOptions').AsString) = 0) then
  begin
    MessageDlg('Please enter Structural Options.', mtError, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('ReleaseRevisionDate').AsDateTime := Now;
  DataSet.FieldByName('ReleaseRevisionBy').AsString := FUserID;
end;

procedure TfrmReleaseInfo.datProductionInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmReleaseInfo.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmReleaseInfo.FormShow(Sender: TObject);
begin
  datProductionInfo.Close;
  datProductionInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datProductionInfo.Open;

  qryAmendments.Close;
  qryAmendments.Parameters.ParamByName('PlanID').Value := datProductionInfo.FieldByName('PlanID').AsInteger;
  qryAmendments.Open;

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

  qryStakeHolder.Close;
  qryStakeHolder.Parameters.ParamByName('ProjectID').Value := datJobInfo.FieldByName('ProjectID').AsInteger;
  qryStakeHolder.Parameters.ParamByName('PCOID').Value := datProductionInfo.FieldByName('PCOID').AsInteger;
  qryStakeHolder.Open;

  GetBasePrice;
end;

procedure TfrmReleaseInfo.GetBasePrice;
begin
  qryBasePrice.Close;
  qryBasePrice.Parameters.ParamByName('ProjectID').Value := datJobInfo.FieldByName('ProjectID').AsInteger;
  qryBasePrice.Parameters.ParamByName('PlanID').Value := datProductionInfo.FieldByName('PlanID').AsInteger;;
  qryBasePrice.Open;
end;

procedure TfrmReleaseInfo.mRevisionCommentsPropertiesChange(Sender: TObject);
begin
  if Length(mRevisionComments.Text) > 0 then
  begin
    if datProductionInfo.State in [dsInsert, dsEdit] then
    begin
      datProductionInfo.FieldByName('ReleaseRevisionDate').AsDateTime := Now;
      datProductionInfo.FieldByName('ReleaseRevisionBy').AsString := FUserID;
    end;

  end;
end;

end.
