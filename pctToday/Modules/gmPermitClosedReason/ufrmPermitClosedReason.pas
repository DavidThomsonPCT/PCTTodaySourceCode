unit ufrmPermitClosedReason;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls;

type
  TfrmPermitClosedReason = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvClosedReason: TcxGridDBTableView;
    lvClosedReason: TcxGridLevel;
    grdClosedReason: TcxGrid;
    qryClosedReason: TADODataSet;
    dsClosedReason: TDataSource;
    tvClosedReasonPermitClosedReasonID: TcxGridDBColumn;
    tvClosedReasonDescription: TcxGridDBColumn;
    tvClosedReasonRequirement: TcxGridDBColumn;
    tvClosedReasonUsed: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    tvClosedReasonClosedBy: TcxGridDBColumn;
    tvClosedReasonClosedDate: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TLabel;
    tvClosedReasonCommentRequirement: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvClosedReasonDblClick(Sender: TObject);
    procedure tvClosedReasonEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvClosedReasonCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);

  private
    { Private declarations }
    DateBeginning, DateEnding: TDateTime;
    procedure GetClosedReasonData;
  public
    { Public declarations }
  end;

var
  frmPermitClosedReason: TfrmPermitClosedReason;

implementation

uses uGasBinder, udmPermitClosedReason, ufrmPermitClosedReasonDEF,
    uGridOperations, ufrmPermitsDateRange;

{$R *.dfm}

procedure TfrmPermitClosedReason.btnDateRangeClick(Sender: TObject);
var
  frmPermitsDateRange : TfrmPermitsDateRange;
begin
  inherited;
  DateEnding := Date;
  DateBeginning := DateEnding - 365;
  frmPermitsDateRange := TfrmPermitsDateRange.Create(Self);
  try
    frmPermitsDateRange.Top:= btnDateRange.Top + 20;
    frmPermitsDateRange.Left:= btnDateRange.Left + btnDateRange.Width;
    frmPermitsDateRange.StartDate := DateBeginning;
    frmPermitsDateRange.EndDate := DateEnding;

    if frmPermitsDateRange.ShowModal = mrOK then
    begin
      DateBeginning := frmPermitsDateRange.StartDate;
      DateEnding    := frmPermitsDateRange.EndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmPermitsDateRange.Release;
    GetClosedReasonData;
  end;
end;

procedure TfrmPermitClosedReason.btnNewClick(Sender: TObject);
var
  frmPermitClosedReasonDEF : TfrmPermitClosedReasonDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmPermitClosedReasonDEF := TfrmPermitClosedReasonDEF.Create(self);
  try
    frmPermitClosedReasonDEF.ID := 0;
    frmPermitClosedReasonDEF.UserID := gasBinder.UserID;
    frmPermitClosedReasonDEF.ShowModal;
  finally
    frmPermitClosedReasonDEF.Release;
    GetClosedReasonData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPermitClosedReason.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmPermitClosedReason.FormShow(Sender: TObject);
begin
  inherited;

  DateEnding := Date;
  DateBeginning := DateEnding - 365;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);

  tvClosedReason.DataController.Filter.BeginUpdate;
  try
    tvClosedReason.DataController.Filter.Root.Clear;
    tvClosedReason.DataController.Filter.Root.AddItem(tvClosedReasonClosedDate, foLike, '', 'blank');
  finally
    tvClosedReason.DataController.Filter.Active := True;
    tvClosedReason.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvClosedReason);
  GetClosedReasonData;
end;

procedure TfrmPermitClosedReason.GetClosedReasonData;
begin
  qryClosedReason.Close;
  qryClosedReason.Parameters.ParamByName('StartDate').Value := DateBeginning;
  qryClosedReason.Parameters.ParamByName('EndDate').Value := DateEnding;
  qryClosedReason.Open;
end;

procedure TfrmPermitClosedReason.tvClosedReasonCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPermitClosedReason.tvClosedReasonDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmPermitClosedReasonDEF : TfrmPermitClosedReasonDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvClosedReason.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvClosedReason.DataController.GetValue(iRecordID, tvClosedReasonPermitClosedReasonID.Index));

  frmPermitClosedReasonDEF := TfrmPermitClosedReasonDEF.Create(self);
  try
    frmPermitClosedReasonDEF.ID := StrToIntDef(sID,0);
    frmPermitClosedReasonDEF.UserID := gasBinder.UserID;
    frmPermitClosedReasonDEF.ShowModal;
  finally
    frmPermitClosedReasonDEF.Release;
    GetClosedReasonData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPermitClosedReason.tvClosedReasonEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

