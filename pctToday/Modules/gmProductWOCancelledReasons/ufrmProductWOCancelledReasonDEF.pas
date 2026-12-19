unit ufrmProductWOCancelledReasonDEF;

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
  TfrmProductWOCancelledReasonDEF = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datProductWOCancelledReason: TADODataSet;
    dsProductWOCancelledReason: TDataSource;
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
  frmProductWOCancelledReasonDEF: TfrmProductWOCancelledReasonDEF;

implementation

uses uGasBinder, udmProductWOCancelledReasons;

{$R *.dfm}

procedure TfrmProductWOCancelledReasonDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datProductWOCancelledReason.Cancel;
end;

procedure TfrmProductWOCancelledReasonDEF.acNewExecute(Sender: TObject);
begin
  inherited;
  if datProductWOCancelledReason.State in [dsEdit, dsInsert] then datProductWOCancelledReason.Post;
  datProductWOCancelledReason.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmProductWOCancelledReasonDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datProductWOCancelledReason.State in [dsEdit, dsInsert] then datProductWOCancelledReason.Post;
end;

procedure TfrmProductWOCancelledReasonDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datProductWOCancelledReason.Active and (datProductWOCancelledReason.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProductWOCancelledReasonDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datProductWOCancelledReason.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datProductWOCancelledReason.Post
    else
      datProductWOCancelledReason.Cancel;
  end;
end;

procedure TfrmProductWOCancelledReasonDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmProductWOCancelledReasonDEF.FormShow(Sender: TObject);
begin
  inherited;
  datProductWOCancelledReason.Close;
  datProductWOCancelledReason.Parameters.ParamByName('ID').Value := FID;
  datProductWOCancelledReason.Open;

  if FID = 0 then datProductWOCancelledReason.Insert;
end;

procedure TfrmProductWOCancelledReasonDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmProductWOCancelledReasonDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



