unit ufrmLatePOReason;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, cxMemo,
  dxmdaset, System.UITypes, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmLatePOReason = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlCancelPO: TJvCaptionPanel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edtLatePODate: TcxDBDateEdit;
    edtLatePOBy: TcxDBTextEdit;
    dsLatePO: TDataSource;
    mLatePOReason: TcxDBMemo;
    btnAdmin: TToolButton;
    datLatePO: TdxMemData;
    datLatePOLatePOBy: TStringField;
    datLatePOLatePODate: TDateTimeField;
    datLatePOLatePOReason: TStringField;
    Label1: TLabel;
    qryLateReasons: TADODataSet;
    dsLateReasons: TDataSource;
    cbLatePOReasonID: TcxDBLookupComboBox;
    datLatePOLatePOReasonID: TIntegerField;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datLatePONewRecord(DataSet: TDataSet);
    procedure datLatePOBeforePost(DataSet: TDataSet);
  private
    FPONum: integer;
    FUserID: string;
    FLatePOBy: String;
    FLatePODate: TDateTime;
    FLatePOReason: String;
    FLatePOReasonID: integer;
    { Private declarations }
  public
    { Public declarations }
    property PONum: integer read FPONum write FPONum;
    property UserID: string read FUserID write FUserID;
    property LatePOBy: String read FLatePOBy write FLatePOBy;
    property LatePODate: TDateTime read FLatePODate write FLatePODate;
    property LatePOReason: String read FLatePOReason write FLatePOReason;
    property LatePOReasonID: integer read FLatePOReasonID write FLatePOReasonID;
  end;

var
  frmLatePOReason: TfrmLatePOReason;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmLatePOReason.acCancelExecute(Sender: TObject);
begin
  datLatePO.Cancel;
  Self.ModalResult := mrCancel;
end;

procedure TfrmLatePOReason.acSaveExecute(Sender: TObject);
begin
  if datLatePO.State in [dsEdit, dsInsert] then datLatePO.Post;
  FLatePOBy := datLatePO.FieldByName('LatePOBy').AsString;
  FLatePODate := datLatePO.FieldByName('LatePODate').AsDateTime;
  FLatePOReason := datLatePO.FieldByName('LatePOReason').AsString;
  FLatePOReasonID := datLatePO.FieldByName('LatePOReasonID').AsInteger;
  Self.ModalResult := mrOk;
end;

procedure TfrmLatePOReason.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datLatePO.Active and (datLatePO.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmLatePOReason.datLatePOBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('LatePOReasonID').IsNull then
  begin
    MessageDlg('Please select a Late PO Reason.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmLatePOReason.datLatePONewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LatePOBy').AsString := FUserID;
  DataSet.FieldByName('LatePODate').AsDateTime := Now;
end;

procedure TfrmLatePOReason.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datLatePO.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datLatePO.Post
    else
      datLatePO.Cancel;
  end;
end;

procedure TfrmLatePOReason.FormShow(Sender: TObject);
begin
  qryLateReasons.Close;
  qryLateReasons.Open;

  datLatePO.Close;
  datLatePO.Open;
  if Length(FLatePOBy) > 0  then
  begin
    datLatePO.Edit;
    datLatePO.FieldByName('LatePOBy').AsString := FLatePOBy;
    datLatePO.FieldByName('LatePODate').AsDateTime := FLatePODate;
    datLatePO.FieldByName('LatePOReason').AsString := FLatePOReason;
    datLatePO.FieldByName('LatePOReasonID').AsInteger := FLatePOReasonID;
  end;
end;

end.
