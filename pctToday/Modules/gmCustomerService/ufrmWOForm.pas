unit ufrmWOForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxStyles,
  dxSkinscxPCPainter, cxCustomData, ShelLAPI, System.UITypes,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPSContainerLnk,
  PCTPrintPreview, PCTPrint, ComCtrls, ToolWin, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxContainer, cxLabel, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExControls, JvGradient, StdCtrls, Mask, DBCtrls,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, frxClass, frxDBSet,
  dxPSLbxLnk, Vcl.Grids, Vcl.DBGrids, dxPSImgLnk, System.IOUtils, System.Types,
  Datasnap.DBClient, Datasnap.Provider, Data.Win.ADODB, IniFiles, dxmdaset,
  dxPScxCommon, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  frCoreClasses, dxUIAClasses;

type
  TfrmWOForm = class(TForm)
    PrinterLink: TdxComponentPrinter;
    PrinterLinkLink1: TdxCustomContainerReportLink;
    frxWOLabels: TfrxReport;
    frxDBWOBarCode: TfrxDBDataset;
    qryCompleted: TADODataSet;
    dspCompleted: TDataSetProvider;
    cdsCompleted: TClientDataSet;
    dsCompleted: TDataSource;
    SaveDialog1: TSaveDialog;
    mmWO: TMainMenu;
    File1: TMenuItem;
    IniFile1: TMenuItem;
    pnlToolBar: TPanel;
    pnlHeader: TPanel;
    pnlDetail: TPanel;
    pnlTrailer: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton2: TToolButton;
    btnBarCodes: TToolButton;
    ToolButton3: TToolButton;
    btnScanningFiles: TToolButton;
    Label8: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    cxLabel10: TcxLabel;
    cxGrid7: TcxGrid;
    gvCustomerService: TcxGridDBTableView;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    gvCustomerServiceHomePhone: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    edPartsNeededHeader: TcxDBTextEdit;
    cxGrid2: TcxGrid;
    gvPartsNeeded: TcxGridDBTableView;
    gvPartsNeededCheckbox: TcxGridDBColumn;
    gvPartsNeededQuantity: TcxGridDBColumn;
    gvPartsNeededwoPartsNeeded: TcxGridDBColumn;
    gvPartsNeededWood_Type: TcxGridDBColumn;
    gvPartsNeededFinish_Color: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvRepairInstructions: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    prtPage: TdxComponentPrinter;
    prtPageLink1: TdxCompositionReportLink;
    prtHeaderLink: TdxCustomContainerReportLink;
    prtDetailLink: TdxGridReportLink;
    prtTrailer: TdxGridReportLink;
    gvRepairInstructionsInstructions: TcxGridDBColumn;
    pnlWritten: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    prtWrittenBy: TdxCustomContainerReportLink;
    gvRepairInstructionsCheckbox: TcxGridDBColumn;
    gvPartsNeededCategory: TcxGridDBColumn;
    edWoNum: TcxDBTextEdit;
    edJobNum: TcxDBTextEdit;
    edStreetNum: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edStreetName: TcxDBTextEdit;
    edJobName: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    qryCS: TADODataSet;
    dsCS: TDataSource;
    edWrittenBy2: TcxDBTextEdit;
    edManagerAuth: TcxDBTextEdit;
    gvPartsNeededLocationCode: TcxGridDBColumn;
    edtwoclass: TcxDBTextEdit;
    Label11: TLabel;
    procedure FormShow(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure btnBarCodesClick(Sender: TObject);
    procedure IniFile1Click(Sender: TObject);
    procedure btnScanningFilesClick(Sender: TObject);
  private
    FBarCodePrinter: String;
    FWorkOrderPrinter: String;
    sOpenWOFile: String;
    sBaseFolder, sCompleteWOFolder, sOSWOFolder, sShipWOFolder: String;
    FWONum: integer;
    function CreateOpenWOFile(): boolean;
    procedure GetOpenWOCompleted();
    function GetOpenWOFilename(): String;
    function GetBaseWOFolder(): String;
    function GetCompleteWOFolder(): String;
    function GetOSWOFolder(): String;
    function GetShipWOFolder(): String;
    procedure SetBarCodePrinter(const Value: String);
    procedure SetWorkOrderPrinter(const Value: String);
    procedure SetUpFolderandFileName();
    procedure SetWONum(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    sJobNumFull, sPart : String;
    bPrint : Boolean;
    property WONum: integer read FWONum write SetWONum;
    property WorkOrderPrinter: String read FWorkOrderPrinter write SetWorkOrderPrinter;
    property BarCodePrinter: String read FBarCodePrinter write SetBarCodePrinter;
  end;

var
  frmWOForm: TfrmWOForm;

implementation

{$R *.dfm}

uses
  udmWorkorder, StrUtils, udmGasBinder, udmContacts;

const
  DefBaseFolder = 'C:\ScannedWO\';
  DefCompletedFile  = 'OpenWOCompleted.xml';

procedure TfrmWOForm.btnBarCodesClick(Sender: TObject);
begin
  frxWOLabels.PrintOptions.Printer := FBarCodePrinter;

  if not(dmWorkOrder.qryWOBarCode.Active) then dmWorkOrder.qryWOBarCode.Open;

  if frxWOLabels.PrepareReport then frxWOLabels.ShowPreparedReport;
end;

function TfrmWOForm.CreateOpenWOFile(): boolean;
begin
  Result := False;
  Screen.Cursor := crHourGlass;
  GetOpenWOCompleted;

  if TDirectory.Exists(sBaseFolder) then
  begin
    cdsCompleted.SaveToFile(sBaseFolder+sOpenWOFile);
    Result := True;
  end
  else
    MessageDlg('Open WO File could not be created.'+#13+#10+'Folder '+sBaseFolder+sCompleteWOFolder+' cannot be found.', mtError, [mbOK], 0);

  Screen.Cursor := crDefault;
end;

procedure TfrmWOForm.FormShow(Sender: TObject);
var
  I: Integer;
begin
  SetUpFolderandFileName;
  Toolbar1.SetFocus;

  with dmWorkOrder.qryWorkOrder do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT * '+
      'FROM workorder_view '+
      'WHERE wonum = ' + IntToStr(FWoNum) + '');
    Open;
    sPart := VarNullToString(FieldValues['Part']);
  end;

  with dmWorkOrder.qryworkorderparts do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT * '+
      'FROM workorder_parts '+
      'WHERE wonum = ' + IntToStr(FWoNum) + '');
    Open;
  end;

  with dmWorkOrder.qryPartsNeeded do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT WI.*, WC.LocationCode '+
      'FROM workorder_instructions WI '+
      '  LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID = WI.ID '+
      '  LEFT OUTER JOIN Workorder_Ship WS ON WS.WOID = WI.ID '+
      '  LEFT OUTER JOIN Workorder_Scanned_Comment SC ON SC.WOID = WI.ID '+
      'WHERE wonum = ' + IntToStr(FWoNum) + ' ');
    Open;
  end;

  with dmWorkOrder.qryInstructions do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT * '+
      'FROM workorder_instructions '+
      'WHERE wonum = ' + IntToStr(FWoNum) + ' AND LEN(Instructions) > 0 ');
    Open;
  end;

  dmWorkOrder.qryWOBarCode.Close;
  dmWorkOrder.qryWOBarCode.Parameters.ParamByName('wonum').Value := FWoNum;
  dmWorkOrder.qryWOBarCode.Open;

  // Make Job # and Part one field... i.e. 12345-A
  if sPart <> '' then
    sJobNumFull := edJobNum.Text + '-' + sPart
  else
    sJobNumFull := edJobNum.Text;

  edJobNum.Text := sJobNumFull;

  if bPrint = True then
  begin
    PCTPrint1.Click;
    bPrint := False;
  end;

  qryCS.Close;
  qryCS.Parameters.ParamByName('JobID').Value :=
    dmWorkOrder.qryWorkOrder.FieldByName('woJobID').AsInteger;
  qryCS.Open;

  for I := 0 to dxPrintDevice.Printers.Count - 1 do
  begin
    if Pos(FWorkOrderPrinter,dxPrintDevice.Printers[I]) > 0 then
    begin
      dxPrintDevice.PrinterIndex := I;
      Break;
    end;
  end;
end;

function TfrmWOForm.GetBaseWOFolder: String;
var
  iniFile : TiniFile;
  IniName: String;
begin
  Result := DefBaseFolder;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    try
      IniFile := TIniFile.Create(IniName);
      Result := IniFile.ReadString('BaseFolder','Path',DefBaseFolder);
    finally
      IniFile.Free;
    end;
  end;
end;

function TfrmWOForm.GetCompleteWOFolder: String;
var
  iniFile : TiniFile;
  IniName: String;
begin
  Result := DefBaseFolder;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    try
      IniFile := TIniFile.Create(IniName);
      Result := IniFile.ReadString('CompleteFolder','Path',DefBaseFolder);
    finally
      IniFile.Free;
    end;
  end;
end;

procedure TfrmWOForm.GetOpenWOCompleted;
begin
  Screen.Cursor := crSQLWait;
  try
    cdsCompleted.Close;
    cdsCompleted.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmWOForm.GetOpenWOFilename: String;
var
  iniFile : TiniFile;
  IniName: String;
begin
  Result := DefCompletedFile;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    IniFile := TIniFile.Create(IniName);
    Result := IniFile.ReadString('OpenWOCompletedFile','FileName',DefCompletedFile);
  end;
end;

function TfrmWOForm.GetOSWOFolder: String;
var
  iniFile : TiniFile;
  IniName: String;
begin
  Result := DefCompletedFile;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    IniFile := TIniFile.Create(IniName);
    Result := IniFile.ReadString('OSFolder','Path',DefBaseFolder);
  end;
end;

function TfrmWOForm.GetShipWOFolder: String;
var
  iniFile : TiniFile;
  IniName: String;
begin
  Result := DefCompletedFile;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    IniFile := TIniFile.Create(IniName);
    Result := IniFile.ReadString('ShipFolder','Path',DefBaseFolder);
  end;
end;

procedure TfrmWOForm.IniFile1Click(Sender: TObject);
var
  iniFile: String;
begin
  iniFile := ChangeFileExt(Application.ExeName, '.INI');
  if FileExists(iniFile) then
    ShellExecute(Handle, 'open', PCHar(iniFile),nil,nil,SW_SHOWNORMAL) ;
end;

procedure TfrmWOForm.SetBarCodePrinter(const Value: String);
begin
  FBarCodePrinter := Value;
end;


procedure TfrmWOForm.SetUpFolderandFileName;
begin
  sBaseFolder := GetBaseWOFolder();
  sOpenWOFile := GetOpenWOFilename();
  sCompleteWOFolder := GetCompleteWOFolder();
  sOSWOFolder := GetOSWOFolder();
  sShipWOFolder := GetShipWOFolder();
end;

procedure TfrmWOForm.SetWONum(const Value: integer);
begin
  FWONum := Value;
end;

procedure TfrmWOForm.SetWorkOrderPrinter(const Value: String);
begin
  FWorkOrderPrinter := Value;
end;

procedure TfrmWOForm.btnScanningFilesClick(Sender: TObject);
begin
  if CreateOpenWOFile then MessageDlg('Scanning Files Created.', mtInformation, [mbOK], 0);
end;

function TfrmWOForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
