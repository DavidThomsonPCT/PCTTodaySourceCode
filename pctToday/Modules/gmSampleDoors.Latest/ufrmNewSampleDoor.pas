unit ufrmNewSampleDoor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, dxUIAClasses;

type
  TfrmNewSampleDoor = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPCJobData: TDataSource;
    ToolButton1: TToolButton;
    pnlSampleDoorsGridFD: TJvCaptionPanel;
    datPCJobData: TFDQuery;
    qryGetNextPart: TFDQuery;
    datCustomTeamLog: TFDQuery;
    dsCustomTeamLog: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtAddOnPart: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    edtNumberOfUnits: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtBidType: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtLeadProvider: TcxDBTextEdit;
    edtFinishType: TcxDBTextEdit;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    mComments: TcxDBMemo;
    cxLabel12: TcxLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPCJobDataAfterPost(DataSet: TDataSet);
    procedure datPCJobDataNewRecord(DataSet: TDataSet);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    function GetNextPart(): String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmNewSampleDoor: TfrmNewSampleDoor;

implementation

uses udmSampleDoors;

{$R *.dfm}

procedure TfrmNewSampleDoor.acCancelExecute(Sender: TObject);
begin
  datPCJobData.Cancel;
  datCustomTeamLog.Cancel;
  Close;
end;

procedure TfrmNewSampleDoor.acSaveExecute(Sender: TObject);
begin
  if datPCJobData.State in [dsEdit, dsInsert] then datPCJobData.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
end;

procedure TfrmNewSampleDoor.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPCJobData.Active and (datPCJobData.State in [dsEdit, dsInsert])) or
     (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNewSampleDoor.datCustomTeamLogBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmNewSampleDoor.datCustomTeamLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
  DataSet.FieldByName('bidtype').AsString := 'Samples';
  DataSet.FieldByName('Number_Of_Units').AsInteger := 1;
  DataSet.FieldByName('loggedin').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmNewSampleDoor.datPCJobDataAfterPost(DataSet: TDataSet);
begin
  FJobID  := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmNewSampleDoor.datPCJobDataNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Sales_Initial').AsString := 'PT';
  DataSet.FieldByName('ContractorID').AsInteger := 6;
  DataSet.FieldByName('Contractor').AsString := 'Precision Cabinets';
  DataSet.FieldByName('Job_Location').AsString := 'Will Call';
  DataSet.FieldByName('JobNum').AsInteger := 999;
  DataSet.FieldByName('AddOnPart').AsString := GetNextPart();
  DataSet.FieldByName('Department').AsString := 'Samples';
  DataSet.FieldByName('Part').AsString := DataSet.FieldByName('AddOnPart').AsString;
  DataSet.FieldByName('Job_Name').AsString := 'Samples:';
end;

procedure TfrmNewSampleDoor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPCJobData.State in [dsEdit, dsinsert]) or (datCustomTeamLog.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPCJobData.Post;
      datCustomTeamLog.Post;
    end
    else
    begin
      datPCJobData.Cancel;
      datCustomTeamLog.Cancel;
    end;
  end;
end;

procedure TfrmNewSampleDoor.FormShow(Sender: TObject);
begin
  datPCJobData.Close;
  datPCJobData.Open;
  datPCJobData.Insert;

  datCustomTeamLog.Close;
  datCustomTeamLog.Open;
end;

function TfrmNewSampleDoor.GetNextPart: String;
begin
  Result := '';
  qryGetNextPart.Close;
  qryGetNextPart.Open();
  if qryGetNextPart.RecordCount = 1 then
  begin
    Result := IntToStr(qryGetNextPart.FieldByName('AddOnPart').AsInteger + 1);
  end;
  qryGetNextPart.Close;
end;

end.



