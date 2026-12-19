unit ufrmClosePermit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ExtCtrls, cxDBEdit, cxMemo,
  cxDropDownEdit, cxCalendar, cxTextEdit, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxLabel, Vcl.StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.ToolWin, System.Actions, Vcl.ActnList, System.UITypes;

type
  TfrmClosePermit = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    dsPermit: TDataSource;
    datPermit: TADODataSet;
    qryReasons: TADODataSet;
    dsReasons: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel3: TcxLabel;
    edtClosedReason: TcxDBLookupComboBox;
    cxLabel2: TcxLabel;
    mClosedComments: TcxDBMemo;
    lblDateClosed: TcxLabel;
    edDateClosed: TcxDBDateEdit;
    By: TLabel;
    edClosedBy: TcxDBTextEdit;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FPermitID: integer;
    FJobNum: String;
    FUserID: String;
    procedure SetPermitID(const Value: integer);
    procedure SetJobNum(const Value: String);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property PermitID: integer read FPermitID write SetPermitID;
    property JobNum: String read FJobNum write SetJobNum;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmClosePermit: TfrmClosePermit;

implementation

{$R *.dfm}

uses udmJobLeads;

procedure TfrmClosePermit.acCancelExecute(Sender: TObject);
begin
  datPermit.Cancel;
  Close;
end;

procedure TfrmClosePermit.acSaveExecute(Sender: TObject);
begin
  if datPermit.State in [dsInsert, dsEdit] then datPermit.Post;
  Close;
end;

procedure TfrmClosePermit.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPermit.Active and (datPermit.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmClosePermit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datPermit.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datPermit.Post
    else
     datPermit.Cancel;
  end;
end;

procedure TfrmClosePermit.FormShow(Sender: TObject);
begin
  qryReasons.Close;
  qryReasons.Open;

  datPermit.Close;
  datPermit.Parameters.ParamByName('PermitID').Value := FPermitID;
  datPermit.Open;

  if datPermit.RecordCount = 1 then
  begin
    datPermit.Edit;
    datPermit.FieldByName('ClosedComments').AsString := 'Assigned to Job#: '+FJobNum;
    datPermit.FieldByName('ClosedDate').AsDateTime := Now;
    datPermit.FieldByName('ClosedBy').AsString := FUserID;
  end;
end;

procedure TfrmClosePermit.SetJobNum(const Value: String);
begin
  FJobNum := Value;
end;

procedure TfrmClosePermit.SetPermitID(const Value: integer);
begin
  FPermitID := Value;
end;

procedure TfrmClosePermit.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
