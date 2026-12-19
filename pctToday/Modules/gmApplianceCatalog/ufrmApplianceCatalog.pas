unit ufrmApplianceCatalog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxHyperLinkEdit, JvCreateProcess,
  dxUIAClasses;

type
  TfrmApplianceCatalog = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvApplianceCatalog: TcxGridDBTableView;
    lvApplianceCatalog: TcxGridLevel;
    grdApplianceCatalog: TcxGrid;
    dsCatalog: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    qryCatalog: TFDQuery;
    tvApplianceCatalogID: TcxGridDBColumn;
    tvApplianceCatalogModel: TcxGridDBColumn;
    tvApplianceCatalogVendorID: TcxGridDBColumn;
    tvApplianceCatalogBrandID: TcxGridDBColumn;
    tvApplianceCatalogTypeID: TcxGridDBColumn;
    tvApplianceCatalogSize: TcxGridDBColumn;
    tvApplianceCatalogDescription: TcxGridDBColumn;
    tvApplianceCatalogFreight: TcxGridDBColumn;
    tvApplianceCatalogWebSite: TcxGridDBColumn;
    tvApplianceCatalogBrand: TcxGridDBColumn;
    tvApplianceCatalogApplianceType: TcxGridDBColumn;
    tvApplianceCatalogUMRP: TcxGridDBColumn;
    tvApplianceCatalogPrecisionCost: TcxGridDBColumn;
    tvApplianceCatalogCostStart: TcxGridDBColumn;
    tvApplianceCatalogCostEnd: TcxGridDBColumn;
    tvApplianceCatalogLoggedBy: TcxGridDBColumn;
    tvApplianceCatalogLoggedDate: TcxGridDBColumn;
    tvApplianceCatalogCompanyName: TcxGridDBColumn;
    btnImportModels: TButton;
    btnCollapse: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    tvApplianceCatalogCostID: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    ApplianceBrand1: TMenuItem;
    ApplianceBrand2: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    btnImportAccessories: TButton;
    tvApplianceCatalogAccessoryCount: TcxGridDBColumn;
    VendorInstallCost1: TMenuItem;
    tvApplianceCatalogModelCount: TcxGridDBColumn;
    ApplianceType1: TMenuItem;
    tvApplianceCatalogDelivery: TcxGridDBColumn;
    tvApplianceCatalogInstall: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvApplianceCatalogDblClick(Sender: TObject);
    procedure tvApplianceCatalogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvApplianceCatalogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnImportModelsClick(Sender: TObject);
    procedure ApplianceBrand1Click(Sender: TObject);
    procedure ApplianceBrand2Click(Sender: TObject);
    procedure btnImportAccessoriesClick(Sender: TObject);
    procedure VendorInstallCost1Click(Sender: TObject);
    procedure ApplianceType1Click(Sender: TObject);
  private
    { Private declarations }
    procedure GetCatalogData;
    procedure ExecuteApp(sAppName, sPath: String);
  public
    { Public declarations }
  end;

var
  frmApplianceCatalog: TfrmApplianceCatalog;

implementation

uses uGasBinder, udmApplianceCatalog, ufrmApplianceCatalogDEF, uGridOperations,
  ufrmImportModels, ufrmProgress, ufrmImportModelAccessories, ufrmVendorInstallCost;

{$R *.dfm}

procedure TfrmApplianceCatalog.ApplianceBrand1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;

  ExecuteApp('gmApplianceCatalogBrand.exe' + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceCatalog.ApplianceBrand2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;

  ExecuteApp('gmVendor.exe' + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceCatalog.ApplianceType1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;

  ExecuteApp('gmApplianceCatalogType.exe' + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceCatalog.btnImportAccessoriesClick(Sender: TObject);
var
  frmImportModelAccessories: TfrmImportModelAccessories;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmImportModelAccessories := TfrmImportModelAccessories.Create(Self);
  try
    frmImportModelAccessories.ShowModal;
  finally
    frmImportModelAccessories.Release;
    GetCatalogData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceCatalog.btnImportModelsClick(Sender: TObject);
var
  frmImportModels: TfrmImportModels;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmImportModels := TfrmImportModels.Create(self);
  try
    frmImportModels.UserID := gasBinder.UserID;
    frmImportModels.ShowModal;
  finally
    frmImportModels.Release;
    GetCatalogData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceCatalog.btnNewClick(Sender: TObject);
var
  frmApplianceCatalogDEF : TfrmApplianceCatalogDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmApplianceCatalogDEF := TfrmApplianceCatalogDEF.Create(self);
  try
    frmApplianceCatalogDEF.ApplianceID := 0;
    frmApplianceCatalogDEF.UserID := gasBinder.UserID;
    frmApplianceCatalogDEF.ShowModal;
  finally
    frmApplianceCatalogDEF.Release;
    GetCatalogData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceCatalog.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
      Commandline  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end;

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    AppLog.Msg := '  EXIT ExecuteApp';
  end;
end;

procedure TfrmApplianceCatalog.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmApplianceCatalog.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvApplianceCatalog);
  GetCatalogData;
end;

procedure TfrmApplianceCatalog.GetCatalogData;
begin
  qryCatalog.Close;
  qryCatalog.Open;
end;

procedure TfrmApplianceCatalog.tvApplianceCatalogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceCatalog.tvApplianceCatalogDblClick(Sender: TObject);
var
  iRecordID : integer;
  sApplianceID: String;
  frmApplianceCatalogDEF : TfrmApplianceCatalogDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvApplianceCatalog.Controller.SelectedRecords[0].RecordIndex;
  sApplianceID := VarToStr(tvApplianceCatalog.DataController.GetValue(iRecordID, tvApplianceCatalogID.Index));

  frmApplianceCatalogDEF := TfrmApplianceCatalogDEF.Create(self);
  try
    frmApplianceCatalogDEF.ApplianceID := StrToIntDef(sApplianceID,0);
    frmApplianceCatalogDEF.UserID := gasBinder.UserID;
    frmApplianceCatalogDEF.ShowModal;
  finally
    frmApplianceCatalogDEF.Release;
    GetCatalogData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceCatalog.tvApplianceCatalogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmApplianceCatalog.VendorInstallCost1Click(Sender: TObject);
var
  frmVendorInstallCost : TfrmVendorInstallCost;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmVendorInstallCost := TfrmVendorInstallCost.Create(Self);
  try
    frmVendorInstallCost.ShowModal;
  finally
    frmVendorInstallCost.Release;
    Screen.Cursor := crDefault;
  end;
end;

end.




