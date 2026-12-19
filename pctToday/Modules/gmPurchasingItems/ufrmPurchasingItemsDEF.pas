unit ufrmPurchasingItemsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, cxImage, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxImageComboBox, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCurrencyEdit, cxButtonEdit, udmPurchasingItems;

type
  TfrmPurchasingItemsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsItem: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPurchasingItems: TJvCaptionPanel;
    datItem: TFDQuery;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryManufacturers: TFDQuery;
    dsManufacturers: TDataSource;
    qryMainCategories: TFDQuery;
    dsMainCategories: TDataSource;
    qrySubCategories: TFDQuery;
    dsSubCategories: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cbManufacturerID: TcxDBLookupComboBox;
    edtPartNumber: TcxDBTextEdit;
    edtPartName: TcxDBTextEdit;
    mPartDescription: TcxDBMemo;
    imgPartImage: TcxDBImage;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cbMainCategoryID: TcxDBLookupComboBox;
    cbSubCategoryID: TcxDBLookupComboBox;
    cbPCTStockItem: TcxDBImageComboBox;
    tvVendors: TcxGridDBTableView;
    lvVendors: TcxGridLevel;
    grdVendors: TcxGrid;
    datVendors: TFDQuery;
    dsVendors: TDataSource;
    qryVendorsList: TFDQuery;
    dsVendorsList: TDataSource;
    tvVendorsCVID: TcxGridDBColumn;
    tvVendorsVendorID: TcxGridDBColumn;
    tvVendorsItemSKU: TcxGridDBColumn;
    tvVendorsItemPartNumber: TcxGridDBColumn;
    tvVendorsDescription: TcxGridDBColumn;
    tvVendorsVendorStockItem: TcxGridDBColumn;
    tvVendorsPrice: TcxGridDBColumn;
    tvVendorsUpdatePrice: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvVendorsUpdatePricePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvVendorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvVendorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datVendorsNewRecord(DataSet: TDataSet);
  private
    FCVID: integer;
    FUserID: String;
    FdmPurchasingItems: TdmPurchasingItems;
    { Private declarations }
  public
    { Public declarations }
    property dmPurchasingItems: TdmPurchasingItems read FdmPurchasingItems write FdmPurchasingItems;
    property CVID: integer read FCVID write FCVID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPurchasingItemsDEF: TfrmPurchasingItemsDEF;

implementation

uses ufrmPurchasingVendorItemsPriceDEF;

{$R *.dfm}

procedure TfrmPurchasingItemsDEF.acCancelExecute(Sender: TObject);
begin
  datItem.Cancel;
  datVendors.Cancel;
end;

procedure TfrmPurchasingItemsDEF.acNewExecute(Sender: TObject);
begin
  if datItem.State in dsEditModes then datItem.Post;
  if datVendors.State in dsEditModes then datVendors.Post;
  datItem.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmPurchasingItemsDEF.acSaveExecute(Sender: TObject);
begin
  if datItem.State in dsEditModes then datItem.Post;
  if datVendors.State in dsEditModes then datVendors.Post;
end;

procedure TfrmPurchasingItemsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datItem.Active and (datItem.State in dsEditModes)) or
      (datVendors.Active and (datVendors.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPurchasingItemsDEF.datVendorsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CVID').AsInteger := FCVID;
end;

procedure TfrmPurchasingItemsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datItem.State in dsEditModes) or (datVendors.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datItem.State in dsEditModes) then datItem.Post;
      if (datVendors.State in dsEditModes) then datVendors.Post;
    end
    else
    begin
      datItem.Cancel;
      datVendors.Cancel;
    end;
  end;
end;

procedure TfrmPurchasingItemsDEF.FormShow(Sender: TObject);
begin
  qryManufacturers.Close;
  qryManufacturers.Open();

  qryMainCategories.Close;
  qryMainCategories.Open();

  qrySubCategories.Close;
  qrySubCategories.Open();

  qryVendorsList.Close;
  qryVendorsList.Open();

  datItem.Close;
  datItem.ParamByName('CVID').AsInteger := FCVID;
  datItem.Open;

  datVendors.Close;
  datVendors.ParamByName('CVID').AsInteger := FCVID;
  datVendors.Open();

  if FCVID = 0 then datItem.Insert;
end;

procedure TfrmPurchasingItemsDEF.tvVendorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPurchasingItemsDEF.tvVendorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
	if (AItem = tvVendorsVendorID) or
    	 (AItem = tvVendorsItemSKU) or
     	  (AItem = tvVendorsVendorStockItem) or
      	 (AItem = tvVendorsUpdatePrice) then
    AAllow := True;
end;

procedure TfrmPurchasingItemsDEF.tvVendorsUpdatePricePropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID : integer;
  sVendorID, sCVID: String;
  frmPurchasingVendorItemsPriceDEF : TfrmPurchasingVendorItemsPriceDEF;
begin
  inherited;
  if tvVendors.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvVendors.Controller.SelectedRecords[0].RecordIndex;
  sCVID := VarToStr(tvVendors.DataController.GetValue(iRecordID, tvVendorsCVID.Index));
  sVendorID := VarToStr(tvVendors.DataController.GetValue(iRecordID, tvVendorsVendorID.Index));

  frmPurchasingVendorItemsPriceDEF := TfrmPurchasingVendorItemsPriceDEF.Create(self);
  try
    frmPurchasingVendorItemsPriceDEF.dmPurchasingItems := dmPurchasingItems;
    frmPurchasingVendorItemsPriceDEF.CVID := StrToIntDef(sCVID,0);
    frmPurchasingVendorItemsPriceDEF.VendorID := StrToIntDef(sVendorID,0);
    frmPurchasingVendorItemsPriceDEF.UserID := FUserID;
    frmPurchasingVendorItemsPriceDEF.ShowModal;
  finally
    frmPurchasingVendorItemsPriceDEF.Release;
    datVendors.Close;
    datVendors.ParamByName('CVID').AsInteger := FCVID;
    datVendors.Open;
    tvVendors.DataController.Search.Locate(tvVendorsCVID.Index, sCVID);
    Screen.Cursor := crDefault;
  end;
end;

end.

