unit ufrmUnFinalizeReFinalize;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxPC,
  cxContainer, cxMaskEdit, cxDropDownEdit, cxLabel, cxDBEdit, cxImageComboBox,
  System.UITypes;

type
  TfrmUnFinalizeReFinalize = class(TPCTSecureForm)
    dsJobInfo: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnExcel: TToolButton;
    qryJobInfo: TFDQuery;
    cxPageControl1: TcxPageControl;
    tsUnFinalize: TcxTabSheet;
    tsHistory: TcxTabSheet;
    pnlUnfinalize: TJvCaptionPanel;
    lblJobNum: TcxLabel;
    edtJobNum: TcxCurrencyEdit;
    lblPart: TcxLabel;
    cbParts: TcxComboBox;
    edtPart: TcxDBTextEdit;
    qryGetJobID: TFDQuery;
    qryGetParts: TFDQuery;
    qryJobsFound: TFDQuery;
    qryGetJobPartID: TFDQuery;
    cxLabel1: TcxLabel;
    edtFinalizedSales: TcxDBDateEdit;
    cxLabel2: TcxLabel;
    edtFinalizedSalesAmount: TcxDBCurrencyEdit;
    cxLabel3: TcxLabel;
    edtJobName: TcxDBTextEdit;
    btnUnFinalize: TButton;
    btnRefinalize: TButton;
    cmdUnFinalized: TFDCommand;
    qryReFinalizedFound: TFDQuery;
    cmdReFinalized: TFDCommand;
    tvHistory: TcxGridDBTableView;
    lvHistory: TcxGridLevel;
    grdHistory: TcxGrid;
    qryHistory: TFDQuery;
    dsHistory: TDataSource;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryJobID: TcxGridDBColumn;
    tvHistoryFinalizedSales: TcxGridDBColumn;
    tvHistoryFinalizedSalesAmount: TcxGridDBColumn;
    tvHistoryLoggedBy: TcxGridDBColumn;
    tvHistoryLoggedDate: TcxGridDBColumn;
    tvHistoryReFinalized: TcxGridDBColumn;
    tvHistoryJobNum: TcxGridDBColumn;
    tvHistoryPart: TcxGridDBColumn;
    tvHistoryJob_Name: TcxGridDBColumn;
    tvHistoryFinalized_Sales: TcxGridDBColumn;
    tvHistoryFinalized_Sales_Amount: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    SaveDialog1: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure edtJobNumEnter(Sender: TObject);
    procedure edtJobNumExit(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    procedure btnUnFinalizeClick(Sender: TObject);
    procedure btnRefinalizeClick(Sender: TObject);
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure cxPageControl1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
  private
    FJobID: integer;
    procedure FindJob(const aJobNum: integer);
    function JobMatchesFound(const aJobNum : integer): integer;
    function GetJobID(const aJobNum: integer): integer; overload;
    function GetJobID(const aJobNum: integer; const aPart: String): integer; overload;
    procedure GetJobData(const aJobID: integer);
    procedure GetParts(const aJobNum: integer);
    function ReFinalizedFound(const aJobID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmUnFinalizeReFinalize: TfrmUnFinalizeReFinalize;

implementation

uses uGasBinder, uGridOperations, udmUnFinalizeReFinalize;

{$R *.dfm}

procedure TfrmUnFinalizeReFinalize.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdHistory, False, True, True, 'xls');
  end;
end;

procedure TfrmUnFinalizeReFinalize.btnRefinalizeClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Are you sure you want to Refinalize his Job?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdReFinalized.ParamByName('JobID').AsInteger := FJobID;
    cmdReFinalized.ParamByName('UserID').AsString := gasBinder.UserID;
    cmdReFinalized.Execute();
    GetJobData(FJobID);
    qryHistory.Close;
    qryHistory.Open();
  end;
end;

procedure TfrmUnFinalizeReFinalize.btnUnFinalizeClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Are you sure you want to Unfinalize his Job?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdUnFinalized.ParamByName('JobID').AsInteger := FJobID;
    cmdUnFinalized.ParamByName('UserID').AsString := gasBinder.UserID;
    cmdUnFinalized.Execute();
    GetJobData(FJobID);
    qryHistory.Close;
    qryHistory.Open();
  end;
end;

procedure TfrmUnFinalizeReFinalize.cxPageControl1Change(Sender: TObject);
begin
  inherited;
  btnExcel.Enabled := cxPageControl1.ActivePageIndex = 1;
end;

procedure TfrmUnFinalizeReFinalize.edtJobNumEnter(Sender: TObject);
begin
  inherited;
  FJobID := 0;
end;

procedure TfrmUnFinalizeReFinalize.edtJobNumExit(Sender: TObject);
begin
  inherited;
  FindJob(Trunc(edtJobNum.Value));
end;

procedure TfrmUnFinalizeReFinalize.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    FindJob(Trunc(edtJobNum.Value));
  end;
end;

procedure TfrmUnFinalizeReFinalize.FindJob(const aJobNum: integer);
begin
  if aJobNum > 0 then
  begin
    if JobMatchesFound(aJobNum) = 0 then
    begin
      MessageDlg('No Job Found.', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
    end
    else
    if JobMatchesFound(aJobNum) = 1 then
    begin
      FJobID := GetJobID(aJobNum);
      cbParts.Enabled := False;
      cbParts.Visible := False;
      edtPart.Visible := True;

      GetJobData(FJobID);
      ToolBar1.SetFocus;
    end
    else
    if JobMatchesFound(aJobNum) > 1 then
    begin
      cbParts.Visible := True;
      edtPart.Visible := False;
      cbParts.Enabled := True;
      GetParts(aJobNum);
      cbParts.SetFocus;
      cbParts.DroppedDown := true;
    end;
  end;
end;

procedure TfrmUnFinalizeReFinalize.FormCreate(Sender: TObject);
begin
  FormRev := '0.0d';
  inherited;
end;

procedure TfrmUnFinalizeReFinalize.FormShow(Sender: TObject);
begin
  inherited;
  cxPageControl1.ActivePageIndex := 0;
  qryHistory.Close;
  qryHistory.Open();
end;

function TfrmUnFinalizeReFinalize.GetJobID(const aJobNum: integer): integer;
begin
  Result := 0;
  qryGetJobID.Close;
  qryGetJobID.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetJobID.Open();
  if qryGetJobID.RecordCount = 1 then
  begin
    Result := qryGetJobID.FieldByName('ID').AsInteger;
  end;
  qryGetJobID.Close;
end;

procedure TfrmUnFinalizeReFinalize.GetJobData(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobInfo.Open();
end;

function TfrmUnFinalizeReFinalize.GetJobID(const aJobNum: integer;
  const aPart: String): integer;
begin
  Result := 0;
  qryGetJobPartID.Close;
  qryGetJobPartID.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetJobPartID.ParamByName('Part').AsString := aPart;
  qryGetJobPartID.Open();
  if qryGetJobPartID.RecordCount = 1 then
  begin
    Result := qryGetJobPartID.FieldByName('ID').AsInteger;
  end;
  qryGetJobPartID.Close;
end;

procedure TfrmUnFinalizeReFinalize.GetParts(const aJobNum: integer);
begin
  qryGetParts.Close;
  qryGetParts.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetParts.Open();
  if qryGetParts.RecordCount > 0 then
  begin
    cbParts.Properties.Items.Clear;
    while not qryGetParts.eof do
    begin
      cbParts.Properties.Items.Append(qryGetParts.FieldByName('Part').AsString);
      qryGetParts.Next;
    end;
  end;
  qryGetParts.Close;
end;

function TfrmUnFinalizeReFinalize.JobMatchesFound(const aJobNum: integer): integer;
begin
  Result := 0;
  qryJobsFound.Close;
  qryJobsFound.ParamByName('JobNum').AsInteger := aJobNum;
  qryJobsFound.Open();
  if qryJobsFound.RecordCount = 1 then
  begin
    Result := qryJobsFound.FieldByName('Matches').AsInteger;
  end;
  qryJobsFound.Close;
end;

procedure TfrmUnFinalizeReFinalize.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  inherited;
  btnUnfinalize.Enabled := not(DataSet.FieldByName('Finalized_Sales').IsNull);
  btnRefinalize.Enabled := DataSet.FieldByName('Finalized_Sales').IsNull;
end;

function TfrmUnFinalizeReFinalize.ReFinalizedFound(const aJobID: integer): boolean;
begin
  Result := False;
  qryReFinalizedFound.Close;
  qryReFinalizedFound.ParamByName('JobID').AsInteger := aJobID;
  qryReFinalizedFound.Open();
  if qryReFinalizedFound.RecordCount = 1 then
  begin
    Result := qryReFinalizedFound.Fields[0].AsInteger > 0;
  end;
  qryReFinalizedFound.Close;
end;

procedure TfrmUnFinalizeReFinalize.tvHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmUnFinalizeReFinalize.tvHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


