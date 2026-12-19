unit ufrmCancelRequest;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit, cxMemo, Vcl.StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCancelRequest = class(TForm)
    dsRequest: TDataSource;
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
    edtCancelReason: TcxDBMemo;
    edtCancelledDate: TcxDBDateEdit;
    edtCancelledBy: TcxDBTextEdit;
    datRequest: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datRequestBeforePost(DataSet: TDataSet);
    procedure edtCancelledDatePropertiesCloseUp(Sender: TObject);
  private
    FRequestID: Integer;
    FUserID: String;
    FIsAdmin: boolean;
    { Private declarations }
    procedure GetRequest(const aRequestID: integer);
  public
    { Public declarations }
    property RequestID: Integer read FRequestID write FRequestID;
    property UserID: String read FUserID write FUserID;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
  end;

var
  frmCancelRequest: TfrmCancelRequest;

implementation

{$R *.dfm}

uses udmCustomMaterialRequest;

procedure TfrmCancelRequest.acCancelExecute(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsInsert] then datRequest.Cancel;
  Close;
end;

procedure TfrmCancelRequest.acSaveExecute(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsInsert] then datRequest.Post;
  Close;
end;

procedure TfrmCancelRequest.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datRequest.Active and (datRequest.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelRequest.datRequestBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('CancelledDate').IsNull) and
      (DataSet.FieldByName('Amount').AsCurrency <> 0) then
  begin
    MessageDlg('Please set the amount to $0.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCancelRequest.edtCancelledDatePropertiesCloseUp(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCancelledDate.Text) = 0 then
    begin
      datRequest.FieldByName('CancelledBy').Clear;
      datRequest.FieldByName('CancelledDate').Clear;
    end
    else
      datRequest.FieldByName('CancelledBy').AsString := FUserID;
  end;
end;

procedure TfrmCancelRequest.FormShow(Sender: TObject);
begin
  GetRequest(FRequestID);
end;

procedure TfrmCancelRequest.GetRequest(const aRequestID: integer);
begin
  datRequest.Close;
  datRequest.ParamByName('RequestID').Value := aRequestID;
  datRequest.Open;
  if datRequest.RecordCount = 1 then
  begin
    if (Length(datRequest.FieldByName('CancelledReason').AsString) = 0) then
    begin
      datRequest.Edit;
      datRequest.FieldByName('CancelledBy').AsString := FUserID;
      datRequest.FieldByName('CancelledDate').AsDateTime := Now;
    end
  end;
  edtCancelledDate.Enabled := FIsAdmin;
end;

end.
