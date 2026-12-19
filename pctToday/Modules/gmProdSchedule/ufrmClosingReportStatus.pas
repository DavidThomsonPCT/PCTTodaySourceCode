unit ufrmClosingReportStatus;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit,
  cxLabel, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Data.DB, Data.Win.ADODB, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCalendar, System.UITypes;

type
  TfrmClosingReportStatus = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    datClosing: TADODataSet;
    dsClosing: TDataSource;
    qryStatus: TADODataSet;
    dsStatus: TDataSource;
    cbStatusID: TcxDBLookupComboBox;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    mNotes: TcxDBMemo;
    cxLabel5: TcxLabel;
    edtClosingReportDate: TcxDBDateEdit;
    cmdUpdPCProduction: TADOCommand;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datClosingNewRecord(DataSet: TDataSet);
    procedure datClosingAfterPost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmClosingReportStatus: TfrmClosingReportStatus;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmClosingReportStatus.acCancelExecute(Sender: TObject);
begin
  datClosing.Cancel;
end;

procedure TfrmClosingReportStatus.acSaveExecute(Sender: TObject);
begin
  if datClosing.State in [dsEdit, dsinsert] then datClosing.Post;
end;

procedure TfrmClosingReportStatus.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datClosing.Active and (datClosing.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmClosingReportStatus.datClosingAfterPost(DataSet: TDataSet);
begin
  cmdUpdPCProduction.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('JobID').Asinteger;
  cmdUpdPCProduction.Parameters.ParamByName('StatusID').Value := DataSet.FieldByName('StatusID').Asinteger;
  cmdUpdPCProduction.Execute;
end;

procedure TfrmClosingReportStatus.datClosingNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmClosingReportStatus.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datClosing.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datClosing.Post
    else
      datClosing.Cancel;
  end;
end;

procedure TfrmClosingReportStatus.FormShow(Sender: TObject);
begin
  qryStatus.Close;
  qryStatus.Open;

  datClosing.Close;
  datClosing.Parameters.ParamByName('JobID').Value := FJobID;
  datClosing.Open;
end;

end.
