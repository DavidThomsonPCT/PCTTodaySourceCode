unit ufrmMethodOfContactForBusinessDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxCurrencyEdit;

type
  TfrmMethodOfContactForBusinessDEF = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datMethodOfContactForBusiness: TADODataSet;
    dsMethodOfContactForBusiness: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    edtDescription: TcxDBTextEdit;
    edtRequirement: TcxDBMemo;
    Label1: TLabel;
    Requirement: TLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    Label3: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    edtClosedDate: TcxDBDateEdit;
    edtClosedBy: TcxDBTextEdit;
    edtClosedReason: TcxDBMemo;
    Label4: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure datMethodOfContactForBusinessBeforePost(DataSet: TDataSet);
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
  frmMethodOfContactForBusinessDEF: TfrmMethodOfContactForBusinessDEF;

implementation

uses uGasBinder, udmMethodOfContactForBusiness;

{$R *.dfm}

procedure TfrmMethodOfContactForBusinessDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datMethodOfContactForBusiness.Cancel;
end;

procedure TfrmMethodOfContactForBusinessDEF.acNewExecute(Sender: TObject);
begin
  inherited;
  if datMethodOfContactForBusiness.State in [dsEdit, dsInsert] then datMethodOfContactForBusiness.Post;
  datMethodOfContactForBusiness.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmMethodOfContactForBusinessDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datMethodOfContactForBusiness.State in [dsEdit, dsInsert] then datMethodOfContactForBusiness.Post;
end;

procedure TfrmMethodOfContactForBusinessDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datMethodOfContactForBusiness.Active and (datMethodOfContactForBusiness.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmMethodOfContactForBusinessDEF.datMethodOfContactForBusinessBeforePost(
  DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmMethodOfContactForBusinessDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
  inherited;
  if Length(edtClosedDate.Text) = 0 then
    edtClosedBy.Clear
  else
    edtClosedBy.Text := FUserID;
end;

procedure TfrmMethodOfContactForBusinessDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datMethodOfContactForBusiness.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datMethodOfContactForBusiness.Post
    else
      datMethodOfContactForBusiness.Cancel;
  end;
end;

procedure TfrmMethodOfContactForBusinessDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmMethodOfContactForBusinessDEF.FormShow(Sender: TObject);
begin
  inherited;
  datMethodOfContactForBusiness.Close;
  datMethodOfContactForBusiness.Parameters.ParamByName('ID').Value := FID;
  datMethodOfContactForBusiness.Open;

  if FID = 0 then datMethodOfContactForBusiness.Insert;
end;

procedure TfrmMethodOfContactForBusinessDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmMethodOfContactForBusinessDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



