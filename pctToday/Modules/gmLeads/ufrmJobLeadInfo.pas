unit ufrmJobLeadInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit;

type
  TfrmJobLeadInfo = class(TForm)
    pnlJobLeadInfo: TJvCaptionPanel;
    pnlBottom: TPanel;
    btnClose: TButton;
    qryLeads: TADODataSet;
    dsLeads: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtLeadProvider: TcxDBTextEdit;
    edtLeadType: TcxDBTextEdit;
    edtLead_Category: TcxDBTextEdit;
    edtLeadSource: TcxDBTextEdit;
    edtLoggedInBy: TcxDBTextEdit;
    edtLoginDate: TcxDBDateEdit;
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmJobLeadInfo: TfrmJobLeadInfo;

implementation

{$R *.dfm}

uses udmLeads;

procedure TfrmJobLeadInfo.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmJobLeadInfo.FormShow(Sender: TObject);
begin
  qryLeads.Close;
  qryLeads.Parameters.ParamByName('JobID').Value := FJobID;
  qryLeads.Open;
end;

procedure TfrmJobLeadInfo.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.
