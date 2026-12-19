unit ufrmProductionUnassignedErrors;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxMemo, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, PCTExpandAll,
  PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGridExportLink;

type
  TfrmProductionUnassignedErrors = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExportToExcel: TToolButton;
    tvErrors: TcxGridDBTableView;
    lvErrors: TcxGridLevel;
    grdErrors: TcxGrid;
    qryErrors: TADODataSet;
    dsErrors: TDataSource;
    tvErrorsErrorID: TcxGridDBColumn;
    tvErrorsJobNum: TcxGridDBColumn;
    tvErrorsPart: TcxGridDBColumn;
    tvErrorsWONum: TcxGridDBColumn;
    tvErrorsContractor: TcxGridDBColumn;
    tvErrorsProjectName: TcxGridDBColumn;
    tvErrorsSales_Initial: TcxGridDBColumn;
    tvErrorsDepartment: TcxGridDBColumn;
    tvErrorsSubDepartment: TcxGridDBColumn;
    tvErrorsErrorComments: TcxGridDBColumn;
    tvErrorsActionTaken: TcxGridDBColumn;
    tvErrorsErrorCost: TcxGridDBColumn;
    tvErrorsMainItem: TcxGridDBColumn;
    tvErrorsMainError: TcxGridDBColumn;
    tvErrorsLoginDate: TcxGridDBColumn;
    tvErrorsErrorEntryCompleteDate: TcxGridDBColumn;
    tvErrorsDaysLoggedToEntryComplete: TcxGridDBColumn;
    tvErrorsJobID: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    tvErrorsLotNum: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvErrorsDblClick(Sender: TObject);
    procedure tvErrorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvErrorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExportToExcelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProductionUnassignedErrors: TfrmProductionUnassignedErrors;

implementation

{$R *.dfm}

uses udmProdSchedule, udmErrors, ufrmErrorDataEntry1;

procedure TfrmProductionUnassignedErrors.btnExportToExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdErrors, False, True, True, 'xlsx');
  end;
end;

procedure TfrmProductionUnassignedErrors.FormShow(Sender: TObject);
begin
  qryErrors.Close;
  qryErrors.Open;
  tvErrors.DataController.Filter.BeginUpdate;
  try
    tvErrors.DataController.Filter.Root.Clear;
    tvErrors.DataController.Filter.Root.AddItem(tvErrorsSubDepartment, foEqual, NULL,'Blank');
  finally
    tvErrors.DataController.Filter.Active := True;
    tvErrors.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmProductionUnassignedErrors.tvErrorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmProductionUnassignedErrors.tvErrorsDblClick(Sender: TObject);
var
  frmErrorDataEntry1: TfrmErrorDataEntry1;
  iRecordID: integer;
begin
  if tvErrors.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvErrors.Controller.SelectedRecords[0].RecordIndex;

  frmErrorDataEntry1 := TfrmErrorDataEntry1.Create(Self);
  try
    frmErrorDataEntry1.sJobNum := VarToStr(tvErrors.DataController.GetValue(iRecordID, tvErrorsJobNum.Index));
    frmErrorDataEntry1.sPart :=VarToStr(tvErrors.DataController.GetValue(iRecordID, tvErrorsPart.Index));
    frmErrorDataEntry1.spcJobDataID := VarToStr(tvErrors.DataController.GetValue(iRecordID, tvErrorsJobID.Index));;
    frmErrorDataEntry1.sErrorID := VarToStr(tvErrors.DataController.GetValue(iRecordID, tvErrorsErrorID.Index));;
    frmErrorDataEntry1.sWoNum := VarToStr(tvErrors.DataController.GetValue(iRecordID, tvErrorsWONum.Index));;
    frmErrorDataEntry1.sCaller := 'GMERRORREPORTING';
    frmErrorDataEntry1.sDataEntryMode := 'EDIT';
    frmErrorDataEntry1.ShowModal;
  finally
    frmErrorDataEntry1.Release;
  end;
end;

procedure TfrmProductionUnassignedErrors.tvErrorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
