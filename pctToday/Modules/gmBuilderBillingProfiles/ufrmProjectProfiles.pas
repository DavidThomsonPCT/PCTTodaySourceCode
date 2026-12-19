unit ufrmProjectProfiles;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCurrencyEdit, cxTextEdit, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmProjectProfiles = class(TForm)
    tvProfiles: TcxGridDBTableView;
    lvProfiles: TcxGridLevel;
    grdProfiles: TcxGrid;
    qryProfiles: TFDQuery;
    dsProfiles: TDataSource;
    tvProfilesID: TcxGridDBColumn;
    tvProfilesBuilderID: TcxGridDBColumn;
    tvProfilesProjectName: TcxGridDBColumn;
    tvProfilesJobBillingProfile: TcxGridDBColumn;
    tvProfilesWorkOrderBillingProfile: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvProfilesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProfilesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FBuilderID: integer;
    { Private declarations }
  public
    { Public declarations }
    property BuilderID: integer read FBuilderID write FBuilderID;
  end;

var
  frmProjectProfiles: TfrmProjectProfiles;

implementation

{$R *.dfm}

uses udmBuilderBillingProfiles;

procedure TfrmProjectProfiles.FormShow(Sender: TObject);
begin
  qryProfiles.Close;
  qryProfiles.ParamByName('BuilderID').AsInteger := FBuilderID;
  qryProfiles.Open();
end;

procedure TfrmProjectProfiles.tvProfilesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmProjectProfiles.tvProfilesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
