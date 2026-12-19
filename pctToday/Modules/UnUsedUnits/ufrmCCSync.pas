unit ufrmCCSync;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.StdCtrls, Data.Win.ADODB, cxTextEdit, cxCalendar, cxCurrencyEdit;

type
  TfrmCCSync = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    btnOK: TButton;
    btnCancel: TButton;
    tvSync: TcxGridDBTableView;
    lvSync: TcxGridLevel;
    grdSync: TcxGrid;
    qryCC: TADODataSet;
    dsCC: TDataSource;
    updCC: TADOCommand;
    tvSyncJobID: TcxGridDBColumn;
    tvSyncJobNum: TcxGridDBColumn;
    tvSyncPart: TcxGridDBColumn;
    tvSyncContractor: TcxGridDBColumn;
    tvSyncJobName: TcxGridDBColumn;
    tvSyncDeliveryStatus: TcxGridDBColumn;
    tvSyncMfgStart: TcxGridDBColumn;
    tvSyncPlannedInstall: TcxGridDBColumn;
    tvSyncNextFollowUp: TcxGridDBColumn;
    tvSyncSiteReady: TcxGridDBColumn;
    tvSyncCommittedDelivery: TcxGridDBColumn;
    procedure btnCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCCSync: TfrmCCSync;

implementation

{$R *.dfm}

uses udmDeliveryForecast;

procedure TfrmCCSync.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmCCSync.btnOKClick(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  qryCC.DisableControls;
  qryCC.First;
  while not qryCC.eof do
  begin
    updCC.Parameters.ParamByName('JobID').Value := qryCC.FieldByName('JobID').AsInteger;
    updCC.Parameters.ParamByName('UserID').Value := FUserID;
    updCC.Execute;
    qryCC.Next;
  end;

  qryCC.First;
  qryCC.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmCCSync.FormShow(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  qryCC.Close;
  qryCC.Open;
  Screen.Cursor := crDefault;
end;

end.
