unit ufrmSolidSurfaceLostBid;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ToolWin, System.Actions,
  Vcl.ActnList, Data.DB;

type
  TfrmSolidSurfaceLostBid = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    pnlLostBid: TJvCaptionPanel;
    Label18: TLabel;
    dbLostBidDate: TcxDBDateEdit;
    Label19: TLabel;
    edLostBidReason: TcxDBTextEdit;
    Label46: TLabel;
    edLostBidDetail: TcxDBTextEdit;
    Label42: TLabel;
    edAwardedTo: TcxDBTextEdit;
    Label43: TLabel;
    memLostBidComments: TcxDBMemo;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLostSale: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edtLostSaleDate: TcxDBDateEdit;
    edtLostSaleReason: TcxDBTextEdit;
    edtLostSaleDetail: TcxDBTextEdit;
    edtLostSaleAwardedTo: TcxDBTextEdit;
    mLostSaleComments: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
  private
    FIsAdmin: boolean;
    procedure SetIsAdmin(const Value: boolean);
    { Private declarations }
  public
    { Public declarations }
    sCounterTopID : string;
    property IsAdmin: boolean read FIsAdmin write SetIsAdmin;
  end;

var
  frmSolidSurfaceLostBid: TfrmSolidSurfaceLostBid;

implementation
uses udmSolidSurfaceTracking;

{$R *.dfm}

procedure TfrmSolidSurfaceLostBid.acSaveExecute(Sender: TObject);
begin
  dmSolidSurfaceTracking.qryLostBid.Post;
  self.Close;
end;

procedure TfrmSolidSurfaceLostBid.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := (dmSolidSurfaceTracking.qryLostBid.State = dsEdit);
end;

procedure TfrmSolidSurfaceLostBid.FormShow(Sender: TObject);
begin
  pnlLostSale.Visible := FIsAdmin;
  if not(pnlLostSale.Visible) then
  begin
    Self.Height := Self.Height - pnlLostSale.Height;
    Self.Caption := 'Lost Bid';
  end;

  with dmSolidSurfaceTracking.qryLostBid do
  begin
    Close;
    Parameters.ParamByName('CounterTopID').Value := sCounterTopID;
    Open;
  end;
end;

procedure TfrmSolidSurfaceLostBid.SetIsAdmin(const Value: boolean);
begin
  FIsAdmin := Value;
end;

end.
