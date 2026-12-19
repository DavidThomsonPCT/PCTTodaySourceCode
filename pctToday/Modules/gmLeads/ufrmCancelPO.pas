unit ufrmCancelPO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit, cxMemo, Vcl.StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit, System.UITypes;

type
  TfrmCancelPO = class(TForm)
    datPurchaseOrder: TADODataSet;
    dsPurchaseOrder: TDataSource;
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
    Label1: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datPurchaseOrderBeforePost(DataSet: TDataSet);
    procedure edtCancelledDatePropertiesCloseUp(Sender: TObject);
  private
    FPONum: Integer;
    FUserID: String;
    FIsAdmin: boolean;
    { Private declarations }
    procedure GetPO(const aPONum: integer);
  public
    { Public declarations }
    property PONum: Integer read FPONum write FPONum;
    property UserID: String read FUserID write FUserID;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
  end;

var
  frmCancelPO: TfrmCancelPO;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmCancelPO.acCancelExecute(Sender: TObject);
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then datPurchaseOrder.Cancel;
  Close;
end;

procedure TfrmCancelPO.acSaveExecute(Sender: TObject);
begin
  if datPurchaseOrder.State in [dsEdit, dsInsert] then datPurchaseOrder.Post;
  Close;
end;

procedure TfrmCancelPO.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datPurchaseOrder.Active and (datPurchaseOrder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelPO.datPurchaseOrderBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('CancelledDate').IsNull) and
      (DataSet.FieldByName('Amount').AsCurrency <> 0) then
  begin
    MessageDlg('Please set the amount to $0.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCancelPO.edtCancelledDatePropertiesCloseUp(Sender: TObject);
begin
  if dsPurchaseOrder.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCancelledDate.Text) = 0 then
    begin
      datPurchaseOrder.FieldByName('CancelledBy').Clear;
      datPurchaseOrder.FieldByName('CancelledDate').Clear;
    end
    else
      datPurchaseOrder.FieldByName('CancelledBy').AsString := FUserID;
  end;
end;

procedure TfrmCancelPO.FormShow(Sender: TObject);
begin
  GetPO(FPONum);
end;

procedure TfrmCancelPO.GetPO(const aPONum: integer);
begin
  datPurchaseOrder.Close;
  datPurchaseOrder.Parameters.ParamByName('PONum').Value := aPONum;
  datPurchaseOrder.Open;
  if datPurchaseOrder.RecordCount = 1 then
  begin
    if (Length(datPurchaseOrder.FieldByName('CancelledReason').AsString) = 0) then
    begin
      datPurchaseOrder.Edit;
      datPurchaseOrder.FieldByName('CancelledBy').AsString := FUserID;
      datPurchaseOrder.FieldByName('CancelledDate').AsDateTime := Now;
    end
  end;
  edtCancelledDate.Enabled := FIsAdmin;
end;

end.
