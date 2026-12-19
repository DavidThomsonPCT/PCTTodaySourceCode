unit ufrmCustomFinishProcess;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, Vcl.StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ToolWin, System.Actions, Vcl.ActnList, Data.DB,
  cxHyperLinkEdit;

type
  TfrmCustomFinishProcess = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    dbSprayOutDate: TcxDBDateEdit;
    Label2: TLabel;
    dbApprovedByAdmin: TcxDBDateEdit;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dbDoorSprayOut: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    dbDoorApproved: TcxDBDateEdit;
    cxDBHyperLinkEdit1: TcxDBHyperLinkEdit;
    Label5: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sCCID : string;
  end;

var
  frmCustomFinishProcess: TfrmCustomFinishProcess;

implementation
uses udmManufQuantities;

{$R *.dfm}

procedure TfrmCustomFinishProcess.acCancelExecute(Sender: TObject);
begin
  inherited;
  dmManufQuantities.qryCustomFinishDEF.Cancel;
end;

procedure TfrmCustomFinishProcess.acSaveExecute(Sender: TObject);
begin
  inherited;
  if dmManufQuantities.qryCustomFinishDEF.State in [dsInsert, dsEdit] then dmManufQuantities.qryCustomFinishDEF.Post;
end;

procedure TfrmCustomFinishProcess.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  if (dmManufQuantities.qryCustomFinishDEF.Active)  then
    begin
      acSave.Enabled := (dmManufQuantities.qryCustomFinishDEF.State in [dsEdit, dsInsert])  ;
      acCancel.Enabled := (dmManufQuantities.qryCustomFinishDEF.State in [dsEdit, dsInsert]);
    end;
end;

procedure TfrmCustomFinishProcess.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;

end;

procedure TfrmCustomFinishProcess.FormShow(Sender: TObject);
begin
  inherited;
  with dmManufQuantities.qryCustomFinishDEF do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM CC_Main WHERE CC_ID = '+sCCID+' ');
    Open;
  end;
end;

end.
