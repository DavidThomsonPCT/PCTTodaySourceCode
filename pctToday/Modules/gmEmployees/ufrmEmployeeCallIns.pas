unit ufrmEmployeeCallIns;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, Vcl.ExtCtrls, cxCurrencyEdit, cxTextEdit, cxMemo, cxButtonEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridExportLink;

type
  TfrmEmployeeCallIns = class(TForm)
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnNewEmployee: TToolButton;
    ToolButton3: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintPageSetup: TPCTPageSetup;
    ToolButton4: TToolButton;
    btnExportToExcel: TToolButton;
    tvCallIns: TcxGridDBTableView;
    lvCallIns: TcxGridLevel;
    grdCallIns: TcxGrid;
    datCallins: TFDQuery;
    dsCallins: TDataSource;
    tvCallInsID: TcxGridDBColumn;
    tvCallInsEmployeeID: TcxGridDBColumn;
    tvCallInsPTODate: TcxGridDBColumn;
    tvCallInsPartial: TcxGridDBColumn;
    tvCallInsSubmittedOn: TcxGridDBColumn;
    tvCallInsManager: TcxGridDBColumn;
    tvCallInsFullName: TcxGridDBColumn;
    tvCallInsDepartment: TcxGridDBColumn;
    tvCallInsNotes: TcxGridDBColumn;
    tvCallInsAssignPoint: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    cmdGetCallIns: TFDCommand;
    procedure btnExportToExcelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCallInsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvCallInsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCallInsAssignPointPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmEmployeeCallIns: TfrmEmployeeCallIns;

implementation

{$R *.dfm}

uses udmEmployees, uGridOperations, ufrmEmployeePoints;

procedure TfrmEmployeeCallIns.btnExportToExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdCallIns, False, True, True, 'xls');
  end;
end;

procedure TfrmEmployeeCallIns.FormShow(Sender: TObject);
var
  dtStartDate, dtEndDate: TDateTime;
begin
  cmdGetCallIns.Execute();

  dtStartDate := Now;
  dtEndDate := Now - 14;

  tvCallIns.DataController.Filter.BeginUpdate;
  try
    tvCallIns.DataController.Filter.Root.Clear;
    tvCallIns.DataController.Filter.Root.AddItem(tvCallInsPTODate, foLessEqual, DateToStr(dtStartDate),DateToStr(dtStartDate));
    tvCallIns.DataController.Filter.Root.AddItem(tvCallInsPTODate, foGreaterEqual, DateToStr(dtEndDate),DateToStr(dtEndDate));
  finally
    tvCallIns.DataController.Filter.Active := True;
    tvCallIns.DataController.Filter.EndUpdate;
  end;

  SaveGridtoRegistry(tvCallIns);
  datCallins.Close;
  datCallins.Open();
end;

procedure TfrmEmployeeCallIns.tvCallInsAssignPointPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID : Integer;
  sEmployeeID: String;
  frmEmployeePoints: TfrmEmployeePoints;
begin
  if tvCallIns.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvCallIns.Controller.SelectedRecords[0].RecordIndex;
  sEmployeeID := VarToStr(tvCallIns.DataController.GetValue(iRecordID, tvCallInsEmployeeID.Index));
  frmEmployeePoints := TfrmEmployeePoints.Create(Self);
  try
    frmEmployeePoints.EmployeeID := StrTointDef(sEmployeeID,0);
    frmEmployeePoints.UserID := FUserID;
    frmEmployeePoints.ShowModal;
  finally
    frmEmployeePoints.Release;
    datCallins.Close;
    datCallins.Open();
    tvCallIns.DataController.Search.Locate(tvCallInsEmployeeID.Index, sEmployeeID)
  end;
end;

procedure TfrmEmployeeCallIns.tvCallInsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmEmployeeCallIns.tvCallInsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvCallInsNotes) or (AItem = tvCallInsAssignPoint) then AAllow := True;
end;

end.
