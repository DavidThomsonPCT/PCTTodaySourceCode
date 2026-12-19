unit ufrmCancelWorkOrder;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit, cxTextEdit,
  cxMaskEdit, cxCalendar, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmCancelWorkOrder = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datWO: TADODataSet;
    dsWO: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtwoCancel: TcxDBDateEdit;
    edtCancelledBy: TcxDBTextEdit;
    cbCancelledReasonID: TcxDBLookupComboBox;
    qryWOReasons: TADODataSet;
    dsWOReasons: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure edtwoCancelPropertiesEditValueChanged(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FWOID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property WOID: integer read FWOID write FWOID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCancelWorkOrder: TfrmCancelWorkOrder;

implementation

{$R *.dfm}

uses uDMWorkorder;

procedure TfrmCancelWorkOrder.acCancelExecute(Sender: TObject);
begin
  datWO.Cancel;
end;

procedure TfrmCancelWorkOrder.acSaveExecute(Sender: TObject);
begin
  if datWO.State in [dsinsert, dsEdit] then datWO.Post;
end;

procedure TfrmCancelWorkOrder.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datWO.Active and (datWO.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelWorkOrder.edtwoCancelPropertiesEditValueChanged(
  Sender: TObject);
begin
  if datWO.State in [dsEdit, dsInsert] then
  begin
    if Length(edtwoCancel.Text) = 0 then
    begin
      datWO.FieldByName('CancelledBy').Clear;
      datWO.FieldByName('CancelledReasonID').Clear;
    end
    else
      datWO.FieldByName('CancelledBy').AsString := FUserID;
  end;
end;

procedure TfrmCancelWorkOrder.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datWO.State in [dsinsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWO.Post
    else
      datWO.Cancel;
  end;
end;

procedure TfrmCancelWorkOrder.FormShow(Sender: TObject);
begin
  qryWOReasons.Close;
  qryWOReasons.Open;

  datWO.Close;
  datWO.Parameters.ParamByName('WOID').Value := FWOID;
  datWO.Open;
end;

end.
