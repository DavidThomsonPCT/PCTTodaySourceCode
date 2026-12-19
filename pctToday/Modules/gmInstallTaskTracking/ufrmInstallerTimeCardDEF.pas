unit ufrmInstallerTimeCardDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxTextEdit, cxMaskEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxCurrencyEdit,
  cxImageComboBox, System.UITypes, JvExControls, JvLabel, JvDBControls,
  System.StrUtils, cxDBLabel, dxUIAClasses;

type
  TfrmInstallerTimeCardDEF = class(TForm)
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
    btnAssign: TToolButton;
    pnlMain: TPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    datTimeCards: TFDQuery;
    dsTimeCards: TDataSource;
    cbsubmittingUser: TcxDBLookupComboBox;
    cbBadgeNumber: TcxDBLookupComboBox;
    edtDateStartTime: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    qrySupervisors: TFDQuery;
    dsSupervisors: TDataSource;
    qryInstallers: TFDQuery;
    dsInstallers: TDataSource;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    lblJobNum: TcxLabel;
    qryJobsFound: TFDQuery;
    qryGetJobID: TFDQuery;
    qryGetParts: TFDQuery;
    qryGetJobPartID: TFDQuery;
    edtInstallHours: TcxDBCurrencyEdit;
    edtInstallFixHours: TcxDBCurrencyEdit;
    edtWorkorderHours: TcxDBCurrencyEdit;
    edtDeliveryHours: TcxDBCurrencyEdit;
    edtTouchUpDetailHours: TcxDBCurrencyEdit;
    edtFieldMeasureHours: TcxDBCurrencyEdit;
    edtTileFloorHours: TcxDBCurrencyEdit;
    edtSolidSurfaceHours: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    cbPrevailingWageJob: TcxDBImageComboBox;
    cxLabel13: TcxLabel;
    edtTotalHours: TcxDBCurrencyEdit;
    datTimeCardsID: TFDAutoIncField;
    datTimeCardsSubmittedBy: TStringField;
    datTimeCardsSubmittedByID: TIntegerField;
    datTimeCardsEmployee: TStringField;
    datTimeCardsEmployeeID: TIntegerField;
    datTimeCardsDateWorked: TSQLTimeStampField;
    datTimeCardsJobNum: TStringField;
    datTimeCardsJobHours: TStringField;
    datTimeCardsInstallHours: TBCDField;
    datTimeCardsInstallFixHours: TBCDField;
    datTimeCardsWorkOrderhours: TBCDField;
    datTimeCardsDeliveryHours: TBCDField;
    datTimeCardsTouchUpDetailHours: TBCDField;
    datTimeCardsFieldMeasureHours: TBCDField;
    datTimeCardsTileFloorHours: TBCDField;
    datTimeCardsSolidSurfaceHours: TBCDField;
    datTimeCardsComments: TStringField;
    datTimeCardsPrevailingWageJob: TStringField;
    datTimeCardsSubmittedBadgeNumber: TIntegerField;
    datTimeCardsEmployeeBadgeNumber: TIntegerField;
    datTimeCardsTotalHours: TFloatField;
    edtJobNum: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datTimeCardsBeforePost(DataSet: TDataSet);
    procedure cbsubmittingUserPropertiesInitPopup(Sender: TObject);
    procedure cbsubmittingUserExit(Sender: TObject);
    procedure datTimeCardsCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FHeaderID: integer;
    function JobMatchesFound(const aJobNum : integer): integer;
    procedure FindJob(const aJobNum: integer);
    function GetJobID(const aJobNum: integer): integer; overload;
    function GetJobID(const aJobNum: integer; const aPart: String): integer; overload;
    procedure GetParts(const aJobNum: integer);
    procedure GetJobHours(const aHeaderID:integer);
  public
    { Public declarations }
    property HeaderID: integer read FHeaderID write FHeaderID;
  end;

var
  frmInstallerTimeCardDEF: TfrmInstallerTimeCardDEF;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmInstallerTimeCardDEF.acCancelExecute(Sender: TObject);
begin
  datTimeCards.Cancel;
  edtJobNum.Clear;
  GetJobHours(FHeaderID);
end;

procedure TfrmInstallerTimeCardDEF.acNewExecute(Sender: TObject);
begin
  if datTimeCards.State in [dsEdit, dsInsert] then datTimeCards.Post;
  datTimeCards.Insert;
  cbsubmittingUser.SetFocus;
end;

procedure TfrmInstallerTimeCardDEF.acSaveExecute(Sender: TObject);
begin
  if datTimeCards.State in [dsEdit, dsInsert] then datTimeCards.Post;
  GetJobHours(FHeaderID);
end;

procedure TfrmInstallerTimeCardDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTimeCards.Active and (datTimeCards.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmInstallerTimeCardDEF.cbsubmittingUserExit(Sender: TObject);
begin
  qrySupervisors.Filtered := False;
end;

procedure TfrmInstallerTimeCardDEF.cbsubmittingUserPropertiesInitPopup(
  Sender: TObject);
begin
  qrySupervisors.Filtered := True;
end;

procedure TfrmInstallerTimeCardDEF.datTimeCardsBeforePost(DataSet: TDataSet);
begin
//  DataSet.FieldByName('SubmittedBy').AsString := cbBadgeNumber.Text;
end;

procedure TfrmInstallerTimeCardDEF.datTimeCardsCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('TotalHours').AsFloat :=
    DataSet.FieldByName('InstallHours').AsFloat +
     DataSet.FieldByName('InstallFixHours').AsFloat +
      DataSet.FieldByName('WorkorderHours').AsFloat +
       DataSet.FieldByName('DeliveryHours').AsFloat +
        DataSet.FieldByName('TouchUpDetailHours').AsFloat +
         DataSet.FieldByName('FieldMeasureHours').AsFloat +
          DataSet.FieldByName('TileFloorHours').AsFloat +
           DataSet.FieldByName('SolidSurfaceHours').AsFloat;
end;

procedure TfrmInstallerTimeCardDEF.FindJob(const aJobNum: integer);
begin
  if aJobNum > 0 then
  begin
    if JobMatchesFound(aJobNum) = 0 then
    begin
      MessageDlg('No Job Found.', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
    end
    else
    if JobMatchesFound(aJobNum) = 1 then
    begin
      FJobID := GetJobID(aJobNum);
    end
    else
    if JobMatchesFound(aJobNum) > 1 then
    begin
      GetParts(aJobNum);
    end;
  end;
end;

procedure TfrmInstallerTimeCardDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datTimeCards.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datTimeCards.State in [dsEdit, dsInsert]) then datTimeCards.Post;
    end;
  end;
end;

procedure TfrmInstallerTimeCardDEF.FormShow(Sender: TObject);
begin
  qrySupervisors.Close;
  qrySupervisors.Open();

  qryInstallers.Close;
  qryInstallers.Open();

  GetJobHours(FHeaderID);
end;

function TfrmInstallerTimeCardDEF.GetJobID(const aJobNum: integer): integer;
begin
  Result := 0;
  qryGetJobID.Close;
  qryGetJobID.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetJobID.Open();
  if qryGetJobID.RecordCount = 1 then
  begin
    Result := qryGetJobID.FieldByName('ID').AsInteger;
  end;
  qryGetJobID.Close;
end;

procedure TfrmInstallerTimeCardDEF.GetJobHours(const aHeaderID: integer);
begin
  datTimeCards.Close;
  datTimeCards.ParamByName('HeaderID').AsInteger := aHeaderID;
  datTimeCards.Open();
end;

function TfrmInstallerTimeCardDEF.GetJobID(const aJobNum: integer;
  const aPart: String): integer;
begin
  Result := 0;
  qryGetJobPartID.Close;
  qryGetJobPartID.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetJobPartID.ParamByName('Part').AsString := aPart;
  qryGetJobPartID.Open();
  if qryGetJobPartID.RecordCount = 1 then
  begin
    Result := qryGetJobPartID.FieldByName('ID').AsInteger;
  end;
  qryGetJobPartID.Close;
end;

procedure TfrmInstallerTimeCardDEF.GetParts(const aJobNum: integer);
begin
  qryGetParts.Close;
  qryGetParts.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetParts.Open();
  if qryGetParts.RecordCount > 0 then
  begin
//    cbParts.Properties.Items.Clear;
    while not qryGetParts.eof do
    begin
//      cbParts.Properties.Items.Append(qryGetParts.FieldByName('Part').AsString);
      qryGetParts.Next;
    end;
  end;
  qryGetParts.Close;
end;

function TfrmInstallerTimeCardDEF.JobMatchesFound(
  const aJobNum: integer): integer;
begin
  Result := 0;
  qryJobsFound.Close;
  qryJobsFound.ParamByName('JobNum').AsInteger := aJobNum;
  qryJobsFound.Open();
  if qryJobsFound.RecordCount = 1 then
  begin
    Result := qryJobsFound.FieldByName('Matches').AsInteger;
  end;
  qryJobsFound.Close;
end;

end.
