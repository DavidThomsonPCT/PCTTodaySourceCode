unit ufrmMTOOptions;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, ToolWin,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, DBClient, Provider, ADODB, cxTextEdit,
  cxCurrencyEdit, ActnList, StdCtrls, cxContainer, cxLabel, cxDBLabel,
  cxButtonEdit, Midaslib, cxCheckBox, JvXPCore, JvXPButtons, PCTExpandAll,
  PCTCollapseAll, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  System.Actions, dxScrollbarAnnotations, dxUIAClasses, Vcl.AppEvnts,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.UITypes;

type
  TfrmMTOOptions = class(TForm)
    dsOptions: TDataSource;
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    grdItems: TcxGrid;
    tvItemsQuantity: TcxGridDBColumn;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvItemsOPID: TcxGridDBColumn;
    tvItemsCategory: TcxGridDBColumn;
    tvItemsTerminology: TcxGridDBColumn;
    tvItemsUnitOfMeasure: TcxGridDBColumn;
    tvItemsVendorDescription: TcxGridDBColumn;
    tvItemsVendorPartNum: TcxGridDBColumn;
    tvItemsVendor: TcxGridDBColumn;
    tvItemsDistributor: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    gbSearch: TGroupBox;
    edtQuickSearch: TEdit;
    JvXPToolButton1: TJvXPToolButton;
    tvItemsStockItem: TcxGridDBColumn;
    tvItemsDist_Cost: TcxGridDBColumn;
    datOptions: TFDQuery;
    datMTOOrders: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure QuickSearch(aPart: String);
    procedure edtQuickSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    FProductID: integer;
    FMTOID: Integer;
    FChanged: boolean;
    FUserID: String;
    procedure CreateMTOItems;
    { Private declarations }
  public
    { Public declarations }
    property MTOID: Integer read FMTOID write FMTOID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMTOOptions: TfrmMTOOptions;

implementation

uses udmMTO, ugasBinder;

{$R *.dfm}

procedure TfrmMTOOptions.acCancelExecute(Sender: TObject);
begin
  inherited;
  if datOptions.State in [dsEdit, dsInsert] then datOptions.Post;
  datOptions.CancelUpdates;
end;

procedure TfrmMTOOptions.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datOptions.State in [dsEdit, dsInsert] then datOptions.Post;

  tvItems.DataController.Filter.BeginUpdate;
  try
    tvItems.DataController.Filter.Root.Clear;
    tvItems.DataController.Filter.Root.AddItem
        (tvItemsQuantity, foNotLike, '','blank');
  finally
    tvItems.DataController.Filter.Active := True;
    tvItems.DataController.Filter.EndUpdate;
  end;

  if (MessageDlg('Are you sure you want to create MTOs for these items?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreateMTOItems;
    FChanged := False;
  end;
end;

procedure TfrmMTOOptions.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datOptions.Active and ((datOptions.State in [dsEdit, dsInsert]) or (datOptions.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMTOOptions.CreateMTOItems;
var
  sSpecPath, sAppServer : string;
begin
  datMTOOrders.Close;
  datMTOOrders.ParamByName('MTOID').Value := FMTOID;
  datMTOOrders.Open;

  datOptions.DisableControls;

  datOptions.First;
  while not datOptions.eof do
  begin
    if datOptions.FieldByName('Quantity').AsInteger > 0 then
    begin
      datMTOOrders.Insert;
      datMTOOrders.FieldByName('MTO_ID').AsInteger := FMTOID;
      datMTOOrders.FieldByName('PartNum').AsString := datOptions.FieldByName('VendorPartNum').AsString;
      datMTOOrders.FieldByName('PartDescription').AsString := datOptions.FieldByName('VendorDescription').AsString;
//      datMTOOrders.FieldByName('Material').AsString := cdsItems.FieldByName('ProductType').AsString;
      datMTOOrders.FieldByName('Manuf').AsString := datOptions.FieldByName('Vendor').AsString;
      datMTOOrders.FieldByName('UOM').AsString := datOptions.FieldByName('UnitOfMeasure').AsString;
      datMTOOrders.FieldByName('Qty').AsInteger := datOptions.FieldByName('Quantity').AsInteger;
//      datMTOOrders.FieldByName('Link').AsString := cdsOptions.FieldByName('Quantity').AsInteger; Add to next release
      datMTOOrders.FieldByName('Order_LoggedInDate').AsDateTime := Now;
      datMTOOrders.FieldByName('Order_LoggedInBy').AsString := FUserID;
      datMTOOrders.FieldByName('ItemSourceID').AsString := 'N';
      datMTOOrders.FieldByName('POPrice').AsCurrency := StrToFloatDef(datOptions.FieldByName('Dist_Cost').AsString,0);

      sAppServer := gasBinder.sAppServerName;
      sSpecPath := '\\pct-fs1\Sales Share\Catalog\Product Catalog\Specs\';
      sSpecPath := sSpecPath + datOptions.FieldByName('OPID').AsString + '.pdf';

      if FileExists(sSpecPath) then datMTOOrders.FieldByName('SpecPage').AsString := sSpecPath;
      datMTOOrders.Post;
    end;
    datOptions.Next;
  end;
  datOptions.First;
  datOptions.EnableControls;
end;

procedure TfrmMTOOptions.edtQuickSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  QuickSearch(edtQuickSearch.Text);
end;

procedure TfrmMTOOptions.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datOptions.State in [dsEdit, dsInsert] then datOptions.Post;
  if datOptions.ChangeCount > 0 then
  begin
    if (MessageDlg('Items have Quantities, do you want to keep them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSaveExecute(self);
    end;
  end;
end;

procedure TfrmMTOOptions.FormShow(Sender: TObject);
begin
  inherited;
  datOptions.Close;
  datOptions.ParamByName('ProductID').Value := FProductID;
  datOptions.Open;
end;

procedure TfrmMTOOptions.btnPostClick(Sender: TObject);
begin
  inherited;
  if datOptions.State in [dsEdit, dsInsert] then datOptions.Post;
  CreateMTOItems;
end;

procedure TfrmMTOOptions.tvItemsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMTOOptions.tvItemsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = tvItemsQuantity then AAllow := True else AAllow := False;
end;

procedure TfrmMTOOptions.QuickSearch(aPart: string);
var
  FPart: string;
begin
  datOptions.Filtered := False;
  if Length(aPart) <> 0 then
  begin
    FPart := QuotedStr('%'+UpperCase(aPart)+'%');
    datOptions.Filter := '(Upper(Terminology) LIKE '+FPart+') or (Upper(VendorPartNum) LIKE '+FPart+')';
    datOptions.Filtered := True;
  end;
end;

end.
