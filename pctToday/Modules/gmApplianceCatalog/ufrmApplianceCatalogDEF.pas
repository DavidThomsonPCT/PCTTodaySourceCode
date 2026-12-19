                                                                  unit ufrmApplianceCatalogDEF;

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
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxHyperLinkEdit, dxUIAClasses;

type
  TfrmApplianceCatalogDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsCatalog: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlApplianceCatalog: TJvCaptionPanel;
    datCatalog: TFDQuery;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtModel: TcxDBTextEdit;
    Label5: TLabel;
    edtSize: TcxDBCurrencyEdit;
    Label6: TLabel;
    Label7: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label8: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    cbVendorID: TcxDBLookupComboBox;
    cbBrand: TcxDBLookupComboBox;
    cbTypeID: TcxDBLookupComboBox;
    qryVendor: TFDQuery;
    qryBrand: TFDQuery;
    qryType: TFDQuery;
    dsVendor: TDataSource;
    dsBrand: TDataSource;
    dsType: TDataSource;
    mDescription: TcxDBMemo;
    Label9: TLabel;
    edtWebSite: TcxDBHyperLinkEdit;
    datCost: TFDQuery;
    dsCost: TDataSource;
    grdCost: TcxGrid;
    tvCost: TcxGridDBTableView;
    tvCostID: TcxGridDBColumn;
    tvCostApplianceCatalogID: TcxGridDBColumn;
    tvCostUMRP: TcxGridDBColumn;
    tvCostDealerCost: TcxGridDBColumn;
    tvCostFreight: TcxGridDBColumn;
    tvCostCostStart: TcxGridDBColumn;
    tvCostCostEnd: TcxGridDBColumn;
    tvCostLoggedBy: TcxGridDBColumn;
    tvCostLoggedDate: TcxGridDBColumn;
    lvCost: TcxGridLevel;
    pnlAccessories: TJvCaptionPanel;
    pnlModels: TJvCaptionPanel;
    qryAccessories: TFDQuery;
    qryModels: TFDQuery;
    dsAccessories: TDataSource;
    dsModels: TDataSource;
    tvAccessories: TcxGridDBTableView;
    lvAccessories: TcxGridLevel;
    grdAccessories: TcxGrid;
    tvAccessoriesID: TcxGridDBColumn;
    tvAccessoriesModel: TcxGridDBColumn;
    tvAccessoriesVendorID: TcxGridDBColumn;
    tvAccessoriesBrandID: TcxGridDBColumn;
    tvAccessoriesTypeID: TcxGridDBColumn;
    tvAccessoriesSize: TcxGridDBColumn;
    tvAccessoriesDescription: TcxGridDBColumn;
    tvAccessoriesWebSite: TcxGridDBColumn;
    tvAccessoriesLoggedBy: TcxGridDBColumn;
    tvAccessoriesLoggedDate: TcxGridDBColumn;
    tvAccessoriesBrand: TcxGridDBColumn;
    tvAccessoriesApplianceType: TcxGridDBColumn;
    tvAccessoriesCostID: TcxGridDBColumn;
    tvAccessoriesUMRP: TcxGridDBColumn;
    tvAccessoriesPrecisionCost: TcxGridDBColumn;
    tvAccessoriesCostStart: TcxGridDBColumn;
    tvAccessoriesCostEnd: TcxGridDBColumn;
    tvAccessoriesFreight: TcxGridDBColumn;
    tvAccessoriesCompanyName: TcxGridDBColumn;
    grdModels: TcxGrid;
    tvModels: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    lvModels: TcxGridLevel;
    tvCostInstall: TcxGridDBColumn;
    tvCostDelivery: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCostNewRecord(DataSet: TDataSet);
    procedure datCatalogNewRecord(DataSet: TDataSet);
    procedure tvCostEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datCatalogAfterPost(DataSet: TDataSet);
    procedure tvAccessoriesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCostCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FApplianceID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ApplianceID: integer read FApplianceID write FApplianceID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmApplianceCatalogDEF: TfrmApplianceCatalogDEF;

implementation

uses udmApplianceCatalog;

{$R *.dfm}

procedure TfrmApplianceCatalogDEF.acCancelExecute(Sender: TObject);
begin
  datCatalog.Cancel;
  datCost.Cancel;
end;

procedure TfrmApplianceCatalogDEF.acNewExecute(Sender: TObject);
begin
  if datCatalog.State in [dsEdit, dsInsert] then datCatalog.Post;
end;

procedure TfrmApplianceCatalogDEF.acSaveExecute(Sender: TObject);
begin
  if datCatalog.State in [dsEdit, dsInsert] then datCatalog.Post;
  if datCost.State in [dsEdit, dsInsert] then datCost.Post;
end;

procedure TfrmApplianceCatalogDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCatalog.Active and (datCatalog.State in [dsEdit, dsInsert])) or
      (datCost.Active and (datCost.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmApplianceCatalogDEF.datCatalogAfterPost(DataSet: TDataSet);
begin
  FApplianceID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmApplianceCatalogDEF.datCatalogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmApplianceCatalogDEF.datCostNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ApplianceCatalogID').AsInteger := FApplianceID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmApplianceCatalogDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datCatalog.State in [dsEdit, dsinsert]) or (datCost.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datCatalog.State in [dsEdit, dsinsert] then datCatalog.Post;
      if datCost.State in [dsEdit, dsinsert] then datCost.Post;
    end
    else
    begin
      datCatalog.Cancel;
      datCost.Cancel;
    end;
  end;
end;

procedure TfrmApplianceCatalogDEF.FormShow(Sender: TObject);
begin
  qryVendor.Close;
  qryVendor.Open();

  qryBrand.Close;
  qryBrand.Open();

  qryType.Close;
  qryType.Open();

  datCatalog.Close;
  datCatalog.ParamByName('ApplianceID').Value := FApplianceID;
  datCatalog.Open;

  datCost.Close;
  datCost.ParamByName('ApplianceID').Value := FApplianceID;
  datCost.Open;

  if datCataLog.FieldByName('TypeID').AsInteger = 1 then
  begin
    pnlAccessories.Visible := False;
    pnlModels.Visible := True;
    pnlModels.Align := alClient;
    qryModels.Close;
    qryModels.Open();
  end
  else
  begin
    pnlAccessories.Visible := True;
    pnlModels.Visible := False;
    pnlAccessories.Align := alClient;
    qryAccessories.Close;
    qryAccessories.Open();
  end;
end;

procedure TfrmApplianceCatalogDEF.tvAccessoriesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmApplianceCatalogDEF.tvCostCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmApplianceCatalogDEF.tvCostEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if datCatalog.State in [dsEdit,dsInsert] then datCatalog.Post;
  AAllow := False;
  if (AItem = tvCostUMRP) or
      (AItem = tvCostDealerCost) or
       (AItem = tvCostFreight) or
        (AItem = tvCostCostStart) or
          (AItem = tvCostCostEnd) or
           (AItem = tvCostInstall) or
            (AItem = tvCostDelivery) then
    AAllow := True;
end;

end.

