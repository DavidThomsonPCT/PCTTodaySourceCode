unit ufrmCustomerAllFollowUpsNJA;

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
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCustomerAllFollowUpsNJA = class(TForm)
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
    Button1: TButton;
    qryCustomer: TFDQuery;
    qryBusinessFolder: TFDQuery;
    qryFollowups: TFDQuery;
    procedure btnBusinessLinkDocsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure qryCustomerAfterOpen(DataSet: TDataSet);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnSalesRepChangelogClick(Sender: TObject);
  private
    { Private declarations }
    BusinessFolderLink : String;
    FContractorID: integer;
    FUserID: String;
    FContractorName: String;
    function GetBusinessDocCount(const aBusinessName: String): Integer;
    procedure SetContractorID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetContractorName(const Value: String);
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property ContractorName: String read FContractorName write SetContractorName;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmCustomerAllFollowUpsNJA: TfrmCustomerAllFollowUpsNJA;

implementation

{$R *.dfm}

uses udmCustomerFollowups ,uGridOperations, ufrmSRChangelog; //, ufrmLeadsDataEntry;

procedure TfrmCustomerAllFollowUpsNJA.btnBusinessLinkDocsClick(Sender: TObject);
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

procedure TfrmCustomerAllFollowUpsNJA.btnExportToExcelClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdFollowUps, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomerAllFollowUpsNJA.btnSalesRepChangelogClick(Sender: TObject);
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

procedure TfrmCustomerAllFollowUpsNJA.FormShow(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  try

    qryBusinessFolder.Close;
    qryBusinessFolder.Open;
    BusinessFolderLink := qryBusinessFolder.FieldByName('BusinessFolderLink').AsString;
    qryBusinessFolder.Close;

    qryCustomer.Close;
    qryCustomer.ParamByName('ContractorID').AsInteger := FContractorID;
    qryCustomer.Open;

    qryFollowups.Close;
    qryFollowups.ParamByName('ContractorID').AsInteger := FContractorID;
    qryFollowups.ParamByName('ContractorName').AsString := FContractorName;
    qryFollowups.Open;

    SaveGridToRegistry(tvFollowUps);
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmCustomerAllFollowUpsNJA.GetBusinessDocCount(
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

procedure TfrmCustomerAllFollowUpsNJA.qryCustomerAfterOpen(DataSet: TDataSet);
begin
  btnBusinessLinkDocs.Enabled := DataSet.RecordCount = 1;
  btnSalesRepChangelog.Enabled := DataSet.RecordCount = 1;
  if DataSet.RecordCount = 1 then
  begin
    btnBusinessLinkDocs.Caption :=
      'Docs Available '+ IntToStr(GetBusinessDocCount(DataSet.FieldByName('Name').AsString));
  end;
end;

procedure TfrmCustomerAllFollowUpsNJA.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmCustomerAllFollowUpsNJA.SetContractorName(const Value: String);
begin
  FContractorName := Value;
end;

procedure TfrmCustomerAllFollowUpsNJA.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmCustomerAllFollowUpsNJA.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerAllFollowUpsNJA.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
