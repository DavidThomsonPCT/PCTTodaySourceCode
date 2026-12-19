unit ufrmTrainedSummary;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Data.Win.ADODB, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon;

type
  TfrmTrainedSummary = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    pnlTrained: TJvCaptionPanel;
    qryTrained: TADODataSet;
    dsTrained: TDataSource;
    tvTrained: TcxGridDBTableView;
    lvTrained: TcxGridLevel;
    grdTrained: TcxGrid;
    tvTrainedTaskID: TcxGridDBColumn;
    tvTrainedDepartment: TcxGridDBColumn;
    tvTrainedTask: TcxGridDBColumn;
    tvTrainedEmployeeID: TcxGridDBColumn;
    tvTrainedEmployee: TcxGridDBColumn;
    tvTrainedTrainerID: TcxGridDBColumn;
    tvTrainedTrainer: TcxGridDBColumn;
    tvTrainedTrainingDate: TcxGridDBColumn;
    tvTrainedHours: TcxGridDBColumn;
    tvTrainedColumn1: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormShow(Sender: TObject);
  private
    FTaskID: integer;
    procedure SetTaskID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write SetTaskID;
  end;

var
  frmTrainedSummary: TfrmTrainedSummary;

implementation

{$R *.dfm}

uses udmTrainingDeptsTasks, uGridOperations;

procedure TfrmTrainedSummary.FormShow(Sender: TObject);
begin
  if FTaskID > 0 then
  begin
    tvTrained.DataController.Filter.BeginUpdate;
    try
      tvTrained.DataController.Filter.Root.Clear;
      tvTrained.DataController.Filter.Root.AddItem
            (tvTrainedTaskID, foEqual, IntToStr(FTaskID), IntToStr(FTaskID));
    finally
      tvTrained.DataController.Filter.Active := True;
      tvTrained.DataController.Filter.EndUpdate;
    end;
  end;

  qryTrained.Close;
  qryTrained.Open;
  btnExpandAll.Click;

  SaveGridToRegistry(tvTrained);
end;

procedure TfrmTrainedSummary.SetTaskID(const Value: integer);
begin
  FTaskID := Value;
end;

end.
