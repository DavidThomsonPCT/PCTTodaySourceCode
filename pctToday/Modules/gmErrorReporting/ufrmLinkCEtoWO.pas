unit ufrmLinkCEtoWO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Data.DB, Data.Win.ADODB,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTExpandAll, PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls,
  PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, dxPSCore, dxPScxCommon,
  cxClasses, System.ImageList, Vcl.ImgList, cxImageList, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit, cxMemo,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxGridCustomView, cxGrid, cxContainer, Vcl.StdCtrls, cxDBEdit,
  cxLabel, cxHyperLinkEdit, System.UITypes, System.StrUtils;

type
  TfrmLinkCEtoWO = class(TForm)
    pctImages: TcxImageList;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintPageSetup: TPCTPageSetup;
    ToolButton4: TToolButton;
    btnExportToExcel: TToolButton;
    pnlWO: TJvCaptionPanel;
    tvWorkOrders: TcxGridDBTableView;
    lvWorkOrders: TcxGridLevel;
    grdWorkOrders: TcxGrid;
    tvWorkOrdersID: TcxGridDBColumn;
    tvWorkOrderswonum: TcxGridDBColumn;
    tvWorkOrdersjobnum: TcxGridDBColumn;
    tvWorkOrderspart: TcxGridDBColumn;
    tvWorkOrderswoJobID: TcxGridDBColumn;
    tvWorkOrderswodescription: TcxGridDBColumn;
    tvWorkOrderswocomments: TcxGridDBColumn;
    tvWorkOrdersworeasons: TcxGridDBColumn;
    tvWorkOrderswoclass: TcxGridDBColumn;
    tvWorkOrderswologgedin: TcxGridDBColumn;
    tvWorkOrderswoRegion: TcxGridDBColumn;
    tvWorkOrderswoCreatedBy: TcxGridDBColumn;
    pnlJobInfo: TJvCaptionPanel;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    btnLinkWOtoError: TButton;
    tvWorkOrderswoCancel: TcxGridDBColumn;
    tvWorkOrdersStage: TcxGridDBColumn;
    tvWorkOrdersErrorCount: TcxGridDBColumn;
    tvWorkOrderswoapptdate: TcxGridDBColumn;
    tvWorkOrderswoLinktoPDF: TcxGridDBColumn;
    tvWorkOrderswoLinktoRFA: TcxGridDBColumn;
    tvWorkOrderspd_LinkToBuilderPO: TcxGridDBColumn;
    tvWorkOrdersLinked: TcxGridDBColumn;
    updLinkError: TADOCommand;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvWorkOrdersErrorID: TcxGridDBColumn;
    btnUnLinkWOFromError: TButton;
    updUnLinkError: TADOCommand;
    qryWorkOrders: TADODataSet;
    dsWorkOrders: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure btnLinkWOtoErrorClick(Sender: TObject);
    procedure tvWorkOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWorkOrdersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvWorkOrdersDblClick(Sender: TObject);
    procedure btnUnLinkWOFromErrorClick(Sender: TObject);
    procedure tvWorkOrdersFocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    FJobID: integer;
    FErrorID: integer;
    FWONum: integer;
    FCancelled: boolean;
    procedure GetWorkOrders;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ErrorID: integer read FErrorID write FErrorID;
    property WONum: integer read FWONum write FWONum;
    property Cancelled: boolean read FCancelled write FCancelled;
  end;

var
  frmLinkCEtoWO: TfrmLinkCEtoWO;

implementation

{$R *.dfm}

uses udmErrors; //, ufrmWorkOrderDEF;

procedure TfrmLinkCEtoWO.btnLinkWOtoErrorClick(Sender: TObject);
var
  iRecordID, FID : integer;
begin
  FCancelled := False;
  if tvWorkOrders.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvWorkOrders.Controller.SelectedRecords[0].RecordIndex;
  FWONum := StrToIntDef(VarToStr(tvWorkOrders.DataController.GetValue(iRecordID, tvWorkOrdersWONum.Index)),0);

  if (MessageDlg('Link WO # '+IntToStr(FWONum)+' to  Error '+IntToStr(FErrorID)+' ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FCancelled := False;
    updLinkError.Parameters.ParamByName('ErrorID').Value := FErrorID;
    updLinkError.Parameters.ParamByName('WONum').Value := FWONum;
    updLinkError.Execute;
  end;
  GetWorkOrders;
  tvWorkOrders.DataController.Groups.FullExpand;
end;

procedure TfrmLinkCEtoWO.btnUnLinkWOFromErrorClick(Sender: TObject);
var
  iRecordID, FID : integer;
begin
  FCancelled := False;
  if tvWorkOrders.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvWorkOrders.Controller.SelectedRecords[0].RecordIndex;
  FWONum := StrToIntDef(VarToStr(tvWorkOrders.DataController.GetValue(iRecordID, tvWorkOrdersWONum.Index)),0);

  if (MessageDlg('Unlink WO # '+IntToStr(FWONum)+' to  Error '+IntToStr(FErrorID)+' ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FCancelled := False;
    updUnlinkError.Parameters.ParamByName('ErrorID').Value := FErrorID;
    updUnlinkError.Execute;
    FWONum := 0;
  end;
  GetWorkOrders;
  tvWorkOrders.DataController.Groups.FullExpand;
end;

procedure TfrmLinkCEtoWO.FormShow(Sender: TObject);
begin
  FCancelled := True;
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  GetWorkOrders;
  btnUnLinkWOFromError.Enabled := qryWorkOrders.RecordCount > 0;
  btnLinkWOtoError.Enabled := qryWorkOrders.RecordCount > 0;
  tvWorkOrders.DataController.Groups.FullExpand;
end;

procedure TfrmLinkCEtoWO.GetWorkOrders;
begin
  qryWorkOrders.Close;
  qryWorkOrders.Parameters.ParamByName('JobID').Value := FJobID;
  qryWorkOrders.Parameters.ParamByName('ErrorID').Value := FErrorID;
  qryWorkOrders.Open;
end;

procedure TfrmLinkCEtoWO.tvWorkOrdersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmLinkCEtoWO.tvWorkOrdersDblClick(Sender: TObject);
//var
//  frmWorkOrderDEF: TfrmWorkOrderDEF;
begin
//  Screen.Cursor:= crSQLWait;
//  frmWorkOrderDEF := TfrmWorkOrderDEF.Create(Self);
//  try
//    frmWorkOrderDEF.WOID := aWOID;
//    frmWorkOrderDEF.JobID := aJobID;
//    frmWorkOrderDEF.WorkOrderPrinter := Self.FWorkOrderPrinter;
//    frmWorkOrderDEF.BarCodePrinter := Self.FBarCodePrinter;
//    frmWorkOrderDEF.UserID := gasBinder.UserID;
//    frmWorkOrderDEf.ShowModal;
//  finally
//    frmWorkOrderDEF.Release;
////    btnRefreshGrid.Click;
//    Screen.Cursor:= crDefault;
//  end;
end;

procedure TfrmLinkCEtoWO.tvWorkOrdersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvWorkOrderswoLinktoPDF) or
      (AItem = tvWorkOrderswoLinktoRFA) or
       (AItem = tvWorkOrderspd_LinkToBuilderPO) then
    AAllow := True;
end;

procedure TfrmLinkCEtoWO.tvWorkOrdersFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var
  Linked: TcxCustomGridTableItem;
begin
  if AFocusedRecord <> nil then
  begin
    Linked := (Sender as TcxGridDBTableView).GetColumnByFieldName('Linked');

    btnLinkWOTOError.Visible := (Linked <> nil) and
       (ContainsText(VarToStr(AFocusedRecord.Values[Linked.Index]),'not linked'));

    btnUnLinkWOFromError.Visible := not(btnLinkWOTOError.Visible);
  end;
end;

end.
