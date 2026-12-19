unit ufrmCounterTopBid;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  System.Actions, Vcl.ActnList, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxImageComboBox, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls;

type
  TfrmCounterTopBid = class(TForm)
    pnlToolBar: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    datCounterTop: TADODataSet;
    dsCounterTop: TDataSource;
    qryReason: TADODataSet;
    dsReason: TDataSource;
    pnlCounterTop: TJvCaptionPanel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    cbRequestCounterTopBid: TcxDBImageComboBox;
    mReasonForNoCounterTopBidComments: TcxDBMemo;
    cbReasonForNoCounterTopBid: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cbRequestCounterTopBidPropertiesCloseUp(Sender: TObject);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmCounterTopBid: TfrmCounterTopBid;

implementation

{$R *.dfm}

procedure TfrmCounterTopBid.acCancelExecute(Sender: TObject);
begin
  if datCounterTop.State in [dsEdit, dsInsert] then datCounterTop.Cancel;
end;

procedure TfrmCounterTopBid.acSaveExecute(Sender: TObject);
begin
  if datCounterTop.State in [dsEdit, dsInsert] then datCounterTop.Post;
end;

procedure TfrmCounterTopBid.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCounterTop.Active and (datCounterTop.State in [dsEdit, dsInsert]));

  acCancel.Enabled :=
    (datCounterTop.Active and (datCounterTop.State in [dsEdit, dsInsert]));
end;

procedure TfrmCounterTopBid.cbRequestCounterTopBidPropertiesCloseUp(
  Sender: TObject);
begin
  if cbRequestCounterTopBid.Text = 'Yes' then cbReasonForNoCounterTopBid.Clear;
  cbReasonForNoCounterTopBid.Enabled := cbRequestCounterTopBid.Text = 'No';
end;

procedure TfrmCounterTopBid.FormShow(Sender: TObject);
begin
  qryReason.Close;
  qryReason.Open;

  datCounterTop.Close;
  datCounterTop.Parameters.ParamByName('JobID').Value := FJobID;
  datCounterTop.Open;

  pnlCounterTop.Enabled := datCounterTop.RecordCount = 1;
end;

procedure TfrmCounterTopBid.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.
