unit ufrmAppAudit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmAppAudit = class(TForm)
    qryAppAudit: TFDQuery;
    dsAppAudit: TDataSource;
    grdApps: TcxGrid;
    tvApps: TcxGridDBTableView;
    tvAppsAppID: TcxGridDBColumn;
    lvApps: TcxGridLevel;
    tvAppsUserID: TcxGridDBColumn;
    tvAppsOpenDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvAppsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    FAppID: String;
    { Private declarations }
  public
    { Public declarations }
    property AppID: String read FAppID write FAppID;
  end;

var
  frmAppAudit: TfrmAppAudit;

implementation

{$R *.dfm}

uses udmAssets;

procedure TfrmAppAudit.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmAppAudit.FormShow(Sender: TObject);
begin
  qryAppAudit.Close;
  qryAppAudit.ParamByName('AppID').AsString := FAppID;
  qryAppAudit.Open();
end;

procedure TfrmAppAudit.tvAppsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
