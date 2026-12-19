unit ufrmCustomerPaymentApplicationDEF;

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
  TfrmCustomerPaymentApplicationDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsApplication: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlApplication: TJvCaptionPanel;
    edtDescription: TcxDBTextEdit;
    Label1: TLabel;
    datApplication: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datApplicationBeforePost(DataSet: TDataSet);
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
  frmCustomerPaymentApplicationDEF: TfrmCustomerPaymentApplicationDEF;

implementation

uses uGasBinder, udmCustomerPaymentApplication;

{$R *.dfm}

procedure TfrmCustomerPaymentApplicationDEF.acCancelExecute(Sender: TObject);
begin
  datApplication.Cancel;
end;

procedure TfrmCustomerPaymentApplicationDEF.acNewExecute(Sender: TObject);
begin
  if datApplication.State in [dsEdit, dsInsert] then datApplication.Post;
end;

procedure TfrmCustomerPaymentApplicationDEF.acSaveExecute(Sender: TObject);
begin
  if datApplication.State in [dsEdit, dsInsert] then datApplication.Post;
end;

procedure TfrmCustomerPaymentApplicationDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datApplication.Active and (datApplication.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCustomerPaymentApplicationDEF.datApplicationBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Application').AsString) = 0 then
  begin
    MessageDlg('Please enter a Payment Application.', mtError, [mbYes], 0);
    Abort;
  end;
end;

procedure TfrmCustomerPaymentApplicationDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datApplication.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datApplication.Post
    else
      datApplication.Cancel;
  end;
end;

procedure TfrmCustomerPaymentApplicationDEF.FormShow(Sender: TObject);
begin
  datApplication.Close;
  datApplication.ParamByName('ID').Value := FID;
  datApplication.Open;
end;

end.



