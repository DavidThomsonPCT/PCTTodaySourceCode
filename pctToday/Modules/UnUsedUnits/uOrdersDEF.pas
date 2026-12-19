unit uOrdersDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ExtCtrls, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions,
  Vcl.ActnList, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  Vcl.PlatformDefaultStyleActnCtrls, cxDBLookupComboBox, System.UITypes;

type
  TfrmOrdersDEF = class(TForm)
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    datOrderItems: TFDQuery;
    dsOrderItems: TDataSource;
    Panel1: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtID: TcxDBCurrencyEdit;
    datOrders: TFDQuery;
    dsOrders: TDataSource;
    cxLabel2: TcxLabel;
    edtCompleteDate: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    edtCompleteBy: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtOrderedDate: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    edtOrderedBy: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    grdOrders: TcxGrid;
    tvOrders: TcxGridDBTableView;
    lvOrders: TcxGridLevel;
    tvOrdersID: TcxGridDBColumn;
    tvOrdersOrderID: TcxGridDBColumn;
    tvOrdersSKUID: TcxGridDBColumn;
    tvOrdersOrderedQty: TcxGridDBColumn;
    tvOrdersOrderedBy: TcxGridDBColumn;
    tvOrdersOrderedDate: TcxGridDBColumn;
    qryProducts: TFDQuery;
    qrySizes: TFDQuery;
    qryColors: TFDQuery;
    dsProducts: TDataSource;
    dsSizes: TDataSource;
    dsColors: TDataSource;
    qrySKUs: TFDQuery;
    dsSKUs: TDataSource;
    datOrderItemsID: TFDAutoIncField;
    datOrderItemsOrderID: TIntegerField;
    datOrderItemsSKUID: TIntegerField;
    datOrderItemsOrderedQty: TIntegerField;
    datOrderItemsOrderedBy: TStringField;
    datOrderItemsOrderedDate: TSQLTimeStampField;
    datOrderItemsReceivedQty: TIntegerField;
    datOrderItemsReceivedBy: TStringField;
    datOrderItemsReceivedDate: TSQLTimeStampField;
    datOrderItemsProductID: TIntegerField;
    datOrderItemsSizeID: TIntegerField;
    datOrderItemsColorID: TIntegerField;
    tvOrdersProductID: TcxGridDBColumn;
    tvOrdersSizeID: TcxGridDBColumn;
    tvOrdersColorID: TcxGridDBColumn;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datOrdersAfterPost(DataSet: TDataSet);
    procedure datOrdersNewRecord(DataSet: TDataSet);
    procedure datOrderItemsNewRecord(DataSet: TDataSet);
  private
    FOrderID: Integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property OrderID: Integer read FOrderID write FOrderID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmOrdersDEF: TfrmOrdersDEF;

implementation

{$R *.dfm}

uses udmPrecisionMerchandise;

procedure TfrmOrdersDEF.acCancelExecute(Sender: TObject);
begin
  datOrders.Cancel;
  datOrderItems.Cancel;
end;

procedure TfrmOrdersDEF.acSaveExecute(Sender: TObject);
begin
  if datOrders.State in dsEditModes then datOrders.Post;
  if datOrderItems.State in dsEditModes then datOrderItems.Post;
end;

procedure TfrmOrdersDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOrders.Active and (datOrders.State in dsEditModes)) or
      (datOrderItems.Active and (datOrderItems.State in dsEditModes));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmOrdersDEF.datOrderItemsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OrderID').AsInteger := FOrderID;
  DataSet.FieldByName('OrderedDate').AsDateTime := Now;
  DataSet.FieldByName('OrderedBy').AsString := FUserID
end;

procedure TfrmOrdersDEF.datOrdersAfterPost(DataSet: TDataSet);
begin
  FOrderID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmOrdersDEF.datOrdersNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('OrderedDate').AsDateTime := Now;
  DataSet.FieldByName('OrderedBy').AsString := FUserID
end;

procedure TfrmOrdersDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datOrders.State in dsEditModes) or (datOrderItems.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOrders.State in dsEditModes then datOrders.Post;
      if datOrderItems.State in dsEditModes then datOrderItems.Post;
    end
    else
    begin
      datOrders.Cancel;
      datOrderItems.Cancel;
    end;
  end;
end;

procedure TfrmOrdersDEF.FormShow(Sender: TObject);
begin
  qrySKUs.Close;
  qrySKUs.Open();

  qryProducts.Close;
  qryProducts.Open();

  qrySizes.Close;
  qrySizes.Open();

  qryColors.Close;
  qryColors.Open();

  datOrders.Close;
  datOrders.ParamByName('OrderID').AsInteger := FOrderID;
  datOrders.Open();

  datOrderItems.Close;
  datOrderItems.ParamByName('OrderID').AsInteger := FOrderID;
  datOrderItems.Open();
end;

end.
