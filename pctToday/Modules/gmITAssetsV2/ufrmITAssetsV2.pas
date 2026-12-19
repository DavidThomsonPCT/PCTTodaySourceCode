unit ufrmITAssetsV2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxDBLookupComboBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, PCTResetGrid,
  PCTRefreshButton, dxPSCore, dxPScxCommon, cxClasses, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  System.ImageList, Vcl.ImgList, cxTextEdit, Vcl.StdCtrls, cxCalendar,
  cxCurrencyEdit, cxMemo, cxImageComboBox, cxImageList, dxPScxDBEditorLnks,
  dxPSTextLnk, dxPSLbxLnk, dxPScxExtComCtrlsLnk, cxHyperLinkEdit, ShellAPI,
  JvCreateProcess, Vcl.AppEvnts, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxSpellCheckerCore, dxSpellChecker, cxGridExportLink, dxUIAClasses, cxButtons;

type
  TfrmITAssets = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Types: TMenuItem;
    qryHardware: TFDQuery;
    dsHardware: TDataSource;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnSetup: TPCTPageSetup;
    ToolButton5: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton2: TToolButton;
    grdAssetList: TcxGrid;
    tvHardware: TcxGridDBTableView;
    tvHardwareAssetType: TcxGridDBColumn;
    tvHardwareMake: TcxGridDBColumn;
    tvHardwareModel: TcxGridDBColumn;
    tvHardwareServiceTag: TcxGridDBColumn;
    tvHardwareStatusID: TcxGridDBColumn;
    tvHardwareAssetID: TcxGridDBColumn;
    tvHardwareFullName: TcxGridDBColumn;
    lvHardware: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxGridReportLink;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    imgList: TImageList;
    btnComputer: TButton;
    tvHardwareID: TcxGridDBColumn;
    tvHardwaregrdKey: TcxGridDBColumn;
    tvHardwareAssignedDate: TcxGridDBColumn;
    btnMonitor: TButton;
    btnPhoneTablet: TButton;
    btnPrinter: TButton;
    btnCamera: TButton;
    btnProjector: TButton;
    N1: TMenuItem;
    Audit1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvHardwareUserStatus: TcxGridDBColumn;
    tvHardwareSoftwareInstalled: TcxGridDBColumn;
    lvSoftware: TcxGridLevel;
    tvSoftware: TcxGridDBTableView;
    qrySoftware: TFDQuery;
    dsSoftware: TDataSource;
    tvSoftwareID: TcxGridDBColumn;
    tvSoftwareAssetID: TcxGridDBColumn;
    tvSoftwareDescription: TcxGridDBColumn;
    tvSoftwareVersionInfo: TcxGridDBColumn;
    tvSoftwarePublisher: TcxGridDBColumn;
    tvSoftwareInstallDate: TcxGridDBColumn;
    tvSoftwareNotes: TcxGridDBColumn;
    tvSoftwareCreatedBy: TcxGridDBColumn;
    tvSoftwareCreatedDate: TcxGridDBColumn;
    tvSoftwareServiceTag: TcxGridDBColumn;
    tvSoftwareFullname: TcxGridDBColumn;
    btnNetwork: TButton;
    tvHardwareLocation: TcxGridDBColumn;
    tvHardwareHasWarranty: TcxGridDBColumn;
    tvHardwareHasImage: TcxGridDBColumn;
    AssetImages: TcxImageList;
    btnConsumables: TButton;
    lvConsumables: TcxGridLevel;
    tvConsumables: TcxGridDBTableView;
    qryConsumables: TFDQuery;
    dsConsumables: TDataSource;
    tvConsumablesID: TcxGridDBColumn;
    tvConsumablesDescription: TcxGridDBColumn;
    tvConsumablesOnHandQty: TcxGridDBColumn;
    tvConsumablesReOrderQty: TcxGridDBColumn;
    tvConsumablesLocation: TcxGridDBColumn;
    tvHardwareNotes: TcxGridDBColumn;
    tvConsumablesNotes: TcxGridDBColumn;
    tvHardwareReceivedDate: TcxGridDBColumn;
    tvHardwareMonthsOld: TcxGridDBColumn;
    btnLicense: TButton;
    lvLicenses: TcxGridLevel;
    tvLicenses: TcxGridDBTableView;
    qryLicenses: TFDQuery;
    dsLicenses: TDataSource;
    tvLicensesID: TcxGridDBColumn;
    tvLicensesStatusID: TcxGridDBColumn;
    tvLicensesStatus: TcxGridDBColumn;
    tvLicensesAssetID: TcxGridDBColumn;
    tvLicensesCompany: TcxGridDBColumn;
    tvLicensesProduct: TcxGridDBColumn;
    tvLicensesProductKey: TcxGridDBColumn;
    tvLicensesPurchaseDate: TcxGridDBColumn;
    tvLicensesPurchasePrice: TcxGridDBColumn;
    tvLicensesPurchaseByName: TcxGridDBColumn;
    tvLicensesAssignedTo: TcxGridDBColumn;
    tvLicensesAssignedDate: TcxGridDBColumn;
    tvLicensesNotes: TcxGridDBColumn;
    tvLicensesCreatedByName: TcxGridDBColumn;
    tvLicensesCreatedDate: TcxGridDBColumn;
    tvLicensesWebSite: TcxGridDBColumn;
    tvLicensesPurchaseTerm: TcxGridDBColumn;
    tvLicensesMonthsUntilRenewal: TcxGridDBColumn;
    tvLicensesUserStatus: TcxGridDBColumn;
    tvHardwareMACAddress: TcxGridDBColumn;
    N2: TMenuItem;
    AssetsV11: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    dxSpellChecker1: TdxSpellChecker;
    N3: TMenuItem;
    btnIPList: TButton;
    tvHardwareTerminationDate: TcxGridDBColumn;
    tvHardwareAssetCount: TcxGridDBColumn;
    tvHardwarePossibleIssue: TcxGridDBColumn;
    Alerts1: TMenuItem;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    N4: TMenuItem;
    MultiReceiving1: TMenuItem;
    tvHardwareName: TcxGridDBColumn;
    tvHardwareOS: TcxGridDBColumn;
    Reports1: TMenuItem;
    ApplicationUsage1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TypesClick(Sender: TObject);
    procedure tvHardwareEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnComputerClick(Sender: TObject);
    procedure btnMonitorClick(Sender: TObject);
    procedure btnPhoneTabletClick(Sender: TObject);
    procedure btnPrinterClick(Sender: TObject);
    procedure btnCameraClick(Sender: TObject);
    procedure btnProjectorClick(Sender: TObject);
    procedure Audit1Click(Sender: TObject);
    procedure tvAssetListUserStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure grdAssetListActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvHardwareCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnNetworkClick(Sender: TObject);
    procedure btnConsumablesClick(Sender: TObject);
    procedure tvConsumablesDblClick(Sender: TObject);
    procedure tvSoftwareDblClick(Sender: TObject);
    procedure btnLicenseClick(Sender: TObject);
    procedure tvLicensesCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvLicensesMonthsUntilRenewalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure AssetsV11Click(Sender: TObject);
    procedure btnIPListClick(Sender: TObject);
    procedure Alerts1Click(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure MultiReceiving1Click(Sender: TObject);
    procedure ApplicationUsage1Click(Sender: TObject);
  private
    { Private declarations }
    procedure ExecuteApp(const sAppName: String);
    procedure OpenLookups;
    procedure GetComputer(const aID: integer);
    procedure GetMonitor(const aID: integer);
    procedure GetCamera(const aID: integer);
    procedure GetPhoneTablet(const aID: integer);
    procedure GetPrinter(const aID: integer);
    procedure GetProjector(const aID: integer);
    procedure GetNetwork(const aID: integer);
    procedure GetConsumable(const aID: integer);
    procedure GetSoftware(const aID : integer);
    procedure GetLicense(const aID : integer);
  public
    { Public declarations }
  end;

var
  frmITAssets: TfrmITAssets;

implementation

uses
  uGasBinder, udmAssets, ufrmStaticTables, ufrmComputer, ufrmCamera,
  ufrmMonitor, ufrmPrinter, ufrmProjector, ufrmPhoneTablet, uGridOperations,
  ufrmAudit, ufrmNetwork, ufrmConsumable, ufrmSoftwareList, ufrmLicense,
  ufrmIPAddressList, ufrmAlerts, ufrmMultiReceiving, ufrmApplicationUsage;

{$R *.dfm}

procedure TfrmITAssets.Alerts1Click(Sender: TObject);
var
  frmAlerts : TfrmAlerts;
begin
  inherited;
  frmAlerts := TfrmAlerts.Create(Self);
  try
    frmAlerts.UserID := gasBinder.UserID;
    frmAlerts.Showmodal;
  finally
    frmAlerts.Release;
  end;
end;

procedure TfrmITAssets.ApplicationUsage1Click(Sender: TObject);
var
  frmApplicationUsage: TfrmApplicationUsage;
begin
  inherited;
  frmApplicationUsage := TfrmApplicationUsage.Create(Self);
  try
    frmApplicationUsage.Showmodal;
  finally
    frmApplicationUsage.Release;
  end;
end;

procedure TfrmITAssets.AssetsV11Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;

  ExecuteApp('gmITAssets.exe Key=pctToday User=' + gasBinder.UserID);
  Screen.Cursor := crDefault;
end;

procedure TfrmITAssets.Audit1Click(Sender: TObject);
var
  frmAudit: TfrmAudit;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmAudit := TfrmAudit.Create(Self);
  try
    frmAudit.ShowModal;
  finally
    frmAudit.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.btnCameraClick(Sender: TObject);
begin
  inherited;
  GetCamera(0);
end;

procedure TfrmITAssets.btnComputerClick(Sender: TObject);
begin
  inherited;
  GetComputer(0);
end;

procedure TfrmITAssets.btnLicenseClick(Sender: TObject);
begin
  inherited;
  GetLicense(0);
end;

procedure TfrmITAssets.btnMonitorClick(Sender: TObject);
begin
  inherited;
  GetMonitor(0);
end;

procedure TfrmITAssets.btnNetworkClick(Sender: TObject);
begin
  inherited;
  GetNetwork(0);
end;

procedure TfrmITAssets.btnPhoneTabletClick(Sender: TObject);
begin
  inherited;
  GetPhoneTablet(0);
end;

procedure TfrmITAssets.btnPrinterClick(Sender: TObject);
begin
  inherited;
  GetPrinter(0);
end;

procedure TfrmITAssets.btnProjectorClick(Sender: TObject);
begin
  inherited;
  GetProjector(0);
end;

procedure TfrmITAssets.ExecuteApp(const sAppName: String);
begin
  with JvCreateProcess do
  begin
    Commandline  := sAppName;
    WaitForTerminate := False;
    Run;
  end;
end;

procedure TfrmITAssets.btnConsumablesClick(Sender: TObject);
begin
  inherited;
  GetConsumable(0);
  qryConsumables.Close;
  qryConsumables.Open;
end;

procedure TfrmITAssets.btnExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdAssetList, False, True, True, 'xls');
  end;
end;

procedure TfrmITAssets.btnIPListClick(Sender: TObject);
var
  frmIPAddressList: TfrmIPAddressList;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmIPAddressList := TfrmIPAddressList.Create(Self);
  try
    frmIPAddressList.ShowModal;
  finally
    frmIPAddressList.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmITAssets.FormCreate(Sender: TObject);
begin
  FormRev := '2.0x';
  inherited;
end;

procedure TfrmITAssets.FormShow(Sender: TObject);
begin
  inherited;
  OpenLookups;
  qryHardware.Close;
  qryHardware.Open();

  tvHardware.DataController.Filter.BeginUpdate;
  try
    tvHardware.DataController.Filter.Root.Clear;
    tvHardware.DataController.Filter.Root.AddItem(tvHardwareStatusID, foNotEqual, 2,'eWaste');
  finally
    tvHardware.DataController.Filter.Active := True;
    tvHardware.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvHardware);
  SaveGridToRegistry(tvSoftware);
  SaveGridToRegistry(tvConsumables);
  SaveGridToRegistry(tvLicenses);
end;

procedure TfrmITAssets.GetCamera(const aID: integer);
var
  frmCamera: TfrmCamera;
begin
  Screen.Cursor := crSQLWait;
  frmCamera := TfrmCamera.Create(Self);
  try
    frmCamera.ID := aID;
    frmCamera.ShowModal;
  finally
    frmCamera.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetComputer(const aID: integer);
var
  frmComputer: TfrmComputer;
begin
  Screen.Cursor := crSQLWait;
  frmComputer := TfrmComputer.Create(Self);
  try
    frmComputer.ID := aID;
    frmComputer.UserID := gasBinder.UserID;
    frmComputer.ShowModal;
  finally
    frmComputer.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetConsumable(const aID: integer);
var
  frmConsumable: TfrmConsumable;
begin
  Screen.Cursor := crSQLWait;
  frmConsumable := TfrmConsumable.Create(Self);
  try
    frmConsumable.ID := aID;
    frmConsumable.ShowModal;
  finally
    frmConsumable.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetLicense(const aID: integer);
var
  frmLicense: TfrmLicense;
begin
  Screen.Cursor := crSQLWait;
  frmLicense := TfrmLicense.Create(Self);
  try
    frmLicense.ID := aID;
    frmLicense.ShowModal;
  finally
    frmLicense.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetMonitor(const aID: integer);
var
  frmMonitor: TfrmMonitor;
begin
  Screen.Cursor := crSQLWait;
  frmMonitor := TfrmMonitor.Create(Self);
  try
    frmMonitor.ID := aID;
    frmMonitor.ShowModal;
  finally
    frmMonitor.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetNetwork(const aID: integer);
var
  frmNetwork: TfrmNetwork;
begin
  Screen.Cursor := crSQLWait;
  frmNetwork := TfrmNetwork.Create(Self);
  try
    frmNetwork.ID := aID;
    frmNetwork.ShowModal;
  finally
    frmNetwork.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetPhoneTablet(const aID: integer);
var
  frmPhoneTablet: TfrmPhoneTablet;
begin
  Screen.Cursor := crSQLWait;
  frmPhoneTablet := TfrmPhoneTablet.Create(Self);
  try
    frmPhoneTablet.ID := aID;
    frmPhoneTablet.UserID := gasBinder.UserID;
    frmPhoneTablet.ShowModal;
  finally
    frmPhoneTablet.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetPrinter(const aID: integer);
var
  frmPrinter: TfrmPrinter;
begin
  Screen.Cursor := crSQLWait;
  frmPrinter := TfrmPrinter.Create(Self);
  try
    frmPrinter.ID := aID;
    frmPrinter.ShowModal;
  finally
    frmPrinter.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetProjector(const aID: integer);
var
  frmProjector: TfrmProjector;
begin
  Screen.Cursor := crSQLWait;
  frmProjector := TfrmProjector.Create(Self);
  try
    frmProjector.ID := aID;
    frmProjector.ShowModal;
  finally
    frmProjector.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.GetSoftware(const aID: integer);
var
  frmSoftwareList: TfrmSoftwareList;
begin
  Screen.Cursor := crSQLWait;
  frmSoftwareList := TfrmSoftwareList.Create(Self);
  try
    frmSoftwareList.AssetID := aID;
    frmSoftwareList.ShowModal;
  finally
    frmSoftwareList.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.grdAssetListActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  if ALevel = lvHardware then
  begin
    if not(qryHardware.Active) then qryHardware.Open();
  end
  else
  if ALevel = lvSoftware then
  begin
    if not(qrySoftware.Active) then qrySoftware.Open();
  end
  else
  if ALevel = lvConsumables then
  begin
    if not(qryConsumables.Active) then qryConsumables.Open();
  end
  else
  if ALevel = lvLicenses then
  begin
    if not(qryLicenses.Active) then qryLicenses.Open();
  end;
end;

procedure TfrmITAssets.MultiReceiving1Click(Sender: TObject);
var
  frmMultiReceiving: TfrmMultiReceiving;
begin
  inherited;
  frmMultiReceiving := TfrmMultiReceiving.Create(Self);
  try
    frmMultiReceiving.ShowModal;
  finally
    frmMultiReceiving.Release;
  end;
end;

procedure TfrmITAssets.OpenLookups;
begin
  dmAssets.qryStatus.Close;
  dmAssets.qryStatus.Open();

  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();
end;

procedure TfrmITAssets.tvHardwareCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sAssetType, sID, sAssetID: String;
begin
  inherited;
  if tvHardware.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  try

    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    iRecordID := tvHardware.Controller.SelectedRecords[0].RecordIndex;

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if not(VarIsNull(tvHardware.DataController.GetValue(iRecordID, tvHardwareID.Index))) then
      begin
        if AColumn.DataBinding.FieldName = 'InstalledSoftware' then
        begin
          sAssetID := tvHardware.DataController.GetValue(iRecordID, tvHardwareAssetID.Index);
          tvSoftware.DataController.Filter.BeginUpdate;
          try
            tvSoftware.DataController.Filter.Root.Clear;
            tvSoftware.DataController.Filter.Root.AddItem(tvSoftwareAssetID, foEqual, sAssetID, sAssetID);
          finally
            tvSoftware.DataController.Filter.Active := True;
            tvSoftware.DataController.Filter.EndUpdate;
          end;
          tvSoftwareAssetID.GroupIndex := 0;
          tvSoftwareServiceTag.GroupIndex := 1;
          grdAssetList.ActiveLevel :=  lvSoftware;
          btnExpand.Click;
        end
        else
        begin
          sAssetType := VarToStr(tvHardware.DataController.GetValue(iRecordID, tvHardwareAssetType.Index));
          sID := tvHardware.DataController.GetValue(iRecordID, tvHardwareID.Index);
          if (ContainsText(sAssetType,'Desktop')) or
              (ContainsText(sAssetType,'Laptop')) or
                (ContainsText(sAssetType,'Server')) then
            sAssetType := 'Computer';

          if (ContainsText(sAssetType,'Switch')) or
              (ContainsText(sAssetType,'Firewall')) or
               (ContainsText(sAssetType,'KVM') ) then
            sAssetType := 'Network';

          if sAssetType = 'Computer' then GetComputer(StrToIntDef(sID,0))
          else
          if sAssetType = 'Monitor' then GetMonitor(StrToIntDef(sID,0))
          else
          if sAssetType = 'Camera' then GetCamera(StrToIntDef(sID,0))
          else
          if sAssetType = 'Phone' then GetPhoneTablet(StrToIntDef(sID,0))
          else
          if sAssetType = 'Tablet' then GetPhoneTablet(StrToIntDef(sID,0))
          else
          if sAssetType = 'Mobile Hot Spot' then GetPhoneTablet(StrToIntDef(sID,0))
          else
          if sAssetType = 'Printer' then GetPrinter(StrToIntDef(sID,0))
          else
          if sAssetType = 'Projector' then GetProjector(StrToIntDef(sID,0))
          else
          if sAssetType = 'Network' then GetNetwork(StrToIntDef(sID,0));
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.tvHardwareEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ContainsText(AItem.Name,'WebSite') then  AAllow := True;
end;

procedure TfrmITAssets.tvLicensesCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : integer;
  sID: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    iRecordID := tvLicenses.Controller.SelectedRecords[0].RecordIndex;
    sID := VarToStr(tvLicenses.DataController.GetValue(iRecordID, tvLicensesID.Index));
    GetLicense(StrTointDef(sID,0));
  finally
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmITAssets.tvLicensesMonthsUntilRenewalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  iMonths: integer;
begin
  inherited;
  iMonths := StrToIntDef((VarToStr(ARecord.Values[Aitem.Index])),99);
  if iMonths < 2 then
    AStyle := dmAssets.styRed
  else
  if iMonths <= 4 then
    AStyle := dmAssets.styOrange;
end;

procedure TfrmITAssets.tvSoftwareDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    iRecordID := tvSoftware.Controller.SelectedRecords[0].RecordIndex;
    sID := VarToStr(tvSoftware.DataController.GetValue(iRecordID, tvSoftwareAssetID.Index));
    GetSoftware(StrTointDef(sID,0));
  finally
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.tvAssetListUserStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue,'Active') then aStyle := dmAssets.styLime
  else
  if Length(cellValue) > 0 then
   aStyle := dmAssets.styRed;
end;

procedure TfrmITAssets.tvConsumablesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    iRecordID := tvConsumables.Controller.SelectedRecords[0].RecordIndex;
    sID := VarToStr(tvConsumables.DataController.GetValue(iRecordID, tvConsumablesID.Index));
    GetConsumable(StrTointDef(sID,0));
  finally
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmITAssets.TypesClick(Sender: TObject);
var
  frmStaticTables : TfrmStaticTables;
begin
  inherited;
  frmStaticTables := TfrmStaticTables.Create(Self);
  try
    frmStaticTables.ShowModal;
  finally
    frmStaticTables.Release;
  end;
end;

end.

