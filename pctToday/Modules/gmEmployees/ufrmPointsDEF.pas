unit ufrmPointsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, cxCurrencyEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmPointsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPoints: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    edtReason: TcxDBMemo;
    Requirement: TLabel;
    Label1: TLabel;
    edtPointsValue: TcxDBCurrencyEdit;
    Label2: TLabel;
    edtExpireMonths: TcxDBCurrencyEdit;
    Label3: TLabel;
    datPoints: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FDQuery1BeforePost(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    procedure SetID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPointsDEF: TfrmPointsDEF;

implementation

uses uGasBinder, udmEmployees;

{$R *.dfm}

procedure TfrmPointsDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datPoints.Cancel;
end;

procedure TfrmPointsDEF.acNewExecute(Sender: TObject);
begin
  inherited;
  if datPoints.State in [dsEdit, dsInsert] then datPoints.Post;
  datPoints.Insert;
  edtReason.SetFocus;
end;

procedure TfrmPointsDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datPoints.State in [dsEdit, dsInsert] then datPoints.Post;
end;

procedure TfrmPointsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datPoints.Active and (datPoints.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPointsDEF.FDQuery1BeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Reason').AsString) = 0 then
  begin
    MessageDlg('Please enter a Reason.', mtError, [mbOK], 0);
    edtReason.SetFocus;
    Abort;
  end;
end;

procedure TfrmPointsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datPoints.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPoints.Post
    else
      datPoints.Cancel;
  end;
end;

procedure TfrmPointsDEF.FormShow(Sender: TObject);
begin
  inherited;
  datPoints.Close;
  datPoints.ParamByName('ID').Value := FID;
  datPoints.Open;

  if FID = 0 then datPoints.Insert;
end;

procedure TfrmPointsDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmPointsDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



