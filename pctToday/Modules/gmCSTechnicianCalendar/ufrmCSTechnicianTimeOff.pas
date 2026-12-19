unit ufrmCSTechnicianTimeOff;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCurrencyEdit, cxSpinEdit, cxTimeEdit;

type
  TfrmCSTechnicianTimeOff = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsTimeOff: TDataSource;
    pnlTimeOff: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    edtCSTechnician: TcxDBTextEdit;
    edtTimeOffDate: TcxDBDateEdit;
    cbTimeOffType: TcxDBComboBox;
    edtTimeOffTime: TcxDBTimeEdit;
    edtHoursOff: TcxDBCurrencyEdit;
    datTimeOff: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
  private
    FID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
  end;

var
  frmCSTechnicianTimeOff: TfrmCSTechnicianTimeOff;

implementation

uses udmCSTechnicianCalendar;

{$R *.dfm}

procedure TfrmCSTechnicianTimeOff.acCancelExecute(Sender: TObject);
begin
  datTimeOff.Cancel;
end;

procedure TfrmCSTechnicianTimeOff.acNewExecute(Sender: TObject);
begin
  if datTimeOff.State in [dsEdit, dsInsert] then datTimeOff.Post;
end;

procedure TfrmCSTechnicianTimeOff.acSaveExecute(Sender: TObject);
begin
  if datTimeOff.State in [dsEdit, dsInsert] then datTimeOff.Post;
end;

procedure TfrmCSTechnicianTimeOff.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTimeOff.Active and (datTimeOff.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCSTechnicianTimeOff.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTimeOff.Active and (datTimeOff.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCSTechnicianTimeOff.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTimeOff.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then datTimeOff.Post;
  end;end;

procedure TfrmCSTechnicianTimeOff.FormShow(Sender: TObject);
begin
  datTimeOff.Close;
  datTimeOff.ParamByName('ID').AsInteger := FID;
  datTimeOff.Open;
end;

end.



