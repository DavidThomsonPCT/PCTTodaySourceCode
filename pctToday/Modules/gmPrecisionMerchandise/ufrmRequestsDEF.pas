unit ufrmRequestsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDBLookupComboBox,
  System.UITypes, cxContainer, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxTextEdit, cxLabel, cxCurrencyEdit;

type
  TfrmRequestsDEF = class(TForm)
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    JvCaptionPanel1: TJvCaptionPanel;
    grdItems: TcxGrid;
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    datItems: TFDQuery;
    dsItems: TDataSource;
    tvItemsID: TcxGridDBColumn;
    tvItemsSKUID: TcxGridDBColumn;
    tvItemsProductID: TcxGridDBColumn;
    tvItemsSizeID: TcxGridDBColumn;
    tvItemsColorID: TcxGridDBColumn;
    tvItemsQty: TcxGridDBColumn;
    tvItemsLoggedBy: TcxGridDBColumn;
    tvItemsLoggedDate: TcxGridDBColumn;
    tvItemsLocationID: TcxGridDBColumn;
    tvItemsRequestReasonID: TcxGridDBColumn;
    qryReasons: TFDQuery;
    dsReasons: TDataSource;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    qryProducts: TFDQuery;
    dsProducts: TDataSource;
    qrySizes: TFDQuery;
    dsSizes: TDataSource;
    qryColors: TFDQuery;
    dsColors: TDataSource;
    qryLookupSKUID: TFDQuery;
    qryGetLocationID: TFDQuery;
    updSKULocationQty: TFDCommand;
    tvItemsRequestFor: TcxGridDBColumn;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel3: TcxLabel;
    edtID: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    edtRequestDate: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    edtRequestBy: TcxDBTextEdit;
    datRequests: TFDQuery;
    dsRequests: TDataSource;
    tvItemsRequestID: TcxGridDBColumn;
    tvItemsAccounting: TcxGridDBColumn;
    tvItemsHR: TcxGridDBColumn;
    JvCaptionPanel3: TJvCaptionPanel;
    tvStock: TcxGridDBTableView;
    lvStock: TcxGridLevel;
    grdStock: TcxGrid;
    qryStockList: TFDQuery;
    dsStockList: TDataSource;
    tvStockProductID: TcxGridDBColumn;
    tvStockSizeID: TcxGridDBColumn;
    tvStockColorID: TcxGridDBColumn;
    tvStockAccounting: TcxGridDBColumn;
    tvStockHR: TcxGridDBColumn;
    tvStockSize: TcxGridDBColumn;
    tvStockColor: TcxGridDBColumn;
    qryStock: TFDQuery;
    dsStock: TDataSource;
    datItemsID: TFDAutoIncField;
    datItemsRequestID: TIntegerField;
    datItemsSKUID: TIntegerField;
    datItemsProductID: TIntegerField;
    datItemsSizeID: TIntegerField;
    datItemsColorID: TIntegerField;
    datItemsQty: TIntegerField;
    datItemsLoggedBy: TStringField;
    datItemsLoggedDate: TSQLTimeStampField;
    datItemsLocationID: TIntegerField;
    datItemsRequestReasonID: TIntegerField;
    datItemsRequestFor: TStringField;
    datItemsCompleteBy: TStringField;
    datItemsCompleteDate: TSQLTimeStampField;
    datItemsAccounting: TIntegerField;
    datItemsHR: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure tvItemsProductIDPropertiesChange(Sender: TObject);
    procedure tvItemsSizeIDPropertiesChange(Sender: TObject);
    procedure tvItemsColorIDPropertiesChange(Sender: TObject);
    procedure tvItemsProductIDPropertiesInitPopup(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datItemsBeforePost(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datItemsNewRecord(DataSet: TDataSet);
    procedure datItemsAfterPost(DataSet: TDataSet);
    procedure datRequestsNewRecord(DataSet: TDataSet);
    procedure datRequestsAfterPost(DataSet: TDataSet);
    procedure tvItemsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvItemsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvItemsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
  private
    FUserID: string;
    FProductID, FSizeID, FColorID: integer;
    FRequestID: integer;
    function GetSKUID(aProductID, aSizeID, aColorID: integer): integer;
    function GetLocationID(const aUserID: String): integer;
    procedure ReduceLocationQty(const aSKUID, aLocationID, aQty: integer);
    { Private declarations }
  public
    { Public declarations }
    property RequestID: integer read FRequestID write FRequestID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmRequestsDEF: TfrmRequestsDEF;

implementation

{$R *.dfm}

uses udmPrecisionMerchandise;

procedure TfrmRequestsDEF.acCancelExecute(Sender: TObject);
begin
  datRequests.Cancel;
  datItems.Cancel;

  qryProducts.Filtered := False;
  qrySizes.Filtered := False;
  qryColors.Filtered := False;
end;

procedure TfrmRequestsDEF.acSaveExecute(Sender: TObject);
begin
  if datRequests.State in dsEditModes then datRequests.Post;
  if datItems.State in dsEditModes then datItems.Post;

  qryProducts.Filtered := False;
  qrySizes.Filtered := False;
  qryColors.Filtered := False;
end;

procedure TfrmRequestsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datRequests.Active and (datRequests.State in dsEditModes)) or
      (datItems.Active and (datItems.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmRequestsDEF.datItemsAfterPost(DataSet: TDataSet);
begin
  ReduceLocationQty
      (DataSet.FieldByName('SKUID').AsInteger,DataSet.FieldByName('LocationID').AsInteger,DataSet.FieldByName('Qty').AsInteger);
end;

procedure TfrmRequestsDEF.datItemsBeforePost(DataSet: TDataSet);
begin
  if datRequests.State in dsEditModes then datRequests.Post;

  DataSet.FieldByName('RequestID').AsInteger := FRequestID;
  DataSet.FieldByName('SKUID').AsInteger :=
    GetSKUID(DataSet.FieldByName('ProductID').AsInteger,
      DataSet.FieldByName('SizeID').AsInteger,
       DataSet.FieldByName('ColorID').AsInteger);
end;

procedure TfrmRequestsDEF.datItemsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('RequestID').AsInteger := FRequestID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;

  var iLocationID := GetLocationID(FUserID);
  if iLocationID <> 0 then DataSet.FieldByName('LocationID').AsInteger := iLocationID;
end;

procedure TfrmRequestsDEF.datRequestsAfterPost(DataSet: TDataSet);
begin
  FRequestID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmRequestsDEF.datRequestsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('RequestDate').AsDateTime := Now;
  DataSet.FieldByName('RequestBy').AsString := FUserID
end;

procedure TfrmRequestsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datItems.State in dsEditModes) or (datRequests.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datRequests.State in dsEditModes then datRequests.Post;
      if datItems.State in dsEditModes then datItems.Post;
    end
    else
    begin
      datRequests.Cancel;
      datItems.Cancel;
    end;
  end;
end;

procedure TfrmRequestsDEF.FormShow(Sender: TObject);
begin
  qryProducts.Close;
  qryProducts.Open();

  qrySizes.Close;
  qrySizes.Open();

  qryColors.Close;
  qryColors.Open();

  qryReasons.Close;
  qryReasons.Open();

  qryLocations.Close;
  qryLocations.Open();

  qryLookupSKUID.Close;
  qryLookupSKUID.Open();

  qryStock.Close;
  qryStock.Open();
  qryStockList.Close;
  qryStockList.Open();

  datRequests.Close;
  datRequests.ParamByName('RequestID').AsInteger := FRequestID;
  datRequests.Open();
  if FRequestID = 0 then datRequests.Insert;

  datItems.Close;
  datItems.ParamByName('RequestID').AsInteger := FRequestID;
  datItems.Open();
end;

function TfrmRequestsDEF.GetLocationID(const aUserID: String): integer;
begin
  Result := -1;
  qryGetLocationID.Close;
  qryGetLocationID.ParamByName('UserID').AsString := FUserID;
  qryGetLocationID.Open();
  if qryGetLocationID.RecordCount = 1 then
  begin
    Result := qryGetLocationID.FieldByName('LocationID').AsInteger;
  end;
end;

function TfrmRequestsDEF.GetSKUID(aProductID, aSizeID,
  aColorID: integer): integer;
begin
  Result := -1;
  if qryLookupSKUID.Locate('ProductID;SizeID;ColorID',VarArrayOf([aProductID, aSizeID, aColorID]),[]) then
  begin
    Result := qryLookupSKUID.FieldByName('SKUID').AsInteger;
  end;
end;

procedure TfrmRequestsDEF.ReduceLocationQty(const aSKUID, aLocationID,
  aQty: integer);
begin
  updSKULocationQty.ParamByName('SKUID').AsInteger := aSKUID;
  updSKULocationQty.ParamByName('LocationID').AsInteger := aLocationID;
  updSKULocationQty.ParamByName('Qty').AsInteger := aQty;
  updSKULocationQty.Execute();
end;

procedure TfrmRequestsDEF.tvItemsCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmRequestsDEF.tvItemsColorIDPropertiesChange(Sender: TObject);
begin
  FColorID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qryColors.Filter := 'ProductID = '+IntToStr(FProductID) + ' AND SizeID = '+IntToStr(FSizeID)+ ' AND ColorID = '+IntToStr(FColorID);
  qryStockList.Filter := 'ProductID = '+IntToStr(FProductID) + ' AND SizeID = '+IntToStr(FSizeID)+ ' AND ColorID = '+IntToStr(FColorID);
end;

procedure TfrmRequestsDEF.tvItemsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmRequestsDEF.tvItemsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if (tvItems.Controller.FocusedRowIndex = -1) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmRequestsDEF.tvItemsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmRequestsDEF.tvItemsProductIDPropertiesChange(Sender: TObject);
begin
  FProductID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qrySizes.Filter := 'ProductID = '+IntToStr(FProductID);
  qryStockList.Filter := 'ProductID = '+IntToStr(FProductID);
end;

procedure TfrmRequestsDEF.tvItemsProductIDPropertiesInitPopup(Sender: TObject);
begin
  qryProducts.Filtered := True;
  qrySizes.Filtered := True;
  qryColors.Filtered := True;
end;

procedure TfrmRequestsDEF.tvItemsSizeIDPropertiesChange(Sender: TObject);
begin
  FSizeID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qryColors.Filter := 'ProductID = '+IntToStr(FProductID) + ' AND SizeID = '+IntToStr(FSizeID);
  qryStockList.Filter := 'ProductID = '+IntToStr(FProductID) + ' AND SizeID = '+IntToStr(FSizeID);
end;

end.
