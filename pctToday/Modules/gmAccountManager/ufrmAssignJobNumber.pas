unit ufrmAssignJobNumber;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Data.DB, Data.Win.ADODB, System.UITypes,
  cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses;

type
  TfrmAssignJobNumber = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    imgLstButtonGlyphs: TImageList;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    Panel1: TPanel;
    Label1: TLabel;
    Label28: TLabel;
    cbSalesReps: TcxDBLookupComboBox;
    dsJobInfo: TDataSource;
    dsCustomTeamLog: TDataSource;
    dsSalesReps: TDataSource;
    edtJobNum: TcxDBTextEdit;
    datJobInfo: TFDQuery;
    datCustomTeamLog: TFDQuery;
    qrySalesReps: TFDQuery;
    qryNextJobNumber: TFDQuery;
    qryPriceScheduleID: TFDQuery;
    datSalesRep: TFDQuery;
    updFollowUp: TFDCommand;
    procedure cbSalesRepsPropertiesChange(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    { Private declarations }
    procedure GetJobInfo(const aJobID: integer);
    procedure GetCustomTeamLogData(const aJobID: integer);
    procedure GetLookupData;
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
    function GetNextJobNumber(const aSalesRep: String;
      const aDontCare: boolean): integer;
    function GetPriceScheduleID(): integer;
    procedure SaveData;
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmAssignJobNumber: TfrmAssignJobNumber;

implementation

{$R *.dfm}

uses udmAccountManager;

procedure TfrmAssignJobNumber.acCancelExecute(Sender: TObject);
begin
  datCustomTeamLog.Cancel;
  datJobInfo.Cancel;
end;

procedure TfrmAssignJobNumber.acSaveExecute(Sender: TObject);
begin
  if (MessageBox(0, PChar('Assign New Job #?'), PChar(''), MB_YESNO) = idYes) then
  begin
    SaveData;
  end;
end;

procedure TfrmAssignJobNumber.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
    (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert])));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAssignJobNumber.cbSalesRepsPropertiesChange(Sender: TObject);
begin
  if datJobInfo.State in [dsEdit] then
  begin
    datJobInfo.FieldByName('JobNum').AsInteger := GetNextJobNumber(cbSalesReps.Text, True);
  end;
end;

procedure TfrmAssignJobNumber.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  DataSet.Edit;
  DataSet.FieldByName('JobNum').AsInteger := GetNextJobNumber(DataSet.FieldByName('Sales_Initial').AsString, True);
end;

procedure TfrmAssignJobNumber.datJobInfoBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('PriceScheduleID').AsInteger := GetPriceScheduleID();
end;

procedure TfrmAssignJobNumber.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datJobInfo.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Assign Job #?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveData;
    end;
  end;
end;

procedure TfrmAssignJobNumber.FormShow(Sender: TObject);
begin
  GetJobInfo(FJobID);
  GetCustomTeamLogData(FJobID);
  GetLookupData;

  datJobInfo.Edit;
  if datJobInfo.State in [dsEdit] then
  begin
    datJobInfo.FieldByName('JobNum').AsInteger := GetNextJobNumber(cbSalesReps.Text, True);
  end;

end;

procedure TfrmAssignJobNumber.GetCustomTeamLogData(const aJobID: integer);
begin
  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').AsInteger := aJobID;
  datCustomTeamLog.Open;
end;

procedure TfrmAssignJobNumber.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := aJobID;
  datJobInfo.Open;
end;

procedure TfrmAssignJobNumber.GetLookupData;
begin
  qrySalesReps.Close;
  qrySalesReps.Open;
end;

function TfrmAssignJobNumber.GetNextJobNumber(const aSalesRep: String;
  const aDontCare: boolean): integer;
begin
  Result := 0;
  qryNextJobNumber.Close;
  qryNextJobNumber.ParamByName('SalesRep').AsString := aSalesRep;
  qryNextJobNumber.ParamByName('DontCare').AsBoolean := aDontCare;
  qryNextJobNumber.Open;
  if (qryNextJobNumber.RecordCount = 1) then
    Result := qryNextJobNumber.FieldByName('NextJobNum').AsInteger;
  qryNextJobNumber.Close;
end;

function TfrmAssignJobNumber.GetPriceScheduleID: integer;
begin
  Result := 0;
  qryPriceScheduleID.Close;
  qryPriceScheduleID.Open;
  if qryPriceScheduleID.RecordCount = 1 then
    Result := qryPriceScheduleID.FieldByName('PriceScheduleID').AsInteger;
  qryPriceScheduleID.Close;
end;

procedure TfrmAssignJobNumber.SaveData;
var
  iNextJobNumber: integer;
begin
  if datCustomTeamLog.FieldByName('LeadCompleteDate').IsNull then
  begin
    MessageDlg('This lead has not been completed.', mtInformation, [mbOK], 0);
  end
  else
  begin
    iNextJobNumber := GetNextJobNumber(cbSalesReps.Text, False);
    if iNextJobNumber = -1 then
    begin
      MessageDlg('Job # already Assigned. Contact IT.', mtWarning, [mbOK], 0);
    end
    else
    if iNextJobNumber = -2 then
    begin
      MessageDlg('Job # beyond Sales Rep''s Job # range. Contact IT.', mtWarning, [mbOK], 0);
    end
    else
    begin
      if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
      datJobInfo.FieldByName('JobNum').AsInteger := iNextJobNumber;

      if not(datCustomTeamLog.State in [dsEdit, dsInsert]) then datCustomTeamLog.Edit;
      datCustomTeamLog.FieldByName('loggedin').AsDateTime := Now;
      datCustomTeamLog.FieldByName('LoggedInBy').AsString := FUserID;

      if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
      if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;

      datSalesRep.Close;
      datSalesRep.ParamByName('SalesRep').AsString := datJobInfo.FieldByName('Sales_Initial').AsString;
      datSalesRep.Open;
      if not(datSalesRep.State in [dsEdit]) then datSalesRep.Edit;
      datSalesRep.FieldByName('LastJob').AsInteger := iNextJobNumber;
      if datSalesRep.State in [dsEdit, dsInsert] then datSalesRep.Post;

      updFollowUp.ParamByName('JobID').AsInteger := FJobID;
      updFollowUp.ParamByName('UserID').AsString := FUserID;
      updFollowUp.Execute;
      Close;
    end;
  end;
end;

procedure TfrmAssignJobNumber.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmAssignJobNumber.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
