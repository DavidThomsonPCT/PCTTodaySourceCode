unit ufrmCustomerPaymentMethodDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.UITypes;

type
  TfrmCustomerPaymentMethodDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsMethod: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlMethod: TJvCaptionPanel;
    edtDescription: TcxDBTextEdit;
    Label1: TLabel;
    datMethod: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datMethodBeforePost(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCustomerPaymentMethodDEF: TfrmCustomerPaymentMethodDEF;

implementation

uses uGasBinder, udmCustomerPaymentMethod;

{$R *.dfm}

procedure TfrmCustomerPaymentMethodDEF.acCancelExecute(Sender: TObject);
begin
  datMethod.Cancel;
end;

procedure TfrmCustomerPaymentMethodDEF.acNewExecute(Sender: TObject);
begin
  if datMethod.State in [dsEdit, dsInsert] then datMethod.Post;
end;

procedure TfrmCustomerPaymentMethodDEF.acSaveExecute(Sender: TObject);
begin
  if datMethod.State in [dsEdit, dsInsert] then datMethod.Post;
end;

procedure TfrmCustomerPaymentMethodDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datMethod.Active and (datMethod.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCustomerPaymentMethodDEF.datMethodBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Method').AsString) = 0 then
  begin
    MessageDlg('Please enter a Payment Method.', mtError, [mbYes], 0);
    Abort;
  end;
end;

procedure TfrmCustomerPaymentMethodDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datMethod.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datMethod.Post
    else
      datMethod.Cancel;
  end;
end;

procedure TfrmCustomerPaymentMethodDEF.FormShow(Sender: TObject);
begin
  datMethod.Close;
  datMethod.ParamByName('ID').Value := FID;
  datMethod.Open;
end;

end.



