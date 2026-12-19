unit ufrmJobWOList ;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxContainer, cxGroupBox, ToolWin,
  cxLabel, cxTextEdit, cxCurrencyEdit, cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore,
  dxPSContainerLnk, cxDropDownEdit, cxDBLookupComboBox, ADODB, cxMemo,
  cxHyperLinkEdit, DateUtils, cxLookAndFeelPainters, cxCheckBox,
  cxLookAndFeels, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSImgLnk,
  dxScrollbarAnnotations, PCTCollapseAll, PCTExpandAll, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPSLbxLnk, dxUIAClasses;

type
  TfrmJobWOList  = class(TForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    grdWOs: TcxGrid;
    tvWOs: TcxGridDBTableView;
    lvWOs: TcxGridLevel;
    qryWO: TADODataSet;
    dsWO: TDataSource;
    pnlToolBar: TPanel;
    tbButtons: TToolBar;
    Separator1: TToolButton;
    btnPrint: TToolButton;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    btnNewWO: TToolButton;
    tvWOsID: TcxGridDBColumn;
    tvWOsWONum: TcxGridDBColumn;
    tvWOsJobNum: TcxGridDBColumn;
    tvWOsPart: TcxGridDBColumn;
    tvWOsContractor: TcxGridDBColumn;
    tvWOsJob_Name: TcxGridDBColumn;
    tvWOsJob_Location: TcxGridDBColumn;
    tvWOsRegion: TcxGridDBColumn;
    tvWOsSales_Initial: TcxGridDBColumn;
    tvWOswodescription: TcxGridDBColumn;
    tvWOswocomments: TcxGridDBColumn;
    tvWOswoNextFollowupDate: TcxGridDBColumn;
    tvWOswoTargetedShopComplete: TcxGridDBColumn;
    tvWOswobinnum: TcxGridDBColumn;
    tvWOswoapptdate: TcxGridDBColumn;
    tvWOswoApptTime: TcxGridDBColumn;
    tvWOswoBy: TcxGridDBColumn;
    tvWOsStage: TcxGridDBColumn;
    tvWOswoCancel: TcxGridDBColumn;
    tvWOswoJobID: TcxGridDBColumn;
    tvWOspd_LinkToBuilderPO: TcxGridDBColumn;
    tvWOswoClass: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvWOsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure tvWOsErrorDocLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvWOsDblClick(Sender: TObject);
    procedure tvWOsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewWOClick(Sender: TObject);
  private
    { Private declarations }
    FJobNum: integer;
    FWorkOrderPrinter: String;
    FBarCodePrinter: String;
    FFromProdSchedule: boolean;
    FFromCustomSales: boolean;
    procedure SetJobNum(const Value: integer);
    procedure SetWorkOrderPrinter(const Value: String);
    procedure SetBarCodePrinter(const Value: String);
    procedure GetWorkOrderDEF(const aWOID, aJobID: integer; aFromProdSchedule,aFromCustomSales: boolean);
  public
    { Public declarations }
    property JobNum: integer read FJobNum write SetJobNum;
    property WorkOrderPrinter: String read FWorkOrderPrinter write SetWorkOrderPrinter;
    property BarCodePrinter: String read FBarCodePrinter write SetBarCodePrinter;
    property FromProdSchedule: boolean read FFromProdSchedule write FFromProdSchedule;
    property FromCustomSales: boolean read FFromCustomSales write FFromCustomSales;
  end;

var
  frmJobWOList : TfrmJobWOList ;


implementation

uses
  ugasBinder, pctUserClass, udmProdSchedule, ufrmWorkOrderDEF;

{$R *.dfm}

procedure TfrmJobWOList.FormShow(Sender: TObject);
begin
  tvWOs.DataController.Filter.BeginUpdate;
  try
    tvWOs.DataController.Filter.Root.Clear;
    tvWOs.DataController.Filter.Root.AddItem
          (tvWOswoCancel, foEqual, NULL,'not Cancelled');
  finally
    tvWOs.DataController.Filter.Active := True;
    tvWOs.DataController.Filter.EndUpdate;
  end;

  qryWO.Close;
  qryWO.Parameters.ParamByName('JobNum').Value := FJobNum;
  qryWO.Open;
  btnExpandAll.Click;
end;

procedure TfrmJobWOList.GetWorkOrderDEF(const aWOID, aJobID: integer;
  aFromProdSchedule, aFromCustomSales: boolean);
var
  frmWorkOrderDEF: TfrmWorkOrderDEF;
begin
  Screen.Cursor:= crSQLWait;
  frmWorkOrderDEF := TfrmWorkOrderDEF.Create(Self);
  try
    frmWorkOrderDEF.WOID := aWOID;
    frmWorkOrderDEF.JobID := aJobID;
    frmWorkOrderDEF.WorkOrderPrinter := Self.FWorkOrderPrinter;
    frmWorkOrderDEF.BarCodePrinter := Self.FBarCodePrinter;
    frmWorkOrderDEF.UserID := gasBinder.UserID;
    frmWorkorderDEF.FromProdSchedule := aFromProdSchedule;
    frmWorkorderDEF.FromCustomSales := aFromCustomSales;
    frmWorkOrderDEf.ShowModal;
  finally
    frmWorkOrderDEF.Release;
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmJobWOList.SetBarCodePrinter(const Value: String);
begin
  FBarCodePrinter := Value;
end;

procedure TfrmJobWOList.SetJobNum(const Value: integer);
begin
  FJobNum := Value;
end;

procedure TfrmJobWOList.SetWorkOrderPrinter(const Value: String);
begin
  FWorkOrderPrinter := Value;
end;

procedure TfrmJobWOList.tvWOsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobWOList.tvWOsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sWOID, sJobID: String;
begin
  Screen.Cursor := crSQLWait;
  iRecordID := tvWOs.Controller.SelectedRecords[0].RecordIndex;
  sWOID := tvWOs.DataController.GetValue(iRecordID, tvWOsID.Index);
  sJobID := tvWOs.DataController.GetValue(iRecordID, tvWOswoJobID.Index);

  GetWorkOrderDEF(StrToIntDef(sWOID,0),StrToIntDef(sJobID,0),FFromProdSchedule,FFromCustomSales);
  Screen.Cursor := crDefault;
  Close;
end;

procedure TfrmJobWOList.tvWOsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmJobWOList.tvWOsErrorDocLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText <> NULL then AText := ExtractFilename(AText);
end;

procedure TfrmJobWOList.btnNewWOClick(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  GetWorkOrderDEF(-1, -1, FFromProdSchedule,FFromCustomSales);
  Screen.Cursor := crDefault;
  Close;
end;

procedure TfrmJobWOList.btnPrintClick(Sender: TObject);
begin
  dxComponentPrinter1.Print(True, nil, nil);
end;

end.
