unit ufrmWOSummary;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.StdCtrls,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCurrencyEdit, cxCalendar, cxMemo, System.StrUtils, cxTimeEdit,
  cxHyperLinkEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridExportLink;

type
  TfrmWOSummary = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    lbljobnum: TLabel;
    edtJobNum: TcxDBTextEdit;
    lblcontractor: TLabel;
    edContractor: TcxDBTextEdit;
    Label5: TLabel;
    edtJobName: TcxDBTextEdit;
    lblcity: TLabel;
    edtJobLocation: TcxDBTextEdit;
    Label1: TLabel;
    edtSalesInitial: TcxDBTextEdit;
    Label2: TLabel;
    edtPlan: TcxDBTextEdit;
    edtElevation: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    edtLayout: TcxDBTextEdit;
    tvWOSummary: TcxGridDBTableView;
    lvWOSummary: TcxGridLevel;
    grdWOSummary: TcxGrid;
    qryWOSummary: TFDQuery;
    dsWOSummary: TDataSource;
    tvWOSummaryJobID: TcxGridDBColumn;
    tvWOSummaryWONum: TcxGridDBColumn;
    tvWOSummaryKeyField: TcxGridDBColumn;
    tvWOSummaryProductlineID: TcxGridDBColumn;
    tvWOSummaryProductline: TcxGridDBColumn;
    tvWOSummaryWOTypeClass: TcxGridDBColumn;
    tvWOSummaryAppointmentDate: TcxGridDBColumn;
    tvWOSummaryProductID: TcxGridDBColumn;
    tvWOSummaryStage: TcxGridDBColumn;
    tvWOSummaryDescription: TcxGridDBColumn;
    tvWOSummaryWOID: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormShow(Sender: TObject);
    procedure tvWOSummaryProductlineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWOSummaryDblClick(Sender: TObject);
    procedure tvWOSummaryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExcelClick(Sender: TObject);
  private
    FJobID: integer;
    FWorkOrderPrinter: String;
    FBarCodePrinter: String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property WorkOrderPrinter: String read FWorkOrderPrinter write FWorkOrderPrinter;
    property BarCodePrinter: String read FBarCodePrinter write FBarCodePrinter;
  end;

var
  frmWOSummary: TfrmWOSummary;

implementation

{$R *.dfm}

uses udmMasterWorkOrderGrid, ugasBinder, ufrmProductWorkOrderDEF, ufrmWorkOrderDEF;

procedure TfrmWOSummary.btnExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdWOSummary, False, True, True, 'xls');
  end;
end;

procedure TfrmWOSummary.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryWOSummary.Close;
  qryWOSummary.ParamByName('JobID').AsInteger := FJobID;
  qryWOSummary.Open();
end;

procedure TfrmWOSummary.tvWOSummaryDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sKeyField: String;
  FProductID, FJobID, FProductLineID, FWOID: integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
  frmWorkOrderDEF: TfrmWorkOrderDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvWOSummary.Controller.SelectedRecords[0].RecordIndex;
      sKeyField := VarToStr(tvWOSummary.DataController.GetValue(iRecordID, tvWOSummaryKeyField.Index));
      if ContainsText(sKeyField,'CWO') then
      begin
        FJobID := StrToIntDef(VarToStr(tvWOSummary.DataController.GetValue(iRecordID, tvWOSummaryJobID.Index)),0);
        FWOID := StrToIntDef(VarToStr(tvWOSummary.DataController.GetValue(iRecordID, tvWOSummaryWOID.Index)),0);
        frmWorkOrderDEF := TfrmWorkOrderDEF.Create(Self);
        try
          frmWorkOrderDEF.WOID := FWOID;
          frmWorkOrderDEF.JobID := FJobID;
          frmWorkOrderDEF.WorkOrderPrinter := FWorkOrderPrinter;
          frmWorkOrderDEF.BarCodePrinter := FBarCodePrinter;
          frmWorkOrderDEF.UserID := gasBinder.UserID;
          frmWorkOrderDEf.ShowModal;
        finally
          frmWorkOrderDEF.Release;
        end;
      end
      else
      begin
        FProductID := StrToIntDef(VarToStr(tvWOSummary.DataController.GetValue(iRecordID, tvWOSummaryProductID.Index)),0);
        FJobID := StrToIntDef(VarToStr(tvWOSummary.DataController.GetValue(iRecordID, tvWOSummaryJobID.Index)),0);
        FProductLineID := StrToIntDef(VarToStr(tvWOSummary.DataController.GetValue(iRecordID, tvWOSummaryProductLineID.Index)),0);
        FWOID := StrToIntDef(VarToStr(tvWOSummary.DataController.GetValue(iRecordID, tvWOSummaryWONum.Index)),0);

        frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
        try
          frmProductWorkOrderDEF.ProductID := FProductID;
          frmProductWorkOrderDEF.JobID := FJobID;
          frmProductWorkOrderDEF.UserID := gasBinder.UserID;
          frmProductWorkOrderDEF.ProductLineID := FProductLineID;
          frmProductWorkOrderDEF.Operations := True;
      //    frmProductWorkOrderDEF.AccountManager := FAccountManager;
          frmProductWorkOrderDEF.WOID := FWOID;
          frmProductWorkOrderDEF.ShowModal;
        finally
          frmProductWorkOrderDEF.Release;
          btnRefreshGrid.Click;
        end;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWOSummary.tvWOSummaryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmWOSummary.tvWOSummaryProductlineStylesGetContentStyle(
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
