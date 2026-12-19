unit ufrmPurchaseOrders;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, Data.Win.ADODB, PCTExpandAll, PCTCollapseAll, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, cxTextEdit, cxCalendar, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmPurchaseOrders = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    ToolButton1: TToolButton;
    pnlPO: TJvCaptionPanel;
    tvPO: TcxGridDBTableView;
    lvPO: TcxGridLevel;
    grdPO: TcxGrid;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    dsPOs: TDataSource;
    qryPOs: TFDQuery;
    tvPOJobID: TcxGridDBColumn;
    tvPOPONum: TcxGridDBColumn;
    tvPOProductLine: TcxGridDBColumn;
    tvPODate_Issued: TcxGridDBColumn;
    tvPOCompleteDate: TcxGridDBColumn;
    tvPOSentToVendorDate: TcxGridDBColumn;
    tvPOAckByVendorDate: TcxGridDBColumn;
    tvPOMaterialReceivedDate: TcxGridDBColumn;
    tvPOMaterialDeliveredDate: TcxGridDBColumn;
    tvPOMatLab: TcxGridDBColumn;
    tvPOAmount: TcxGridDBColumn;
    tvPOProductLineID: TcxGridDBColumn;
    procedure tvPOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvPODblClick(Sender: TObject);
  private
    FJobID: integer;
    FProductLineID: integer;
    FUserID: String;
    FShowInput: boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
    property ShowInput: boolean read FShowInput write FShowInput;
  end;

var
  frmPurchaseOrders: TfrmPurchaseOrders;

implementation

{$R *.dfm}

uses udmOperations, ufrmProductPurchaseOrderDEF;

procedure TfrmPurchaseOrders.FormShow(Sender: TObject);
begin
  qryPOS.Close;
  qryPOs.ParamByName('JobID').AsInteger := FJobID;
  qryPOs.ParamByName('ProductLineID').AsInteger := ProductLineID;
  qryPOs.Open();
end;

procedure TfrmPurchaseOrders.tvPOCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPurchaseOrders.tvPODblClick(Sender: TObject);
var
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  iRecordID : integer;
  sJobID, sPONum, sProductLineID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      FBookMark := TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark;
      iRecordID := tvPO.Controller.SelectedRecords[0].RecordIndex;
      sPONum := VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOPONum.Index));
      sJobID := VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOJobID.Index));
      sProductLineID := VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOProductLineID.Index));

      frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
      try
        frmProductPurchaseOrderDEF.PONum := StrToIntDef(sPONum,0);
        frmProductPurchaseOrderDEF.JobID := StrToIntDef(sJobID,0);
        frmProductPurchaseOrderDEF.UserID := FUserID;
        frmProductPurchaseOrderDEF.ProductLineID := StrToIntDef(sProductLineID,0);
        frmProductPurchaseOrderDEF.ShowInput := FShowInput;
        frmProductPurchaseOrderDEF.ShowModal;
      finally
        frmProductPurchaseOrderDEF.Release;
        qryPOs.Close;
        qryPOs.Open();
        TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark := FBookMark;
        tvPO.DataController.Search.Locate(tvPOPONum.Index, sPONum);
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPurchaseOrders.tvPOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
