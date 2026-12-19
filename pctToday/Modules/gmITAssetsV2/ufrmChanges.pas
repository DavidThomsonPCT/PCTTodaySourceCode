unit ufrmChanges;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid;

type
  TfrmChanges = class(TForm)
    tvAudit: TcxGridDBTableView;
    lvAudit: TcxGridLevel;
    grdAudit: TcxGrid;
    qryAudit: TFDQuery;
    dsAudit: TDataSource;
    tvAuditType: TcxGridDBColumn;
    tvAuditTableName: TcxGridDBColumn;
    tvAuditFieldName: TcxGridDBColumn;
    tvAuditOldValue: TcxGridDBColumn;
    tvAuditNewValue: TcxGridDBColumn;
    tvAuditUpdateDate: TcxGridDBColumn;
    tvAuditUserName: TcxGridDBColumn;
    tvAuditPK: TcxGridDBColumn;
    procedure tvAuditEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FTablename: string;
    FID: integer;
    procedure SetTablename(const Value: string);
    procedure SetID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property Tablename: string read FTablename write SetTablename;
    property ID: integer read FID write SetID;
  end;

var
  frmChanges: TfrmChanges;

implementation

{$R *.dfm}

uses udmAssets;

procedure TfrmChanges.FormShow(Sender: TObject);
begin
  qryAudit.Close;
  qryAudit.ParamByName('Tablename').AsString := FTablename;
  qryAudit.ParamByName('ID').AsInteger := FID;
  qryAudit.Open;
end;

procedure TfrmChanges.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmChanges.SetTablename(const Value: string);
begin
  FTablename := Value;
end;

procedure TfrmChanges.tvAuditEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
