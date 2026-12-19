unit ufrmProductWOTypeDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar;

type
  TfrmProductWOTypeDEF = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datProductWOType: TADODataSet;
    dsProductWOType: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    Requirement: TLabel;
    edtDescription: TcxDBTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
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
  frmProductWOTypeDEF: TfrmProductWOTypeDEF;

implementation

uses uGasBinder, udmProductWOTypes;

{$R *.dfm}

procedure TfrmProductWOTypeDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datProductWOType.Cancel;
end;

procedure TfrmProductWOTypeDEF.acNewExecute(Sender: TObject);
begin
  inherited;
  if datProductWOType.State in [dsEdit, dsInsert] then datProductWOType.Post;
  datProductWOType.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmProductWOTypeDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datProductWOType.State in [dsEdit, dsInsert] then datProductWOType.Post;
end;

procedure TfrmProductWOTypeDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datProductWOType.Active and (datProductWOType.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProductWOTypeDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datProductWOType.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datProductWOType.Post
    else
      datProductWOType.Cancel;
  end;
end;

procedure TfrmProductWOTypeDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmProductWOTypeDEF.FormShow(Sender: TObject);
begin
  inherited;
  datProductWOType.Close;
  datProductWOType.Parameters.ParamByName('ID').Value := FID;
  datProductWOType.Open;

  if FID = 0 then datProductWOType.Insert;
end;

procedure TfrmProductWOTypeDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmProductWOTypeDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



