unit ufrmPurchasingVendorItemsPriceDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxDBData, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, cxLabel, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit,
  cxCalendar, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, udmPurchasingItems;

type
  TfrmPurchasingVendorItemsPriceDEF = class(TForm)
    datPriceHistory: TFDQuery;
    dsPriceHistory: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryVendorSKU: TFDQuery;
    dsVendorSKU: TDataSource;
    tvPrices: TcxGridDBTableView;
    lvPrices: TcxGridLevel;
    grdPrices: TcxGrid;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtVendor: TcxDBTextEdit;
    edtItemSKU: TcxDBTextEdit;
    acNew: TAction;
    btnNew: TToolButton;
    tvPricesID: TcxGridDBColumn;
    tvPricesVendorID: TcxGridDBColumn;
    tvPricesCVID: TcxGridDBColumn;
    tvPricesPrice: TcxGridDBColumn;
    tvPricesExpirationDate: TcxGridDBColumn;
    tvPricesLoggedBy: TcxGridDBColumn;
    tvPricesLoggedDate: TcxGridDBColumn;
    procedure datPriceHistoryNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvPricesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPricesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FCVID: integer;
    FVendorID: integer;
    FUserID: string;
    FdmPurchasingItems: TdmPurchasingItems;
    { Private declarations }
  public
    { Public declarations }
    property dmPurchasingItems: TdmPurchasingItems read FdmPurchasingItems write FdmPurchasingItems;
    property CVID: integer read FCVID write FCVID;
    property VendorID: integer read FVendorID write FVendorID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmPurchasingVendorItemsPriceDEF: TfrmPurchasingVendorItemsPriceDEF;

implementation

{$R *.dfm}

procedure TfrmPurchasingVendorItemsPriceDEF.acCancelExecute(Sender: TObject);
begin
  datPriceHistory.Cancel;
end;

procedure TfrmPurchasingVendorItemsPriceDEF.acNewExecute(Sender: TObject);
begin
  if datPriceHistory.State in dsEditModes then datPriceHistory.Post;
  datPriceHistory.Insert;
end;

procedure TfrmPurchasingVendorItemsPriceDEF.acSaveExecute(Sender: TObject);
begin
  if datPriceHistory.State in dsEditModes then datPriceHistory.Post;
end;

procedure TfrmPurchasingVendorItemsPriceDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPriceHistory.Active and (datPriceHistory.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPurchasingVendorItemsPriceDEF.datPriceHistoryNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('VendorID').AsInteger := FVendorID;
  DataSet.FieldByName('CVID').AsInteger := FCVID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmPurchasingVendorItemsPriceDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPriceHistory.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datPriceHistory.Post
    else
      datPriceHistory.Cancel;
  end;
end;

procedure TfrmPurchasingVendorItemsPriceDEF.FormShow(Sender: TObject);
begin
  qryVendorSKU.Close;
  qryVendorSKU.ParamByName('CVID').AsInteger := FCVID;
  qryVendorSKU.ParamByName('VendorID').AsInteger := FVendorID;
  qryVendorSKU.Open();

  datPriceHistory.Close;
  datPriceHistory.ParamByName('CVID').AsInteger := FCVID;
  datPriceHistory.ParamByName('VendorID').AsInteger := FVendorID;
  datPriceHistory.Open();
end;

procedure TfrmPurchasingVendorItemsPriceDEF.tvPricesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPurchasingVendorItemsPriceDEF.tvPricesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPricesPrice) or (AItem = tvPricesExpirationDate) then
    AAllow := True;
end;

end.
