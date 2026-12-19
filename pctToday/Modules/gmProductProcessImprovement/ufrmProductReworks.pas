unit ufrmProductReworks;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxMemo, cxGridExportLink,
  dxPScxDBEditorLnks, dxPSTextLnk, cxBlobEdit, JvCreateProcess, dxUIAClasses;

type
  TfrmProductReworks = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvReworks: TcxGridDBTableView;
    lvReworks: TcxGridLevel;
    grdReworks: TcxGrid;
    tvReworksID: TcxGridDBColumn;
    tvReworksJobID: TcxGridDBColumn;
    tvReworksProductID: TcxGridDBColumn;
    tvReworksProductLineID: TcxGridDBColumn;
    tvReworksLoginBy: TcxGridDBColumn;
    tvReworksLoginDate: TcxGridDBColumn;
    tvReworksAssignedToID: TcxGridDBColumn;
    tvReworksTypeID: TcxGridDBColumn;
    tvReworksComments: TcxGridDBColumn;
    tvReworksCancelledBy: TcxGridDBColumn;
    tvReworksCancelledDate: TcxGridDBColumn;
    tvReworksJobNum: TcxGridDBColumn;
    tvReworksPart: TcxGridDBColumn;
    tvReworksJobName: TcxGridDBColumn;
    tvReworksProductDescription: TcxGridDBColumn;
    tvReworksWOStage: TcxGridDBColumn;
    tvReworksWOStageDate: TcxGridDBColumn;
    tvReworksProductLine: TcxGridDBColumn;
    tvReworksAssignedTo: TcxGridDBColumn;
    tvReworksWOType: TcxGridDBColumn;
    tvReworksContractor: TcxGridDBColumn;
    tvReworksDescription: TcxGridDBColumn;
    tvReworksBillable: TcxGridDBColumn;
    tvReworksAmount: TcxGridDBColumn;
    tvReworksProcessedDate: TcxGridDBColumn;
    tvReworksProcessedBy: TcxGridDBColumn;
    tvReworksReadyToScheduleDate: TcxGridDBColumn;
    tvReworksReadyToScheduleBy: TcxGridDBColumn;
    tvReworksStartDate: TcxGridDBColumn;
    tvReworksCompleteDate: TcxGridDBColumn;
    tvReworksCompleteBy: TcxGridDBColumn;
    tvReworksStartBy: TcxGridDBColumn;
    tvReworksWOPOCount: TcxGridDBColumn;
    tvReworksWODaysInStage: TcxGridDBColumn;
    tvReworksNextFollowUpDate: TcxGridDBColumn;
    tvReworksFollowUpNotes: TcxGridDBColumn;    dsReworks: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    ToolButton3: TToolButton;
    qryReworks: TFDQuery;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvReworksReworkID: TcxGridDBColumn;
    tvReworksReworkDescription: TcxGridDBColumn;
    tvReworksReworkLoginBy: TcxGridDBColumn;
    tvReworksReworkLoginDate: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    SaveDialog1: TSaveDialog;
    gbJobSearch: TGroupBox;
    edtJobSearch: TEdit;
    tvReworksMainDepartment: TcxGridDBColumn;
    tvReworksSubDepartment: TcxGridDBColumn;
    tvReworksFailureIdentifiedBy: TcxGridDBColumn;
    tvReworksFailureIdentifiedDate: TcxGridDBColumn;
    tvReworksFailureIdentified: TcxGridDBColumn;
    tvReworksFailureAddressedBy: TcxGridDBColumn;
    tvReworksFailureAddressedDate: TcxGridDBColumn;
    tvReworksFailureAddressed: TcxGridDBColumn;
    tvReworksDaysInStage: TcxGridDBColumn;
    tvReworksStage: TcxGridDBColumn;
    tvReworksTotalError: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    ProductProcessImprovementReport1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    tvReworksReworkCancelledBy: TcxGridDBColumn;
    tvReworksReworkCancelledDate: TcxGridDBColumn;
    Modules1: TMenuItem;
    PDSMainErrors1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReworksDblClick(Sender: TObject);
    procedure tvReworksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReworksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvReworksProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ToolButton5Click(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ProductProcessImprovementReport1Click(Sender: TObject);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure LaunchReports(const sFile: string);
    procedure PDSMainErrors1Click(Sender: TObject);
  private
    { Private declarations }
    procedure GetReworkData;
    procedure JobSearch(const aSearch: String);
  public
    { Public declarations }
  end;

var
  frmProductReworks: TfrmProductReworks;

implementation

uses uGasBinder, udmProductReworks, ufrmProductReworkDEF, uGridOperations,
  ufrmProductReworksSummary, ufrmFindReWorks, ufrmProgress, ufrmMainErrorsDEF;

{$R *.dfm}

procedure TfrmProductReworks.edtJobSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmProductReworks.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmProductReworks.FormCreate(Sender: TObject);
begin
  FormRev := '1.0j';
  inherited;
end;

procedure TfrmProductReworks.FormShow(Sender: TObject);
begin
  inherited;

  tvReworks.DataController.Filter.BeginUpdate;
  try
    tvReworks.DataController.Filter.Root.Clear;
    tvReworks.DataController.Filter.Root.AddItem
          (tvReworksStage, foNotEqual, '5 - Process Failure Addressed' ,'Failure Addressed');
    tvReworks.DataController.Filter.Root.AddItem
          (tvReworksReworkCancelledDate, foEqual, NULL, 'Not Cancelled');
  finally
    tvReworks.DataController.Filter.Active := True;
    tvReworks.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvReworks);
  GetReworkData;
  btnExpandAll.Click;
end;

procedure TfrmProductReworks.GetReworkData;
begin
  qryReworks.Close;
  qryReworks.Open;
end;

procedure TfrmProductReworks.JobSearch(const aSearch: String);
var
  FJobID, FSearchProductLineID: Integer;
  frmProductReWorksSummary: TfrmProductReworksSummary;
  FHasPI: boolean;
begin
  Screen.Cursor := crSQLWait;
  if FindReworks(edtJobSearch.Text, FJobID, FSearchProductLineID, FHasPI) then
  begin
    if FHasPI then
    begin
      frmProductReWorksSummary := TfrmProductReworksSummary.Create(self);
      try
        frmProductReWorksSummary.JobID := FJobID;
        frmProductReWorksSummary.ProductLineID := FSearchProductLineID;
        frmProductReWorksSummary.UserID := gasBinder.UserID;
        frmProductReWorksSummary.ShowModal;
      finally
        frmProductReWorksSummary.Release;
        Screen.Cursor := crDefault;
      end;
    end
    else
    begin
      frmProductReWorkDEF := TfrmProductReWorkDEF.Create(Self);
      try
        frmProductReWorkDEF.ID := 0;
        frmProductReWorkDEF.WOID := 0;
        frmProductReWorkDEF.ProductLineID := FSearchProductLineID;
        frmProductReWorkDEF.JobID := FJobID;
        frmProductReWorkDEF.UserID := gasBinder.UserID;
        frmProductReWorkDEF.ShowModal;
      finally
        frmProductReWorkDEF.Release;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmProductReworks.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmProductReworks.PDSMainErrors1Click(Sender: TObject);
var
  frmMainErrorsDEF : TfrmMainErrorsDEF;
begin
  inherited;
  frmMainErrorsDEF := TfrmMainErrorsDEF.Create(Self);
  try
    frmMainErrorsDEF.ShowModal;
  finally
    frmMainErrorsDEF.Release;
  end;
end;

procedure TfrmProductReworks.ProductProcessImprovementReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductProcessImprovementReport.exe');
end;

procedure TfrmProductReworks.ToolButton5Click(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdReworks, False, True, True, 'xls');
  end;
end;

procedure TfrmProductReworks.tvReworksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductReworks.tvReworksDblClick(Sender: TObject);
var
  iRecordID : integer;
  iReworkID, iWOID, iProductLineID, iJobID: integer;
  frmProductReWorkDEF: TfrmProductReWorkDEF;
begin
  inherited;
  if tvReworks.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvReworks.Controller.SelectedRecords[0].RecordIndex;
  iReworkID := StrToIntDef(VarToStr(tvReworks.DataController.GetValue(iRecordID, tvReworksReworkID.Index)),0);
  iWOID := StrToIntDef(VarToStr(tvReworks.DataController.GetValue(iRecordID, tvReworksID.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvReworks.DataController.GetValue(iRecordID, tvReworksJobID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvReworks.DataController.GetValue(iRecordID, tvReworksProductLineID.Index)),0);

  frmProductReworkDEF := TfrmProductReworkDEF.Create(self);
  try
    frmProductReWorkDEF.ID := iReworkID;
    frmProductReWorkDEF.WOID := iWOID;
    frmProductReWorkDEF.ProductLineID := iProductLineID;
    frmProductReWorkDEF.JobID := iJobID;
    frmProductReWorkDEF.UserID := gasBinder.UserID;
    frmProductReWorkDEF.ShowModal;
  finally
    frmProductReworkDEF.Release;
    GetReworkData;
    btnExpandAll.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductReworks.tvReworksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmProductReworks.tvReworksProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.




