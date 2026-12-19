unit ufrmCustomerAllFollowUps;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls,
  Vcl.ExtCtrls, Data.Win.ADODB, cxCurrencyEdit, cxTextEdit, cxCalendar,
  cxContainer, cxDBEdit, IOUtils, Types, ShellAPI, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, cxDBLookupComboBox, cxGridExportLink,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu;

type
  TfrmCustomerAllFollowUps = class(TForm)
    qryFollowups: TADODataSet;
    dsFollowups: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    tvFollowUps: TcxGridDBTableView;
    lvFollowUps: TcxGridLevel;
    grdFollowUps: TcxGrid;
    pnlContractorInfo: TJvCaptionPanel;
    qryCustomer: TADODataSet;
    dsCustomer: TDataSource;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsContractor: TcxGridDBColumn;
    tvFollowUpsEntryDate: TcxGridDBColumn;
    tvFollowUpsUserName: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsActionTaken: TcxGridDBColumn;
    tvFollowUpsNextFollowUp: TcxGridDBColumn;
    tvFollowUpsPriority: TcxGridDBColumn;
    tvFollowUpsContractorID: TcxGridDBColumn;
    tvFollowUpsFollowUpSource: TcxGridDBColumn;
    tvFollowUpsDaysFromLastFollowUp: TcxGridDBColumn;
    tvFollowUpsDaysCount: TcxGridDBColumn;
    tvFollowUpsSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvFollowUpsBetweenCount: TcxGridDBColumn;
    Name: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    edtName: TcxDBTextEdit;
    edtOwner: TcxDBTextEdit;
    edtAcctStatus: TcxDBTextEdit;
    edtCustomerType: TcxDBTextEdit;
    btnBusinessLinkDocs: TButton;
    Label1: TLabel;
    qryBusinessFolder: TADODataSet;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnSetupPage: TPCTPageSetup;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvFollowUpsSales_Person: TcxGridDBColumn;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvFollowUpsLast_Edit_Date: TcxGridDBColumn;
    tvFollowUpsLast_Posted_Status: TcxGridDBColumn;
    tvFollowUpsLast_Posted_Stage: TcxGridDBColumn;
    tvFollowUpsAcctStatus: TcxGridDBColumn;
    tvFollowUpsStatusDetail: TcxGridDBColumn;
    tvFollowUpsTotal_Bid_Amount: TcxGridDBColumn;
    tvFollowUpsTotal_Sales_Amount: TcxGridDBColumn;
    tvFollowUpsTotal_Finalized_Sales: TcxGridDBColumn;
    tvFollowUpsAcctStage: TcxGridDBColumn;
    tvFollowUpsCustomer_Type: TcxGridDBColumn;
    Label4: TLabel;
    edtSalesPerson: TcxDBTextEdit;
    btnSalesRepChangelog: TButton;
    btnActivity: TButton;
    qryContactMethod: TADODataSet;
    qryPurpose: TADODataSet;
    dsContactMethod: TDataSource;
    dsPurpose: TDataSource;
    tvFollowUpsPurpose: TcxGridDBColumn;
    Button1: TButton;
    procedure btnBusinessLinkDocsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure qryCustomerAfterOpen(DataSet: TDataSet);
    procedure tvFollowUpsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnSalesRepChangelogClick(Sender: TObject);
    procedure btnActivityClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    BusinessFolderLink : String;
    FContractorID: integer;
    FUserID: String;
    FTeam: String;
    function GetBusinessDocCount(const aBusinessName: String): Integer;
    procedure SetContractorID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetTeam(const Value: String);
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property UserID: String read FUserID write SetUserID;
    property Team: String read FTeam write SetTeam;
  end;

var
  frmCustomerAllFollowUps: TfrmCustomerAllFollowUps;

implementation

{$R *.dfm}

uses udmCustomerFollowups ,uGridOperations, ufrmSRChangelog, ufrmContractorJobActivity,
  ufrmLeadsDataEntry;

procedure TfrmCustomerAllFollowUps.btnActivityClick(Sender: TObject);
var
  frmContractorJobActivity: TfrmContractorJobActivity;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmContractorJobActivity := TfrmContractorJobActivity.Create(Self);
  try

    frmContractorJobActivity.iContractorID := FContractorID;
    frmContractorJobActivity.AsBusiness := 'Contractor';
    frmContractorJobActivity.ProductLine := 'Cabinets';
    frmContractorJobActivity.UserID := FUserID;
    frmContractorJobActivity.ShowModal;
  finally
    frmContractorJobActivity.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomerAllFollowUps.btnBusinessLinkDocsClick(Sender: TObject);
var
  FolderName : string;
begin
  inherited;
  FolderName :=
    BusinessFolderLink + qryCustomer.FieldByName('Name').AsString;
  if DirectoryExists(FolderName) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
      PChar('/open,"' + FolderName+'"'), nil, SW_NORMAL);
  end
  else
  begin
    if (MessageDlg('Folder does not exist.'+#13+#10+'Do you want to create it?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      ForceDirectories(FolderName);
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + FolderName+'"'), nil, SW_NORMAL);
    end;
  end;
end;

procedure TfrmCustomerAllFollowUps.btnExportToExcelClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdFollowUps, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomerAllFollowUps.btnSalesRepChangelogClick(Sender: TObject);
var
  frmSRChangelog: TfrmSRChangelog;
begin
  Screen.Cursor := crSQLWait;
  frmSRChangelog := TfrmSRChangelog.Create(Self);
  try
    frmSRChangelog.ContractorID := FContractorID;
    frmSRChangelog.ShowModal;
  finally
    frmSRChangelog.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomerAllFollowUps.Button1Click(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
    frmLeadsDataEntry.SelectedContractor := edtName.Text;
    frmLeadsDataEntry.iContractorID := FContractorID;
    frmLeadsDataEntry.sContractor := edtName.Text;
    frmLeadsDataEntry.ProductLine := 'AccountManager';
    frmLeadsDataEntry.AsBusiness := 'Contractor';
    frmLeadsDataEntry.ShowModal;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
  btnRefresh.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomerAllFollowUps.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  Screen.Cursor := crSQLWait;
  try
    qryContactMethod.Close;
    qryContactMethod.Open;
    qryPurpose.Close;
    qryPurpose.Open;

    qryBusinessFolder.Close;
    qryBusinessFolder.Open;
    BusinessFolderLink := qryBusinessFolder.FieldByName('BusinessFolderLink').AsString;
    qryBusinessFolder.Close;

    qryCustomer.Close;
    qryCustomer.Parameters.ParamByName('ContractorID').Value := FContractorID;
    qryCustomer.Open;

    qryFollowups.Close;
    qryFollowups.Parameters.ParamByName('ContractorID').Value := FContractorID;
    qryFollowups.Open;

    tvFollowUps.DataController.Filter.BeginUpdate;
    try
      tvFollowUps.DataController.Filter.Root.Clear;
      AItemList := tvFollowUps.DataController.Filter.Root.AddItemList(fboOr);
      AItemList.AddItem(tvFollowUpsFollowUpSource, foEqual, FTeam, FTeam);
      AItemList.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Admin', 'Admin');
    finally
      tvFollowUps.DataController.Filter.Active := True;
      tvFollowUps.DataController.Filter.EndUpdate;
    end;
    SaveGridToRegistry(tvFollowUps);
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmCustomerAllFollowUps.GetBusinessDocCount(
  const aBusinessName: String): Integer;
var
  LList: TStringDynArray;
  I, FileCount: Integer;
  LSearchOption: TSearchOption;
  FolderName: String;
  Attributes: Word;
begin
  Result := 0;

  FolderName := BusinessFolderLink + aBusinessName + '\';
  if DirectoryExists(FolderName) then
  begin
    LSearchOption := TSearchOption.soAllDirectories;
    LList := TDirectory.GetFiles(FolderName, '*.*', LSearchOption);
    FileCount := 0;
    for I := 0 to Length(LList) - 1 do
    begin
      Attributes := FileGetAttr(LList[I]);
      if not((Attributes and faHidden) = faHidden) then Inc(FileCount);
    end;
    Result := FileCount;
  end;
end;

procedure TfrmCustomerAllFollowUps.qryCustomerAfterOpen(DataSet: TDataSet);
begin
  btnBusinessLinkDocs.Caption :=
    'Docs Available '+ IntToStr(GetBusinessDocCount(DataSet.FieldByName('Name').AsString));
  btnBusinessLinkDocs.Enabled := True;
end;

procedure TfrmCustomerAllFollowUps.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmCustomerAllFollowUps.SetTeam(const Value: String);
begin
  FTeam := Value;
end;

procedure TfrmCustomerAllFollowUps.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmCustomerAllFollowUps.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerAllFollowUps.tvFollowUpsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, AResult, BResult: Variant;
    colLastFollowUp, colLastCount, colDayBetween, colBetweenCount: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvFollowUps.GridView = tvFollowUps then
    begin
      colLastFollowUp := tvFollowUpsDaysFromLastFollowUp;
      colLastCount := tvFollowUpsDaysCount;
      colDayBetween := tvFollowUpsSchDaysBetweenFollowUp;
      colBetweenCount := tvFollowUpsBetweenCount;
    end;

    ASummary := lvFollowUps.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colLastFollowUp)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colLastCount)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colDayBetween)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBetweenCount)];

    // Average Days From Last FollowUp
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 <> 0) then AResult := Round(V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colLastFollowUp)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colLastFollowUp)] := strToFloat('0');

    // Average Days Between Followups
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then
    begin
      BResult := 0;
      if (V4 <> 0) then BResult := Round(V3 / V4);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colDayBetween)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colDayBetween)] := strToFloat('0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvFollowUps.GridView = tvFollowUps then
        Result := tvFollowUps.DataController.Groups
      end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, AResult, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colLastFollowUp, colLastCount, colDayBetween, colBetweenCount: TcxGridColumn;
    begin
      // year to date view
      if lvFollowUps.GridView = tvFollowUps then
      begin
        colLastFollowUp := tvFollowUpsDaysFromLastFollowUp;
        colLastCount := tvFollowUpsDaysCount;
        colDayBetween := tvFollowUpsSchDaysBetweenFollowUp;
        colBetweenCount := tvFollowUpsBetweenCount;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      // Average Days From Last FollowUp
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colLastFollowUp)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colLastCount)];
      AResult := 0;
      if (V2 > 0) then AResult := Round(V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colLastFollowUp)] := AResult;

      // Average Days Between Followups
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colDayBetween)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBetweenCount)];
      BResult := 0;
      if (V4 > 0) then BResult := Round(V3 / V4);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colDayBetween)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmCustomerAllFollowUps.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
