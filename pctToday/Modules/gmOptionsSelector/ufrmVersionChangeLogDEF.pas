unit ufrmVersionChangeLogDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMemo, cxDBEdit, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.Actions, Vcl.ActnList, System.UITypes;

type
  TfrmVersionChangeLogDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnNewVersion: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsChangeLog: TDataSource;
    mComments: TcxDBMemo;
    datChangeLog: TFDQuery;
    qryGetStatusID: TFDQuery;
    updLotSelectionVersions: TFDCommand;
    datCopyVersion: TFDQuery;
    datFinalVersion: TFDQuery;
    procedure dsChangeLogUpdateData(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datCommentsBeforePost(DataSet: TDataSet);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure datCopyVersionAfterPost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FJobID: integer;
    FUserID: String;
    FSaved: boolean;
    FVersionID: integer;
    FStatus: String;
    FIsCopy: boolean;
    FNewVersionID: integer;
    function GetStatusID(const aStatus: String): integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property VersionID: integer read FVersionID write FVersionID;
    property Status: String read FStatus write FStatus;
    property UserID: String read FUserID write FUserID;
    property Saved: boolean read FSaved write FSaved;
    property IsCopy: boolean read FIsCopy write FIsCopy;
    property NewVersionID: integer read FNewVersionID write FNewVersionID;
  end;

var
  frmVersionChangeLogDEF: TfrmVersionChangeLogDEF;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmVersionChangeLogDEF.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
  Close;
end;

procedure TfrmVersionChangeLogDEF.acSaveExecute(Sender: TObject);
begin
  if FIsCopy then
  begin
    datCopyVersion.Close;
    datCopyVersion.ParamByName('JobID').AsInteger := FJobID;
    datCopyVersion.ParamByName('VersionID').AsInteger := FVersionID;
    datCopyVersion.ParamByName('UserID').AsString := FUserID;
    datCopyVersion.Execute();
  end;
  if datChangeLog.State in [dsInsert,dsEdit] then datChangeLog.Post;

  if (FStatus = 'Builder Approved') or (FStatus = 'Cancelled') then
  begin
    datFinalVersion.Close;
    datFinalVersion.ParamByName('JobID').AsInteger := FJobID;
    datFinalVersion.ParamByName('VersionID').AsInteger := FVersionID;
    datFinalVersion.ParamByName('UserID').AsString := FUserID;
    datFinalVersion.ParamByName('Status').AsString := FStatus;
    datFinalVersion.Open();
    datFinalVersion.Close;
  end;

  if FSaved then Close;
end;

procedure TfrmVersionChangeLogDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangeLog.Active and (datChangeLog.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmVersionChangeLogDEF.datChangeLogAfterPost(DataSet: TDataSet);
begin
  if not(FIsCopy) then
  begin
    updLotSelectionVersions.ParamByName('JobID').AsInteger := DataSet.FieldByName('JobID').AsInteger;
    updLotSelectionVersions.ParamByName('VersionStatusID').AsInteger := DataSet.FieldByName('StatusID').AsInteger;
    updLotSelectionVersions.ParamByName('VersionID').AsInteger := DataSet.FieldByName('VersionID').AsInteger;
    updLotSelectionVersions.Execute();
  end;
end;

procedure TfrmVersionChangeLogDEF.datChangeLogBeforePost(DataSet: TDataSet);
begin
  FSaved := True;
  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Comments.', mtWarning, [mbOK], 0);
    FSaved := False;
    Abort;
  end;
end;

procedure TfrmVersionChangeLogDEF.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('VersionID').AsInteger := FVersionID;
  DataSet.FieldByName('StatusID').AsInteger := GetStatusID(FStatus);
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmVersionChangeLogDEF.datCommentsBeforePost(DataSet: TDataSet);
begin
  FSaved := True;
  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Comments.', mtWarning, [mbOK], 0);
    FSaved := False;
    Abort;
  end;
end;

procedure TfrmVersionChangeLogDEF.datCopyVersionAfterPost(DataSet: TDataSet);
begin
  FVersionID := DataSet.FieldByName('NewID').AsInteger;
end;

procedure TfrmVersionChangeLogDEF.dsChangeLogUpdateData(Sender: TObject);
begin
  acSave.Enabled := datChangeLog.Active and (datChangeLog.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmVersionChangeLogDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  FNewVersionID := FVersionID;
end;

procedure TfrmVersionChangeLogDEF.FormShow(Sender: TObject);
begin
  FSaved := False;
  datChangeLog.Close;
  datChangeLog.Open();
end;

function TfrmVersionChangeLogDEF.GetStatusID(const aStatus: String): integer;
begin
  Result := 0;
  qryGetStatusID.Close;
  qryGetStatusID.ParamByName('Description').AsString := aStatus;
  qryGetStatusID.Open();
  if qryGetStatusID.RecordCount = 1 then
    Result := qryGetStatusID.FieldByName('ID').AsInteger;
  qryGetStatusID.Close;
end;

end.
