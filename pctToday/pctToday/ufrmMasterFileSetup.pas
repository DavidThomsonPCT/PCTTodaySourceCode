unit ufrmMasterFileSetup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxCurrencyEdit, cxTextEdit,
  cxCalendar, PCTExpandAll, Vcl.ComCtrls, PCTCollapseAll, Vcl.ToolWin,
  Vcl.ExtCtrls;

type
  TfrmMasterFileSetup = class(TForm)
    qryMasterFiles: TFDQuery;
    dsMasterFiles: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvPCOID: TcxGridDBColumn;
    tvBuilderID: TcxGridDBColumn;
    tvProjectID: TcxGridDBColumn;
    tvBuilder: TcxGridDBColumn;
    tvProjectName: TcxGridDBColumn;
    tvPCO: TcxGridDBColumn;
    tvPlan: TcxGridDBColumn;
    tvNumberOfUnProcessedJobs: TcxGridDBColumn;
    tvPCOMasterCabinetFileComments: TcxGridDBColumn;
    tvMasterCabinetFile: TcxGridDBColumn;
    tvMasterCabinetFileComments: TcxGridDBColumn;
    tvMasterCabinetFileLoggedBy: TcxGridDBColumn;
    tvMasterCabinetFileLoggedDate: TcxGridDBColumn;
    tvEditsCount: TcxGridDBColumn;
    tvPCOCompleteDate: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMasterFileSetup: TfrmMasterFileSetup;

implementation

{$R *.dfm}

uses udmSalesDashBoard;

procedure TfrmMasterFileSetup.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmMasterFileSetup.FormShow(Sender: TObject);
begin
  qryMasterFiles.Close;
  qryMasterFiles.Open();
end;

end.
