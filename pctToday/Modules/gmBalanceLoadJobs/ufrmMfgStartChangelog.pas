unit ufrmMfgStartChangelog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxCalendar, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxDBEdit, cxLabel, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxMemo, cxCheckBox;

type
  TfrmMfgStartChangelog = class(TForm)
    qryChangelog: TFDQuery;
    dsChangelog: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    grdChangelog: TcxGrid;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogJobID: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogMfgStartDate: TcxGridDBColumn;
    tvChangelogNewMfgStartDate: TcxGridDBColumn;
    tvChangelogNotes: TcxGridDBColumn;
    tvChangelogApproved: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmMfgStartChangelog: TfrmMfgStartChangelog;

implementation

{$R *.dfm}

uses udmBalanceLoadJobs;

procedure TfrmMfgStartChangelog.FormShow(Sender: TObject);
begin
  qryChangelog.Close;
  qryChangelog.ParamByName('JobID').AsInteger := FJobID;
  qryChangelog.Open();
end;

end.
