unit ufrmPOSplitReasonDEF;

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
  TfrmPOSplitReasonDEF = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datPOSplitReason: TADODataSet;
    dsPOSplitReason: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    Label1: TLabel;
    Requirement: TLabel;
    edtMaterialLabor: TcxDBComboBox;
    edtSplitReason: TcxDBTextEdit;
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
  frmPOSplitReasonDEF: TfrmPOSplitReasonDEF;

implementation

uses uGasBinder, udmPOSplitReasons;

{$R *.dfm}

procedure TfrmPOSplitReasonDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datPOSplitReason.Cancel;
end;

procedure TfrmPOSplitReasonDEF.acNewExecute(Sender: TObject);
begin
  inherited;
  if datPOSplitReason.State in [dsEdit, dsInsert] then datPOSplitReason.Post;
  datPOSplitReason.Insert;
  edtMaterialLabor.SetFocus;
end;

procedure TfrmPOSplitReasonDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datPOSplitReason.State in [dsEdit, dsInsert] then datPOSplitReason.Post;
end;

procedure TfrmPOSplitReasonDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datPOSplitReason.Active and (datPOSplitReason.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPOSplitReasonDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datPOSplitReason.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPOSplitReason.Post
    else
      datPOSplitReason.Cancel;
  end;
end;

procedure TfrmPOSplitReasonDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmPOSplitReasonDEF.FormShow(Sender: TObject);
begin
  inherited;
  datPOSplitReason.Close;
  datPOSplitReason.Parameters.ParamByName('ID').Value := FID;
  datPOSplitReason.Open;

  if FID = 0 then datPOSplitReason.Insert;
end;

procedure TfrmPOSplitReasonDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmPOSplitReasonDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



