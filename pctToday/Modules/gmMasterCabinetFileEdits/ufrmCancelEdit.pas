unit ufrmCancelEdit;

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
  TfrmCancelEdit = class(TForm)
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
    FEditID: Integer;
    FUserID: String;
    { Private declarations }
    procedure GetRequest(const aEditID: integer);
  public
    { Public declarations }
    property EditID: Integer read FEditID write FEditID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCancelEdit: TfrmCancelEdit;

implementation

{$R *.dfm}

uses udmMasterCabinetFileEdits;

procedure TfrmCancelEdit.acCancelExecute(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsInsert] then datRequest.Cancel;
  Close;
end;

procedure TfrmCancelEdit.acSaveExecute(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsInsert] then datRequest.Post;
  Close;
end;

procedure TfrmCancelEdit.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datRequest.Active and (datRequest.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelEdit.datRequestBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('CancelledReason').AsString) = 0 then
  begin
    MessageDlg('Please enter a Reason', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCancelEdit.edtCancelledDatePropertiesCloseUp(Sender: TObject);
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

procedure TfrmCancelEdit.FormShow(Sender: TObject);
begin
  GetRequest(FEditID);
end;

procedure TfrmCancelEdit.GetRequest(const aEditID: integer);
begin
  datRequest.Close;
  datRequest.ParamByName('EditID').Value := aEditID;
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
end;

end.
