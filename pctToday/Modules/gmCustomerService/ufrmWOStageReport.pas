unit ufrmWOStageReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxGridBandedTableView, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ToolWin, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmWOStageReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    cxGrid1: TcxGrid;
    gvWOStageReport: TcxGridDBTableView;
    gvWOStageReportID: TcxGridDBColumn;
    gvWOStageReportwonum: TcxGridDBColumn;
    gvWOStageReportwologgedin: TcxGridDBColumn;
    gvWOStageReportStage_1_Complete_DT: TcxGridDBColumn;
    gvWOStageReportDaysInStage1: TcxGridDBColumn;
    gvWOStageReportStage_2_Complete_DT: TcxGridDBColumn;
    gvWOStageReportDaysInStage2: TcxGridDBColumn;
    gvWOStageReportStage_3_Complete_DT: TcxGridDBColumn;
    gvWOStageReportDaysInStage3: TcxGridDBColumn;
    gvWOStageReportStage_4_Complete_DT: TcxGridDBColumn;
    gvWOStageReportDaysInStage4: TcxGridDBColumn;
    gvWOStageReportStage_5_Complete_DT: TcxGridDBColumn;
    gvWOStageReportDaysInStage5: TcxGridDBColumn;
    gvWOStageReportstage: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxStyleRepository1: TcxStyleRepository;
    styBKG_YELLOW: TcxStyle;
    styBKG_RED: TcxStyle;
    styBKG_WHITE: TcxStyle;
    styEvenRow: TcxStyle;
    cxGridBandedTableViewStyleSheet1: TcxGridBandedTableViewStyleSheet;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWOStageReport: TfrmWOStageReport;

implementation
uses udmWorkorder;

{$R *.dfm}

procedure TfrmWOStageReport.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmWOStageReport.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.Setfocus;
  with dmWorkorder.qryWOReport do begin
    Close;
    sql.Clear;
    sql.Add('Select * From WorkOrder_View');
    Open;
  end;
end;

end.
