unit ufrmAssignPOtoWorkorder;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxCalendar,
  cxTextEdit, cxImageComboBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxButtonEdit, Vcl.StdCtrls,
  PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin;

type
  TfrmAssignPOtoWorkorder = class(TForm)
    qryPOList: TFDQuery;
    dsPOList: TDataSource;
    pnlPurchaseOrders: TJvCaptionPanel;
    tvPOList: TcxGridDBTableView;
    lvPOList: TcxGridLevel;
    grdPOList: TcxGrid;
    tvPOListPO_Num: TcxGridDBColumn;
    tvPOListPONumMain: TcxGridDBColumn;
    tvPOListSplitNumber: TcxGridDBColumn;
    tvPOListDate_Issued: TcxGridDBColumn;
    tvPOListIssued_By: TcxGridDBColumn;
    tvPOListJobID: TcxGridDBColumn;
    tvPOListVendorID: TcxGridDBColumn;
    tvPOListVendor: TcxGridDBColumn;
    tvPOListDescription: TcxGridDBColumn;
    tvPOListJobNum: TcxGridDBColumn;
    tvPOListPart: TcxGridDBColumn;
    tvPOListProductLine: TcxGridDBColumn;
    tvPOListAmount: TcxGridDBColumn;
    tvPOListOrderReference: TcxGridDBColumn;
    tvPOListInHouseLabor: TcxGridDBColumn;
    tvPOListStage: TcxGridDBColumn;
    tvPOListPOStageDate: TcxGridDBColumn;
    tvPOListInstallCompleted: TcxGridDBColumn;
    tvPOListProductStage: TcxGridDBColumn;
    tvPOListProductStageDate: TcxGridDBColumn;
    tvPOListCancelledDate: TcxGridDBColumn;
    tvPOListCancelledBy: TcxGridDBColumn;
    tvPOListProductLineID: TcxGridDBColumn;
    tvPOListAccruedDate: TcxGridDBColumn;
    tvPOListSplitCount: TcxGridDBColumn;
    tvPOListPOType: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnAddPO: TButton;
    tvPOListAssign: TcxGridDBColumn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAssignPOtoWorkorder: TfrmAssignPOtoWorkorder;

implementation

{$R *.dfm}

uses udmOperations;

end.
