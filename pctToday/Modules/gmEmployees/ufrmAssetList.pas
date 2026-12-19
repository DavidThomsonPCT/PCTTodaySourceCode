unit ufrmAssetList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxDBLookupComboBox, cxCalendar,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, PCTResetGrid,
  Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, uGridOperations,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAssetList = class(TForm)
    dsHardware: TDataSource;
    grdAssetList: TcxGrid;
    tvHardware: TcxGridDBTableView;
    tvHardwaregrdKey: TcxGridDBColumn;
    tvHardwareID: TcxGridDBColumn;
    tvHardwareAssetType: TcxGridDBColumn;
    tvHardwareMake: TcxGridDBColumn;
    tvHardwareModel: TcxGridDBColumn;
    tvHardwareServiceTag: TcxGridDBColumn;
    tvHardwareStatusID: TcxGridDBColumn;
    tvHardwareAssetID: TcxGridDBColumn;
    tvHardwareFullName: TcxGridDBColumn;
    tvHardwareUserStatus: TcxGridDBColumn;
    tvHardwareAssignedDate: TcxGridDBColumn;
    tvHardwareLocation: TcxGridDBColumn;
    tvHardwareSoftwareInstalled: TcxGridDBColumn;
    lvHardware: TcxGridLevel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    dsLocations: TDataSource;
    dsStatus: TDataSource;
    qryLocations: TFDQuery;
    qryStatus: TFDQuery;
    qryHardware: TFDQuery;
    procedure FormShow(Sender: TObject);
  private
    FUserID: String;
    FBadgeNumber: integer;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
    property BadgeNumber: integer read FBadgeNumber write FBadgeNumber;
  end;

var
  frmAssetList: TfrmAssetList;

implementation

{$R *.dfm}

uses udmEmployees;

procedure TfrmAssetList.FormShow(Sender: TObject);
begin
  qryStatus.Close;
  qryStatus.Open();

  qryLocations.Close;
  qryLocations.Open();

  qryHardware.Close;
  qryHardware.ParamByName('BadgeNumber').Value := FBadgeNumber;
  qryHardware.Open();

  SaveGridToRegistry(tvHardware);
end;

procedure TfrmAssetList.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
