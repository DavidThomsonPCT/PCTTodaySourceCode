unit ufrmBidComments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  Data.DB, Data.Win.ADODB, cxTextEdit, cxMemo, cxDBEdit;

type
  TfrmBidComments = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnSave: TButton;
    btnCancel: TButton;
    cxDBMemo1: TcxDBMemo;
    datCustomTeamLog: TADODataSet;
    dsCustomTeamLog: TDataSource;
    Label1: TLabel;
    procedure btnSaveClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    FJobID: Integer;
    procedure SetJobID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
  end;

var
  frmBidComments: TfrmBidComments;

implementation

{$R *.dfm}

uses udmBidReport;

procedure TfrmBidComments.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmBidComments.btnSaveClick(Sender: TObject);
begin
  if datCustomTeamlog.State in [dsEdit] then datCustomTeamlog.Post;
  Close;
end;

procedure TfrmBidComments.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCustomTeamlog.State in [dsEdit] then
  begin
    if (MessageDlg('Do you want save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCustomTeamlog.Post;
  end;
end;

procedure TfrmBidComments.FormShow(Sender: TObject);
begin
  datCustomTeamLog.Close;
  datCustomTeamLog.Parameters.ParamByName('JobID').Value := FJobID;
  datCustomTeamLog.Open;
  cxDBMemo1.Enabled := datCustomTeamLog.RecordCount = 1;
end;

procedure TfrmBidComments.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

end.
