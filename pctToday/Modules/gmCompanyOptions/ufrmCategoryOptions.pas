unit ufrmCategoryOptions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, cxTextEdit, cxCalendar, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls;

type
  TfrmCategoryOptions = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    tvOptions: TcxGridDBTableView;
    lvOptions: TcxGridLevel;
    grdOptions: TcxGrid;
    qryOptions: TFDQuery;
    dsOptions: TDataSource;
    tvOptionsID: TcxGridDBColumn;
    tvOptionsOptionCode: TcxGridDBColumn;
    tvOptionsDescription: TcxGridDBColumn;
    tvOptionsCategoriesID: TcxGridDBColumn;
    tvOptionsLoggedDate: TcxGridDBColumn;
    tvOptionsLoggedBy: TcxGridDBColumn;
    tvOptionsInactiveDate: TcxGridDBColumn;
    tvOptionsSelectCount: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    FCategoriesID: integer;
    { Private declarations }
  public
    { Public declarations }
    property CategoriesID: integer read FCategoriesID write FCategoriesID;
  end;

var
  frmCategoryOptions: TfrmCategoryOptions;

implementation

{$R *.dfm}

uses udmCompanyOptions;

procedure TfrmCategoryOptions.FormShow(Sender: TObject);
begin
  qryOptions.Close;
  qryOptions.ParamByName('CategoriesID').AsInteger := FCategoriesID;
  qryOptions.Open();
end;

end.
