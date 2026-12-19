unit ufrmCancelWO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit, cxMemo, Vcl.StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit, System.UITypes;

type
  TfrmCancelWO = class(TForm)
    datWorkOrder: TADODataSet;
    dsWorkOrder: TDataSource;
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
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datWorkOrderBeforePost(DataSet: TDataSet);
    procedure edtCancelledDatePropertiesCloseUp(Sender: TObject);
  private
    FWOID: Integer;
    FUserID: String;
    FIsAdmin: boolean;
    { Private declarations }
    procedure GetWO(const aWOID: integer);
  public
    { Public declarations }
    property WOID: Integer read FWOID write FWOID;
    property UserID: String read FUserID write FUserID;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
  end;

var
  frmCancelWO: TfrmCancelWO;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmCancelWO.acCancelExecute(Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Cancel;
  Close;
end;

procedure TfrmCancelWO.acSaveExecute(Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
  Close;
end;

procedure TfrmCancelWO.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datWorkOrder.Active and (datWorkOrder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelWO.datWorkOrderBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('CancelledDate').IsNull) and
      (DataSet.FieldByName('Amount').AsCurrency <> 0) then
  begin
    MessageDlg('Please set the amount to $0.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCancelWO.edtCancelledDatePropertiesCloseUp(Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCancelledDate.Text) = 0 then
    begin
      datWorkOrder.FieldByName('CancelledBy').Clear;
      datWorkOrder.FieldByName('CancelledDate').Clear;
    end
    else
      datWorkOrder.FieldByName('CancelledBy').AsString := FUserID;
  end;
end;

procedure TfrmCancelWO.FormShow(Sender: TObject);
begin
  GetWO(FWOID);
end;

procedure TfrmCancelWO.GetWO(const aWOID: integer);
begin
  datWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('WOID').Value := aWOID;
  datWorkOrder.Open;
  if datWorkOrder.RecordCount = 1 then
  begin
    if (Length(datWorkOrder.FieldByName('CancelledReason').AsString) = 0) then
    begin
      datWorkOrder.Edit;
      datWorkOrder.FieldByName('CancelledBy').AsString := FUserID;
      datWorkOrder.FieldByName('CancelledDate').AsDateTime := Now;
    end
  end;
  edtCancelledDate.Enabled := FIsAdmin;
end;

end.
