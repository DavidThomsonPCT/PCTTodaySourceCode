unit ufrmFollowUpPurpose;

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
  TfrmFollowUpPurpose = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvPurpose: TcxGridDBTableView;
    lvPurpose: TcxGridLevel;
    grdPurpose: TcxGrid;
    qryPurpose: TADODataSet;
    dsPurpose: TDataSource;
    tvPurposePurposeID: TcxGridDBColumn;
    tvPurposeDescription: TcxGridDBColumn;
    tvPurposeRequirement: TcxGridDBColumn;
    tvPurposeUsed: TcxGridDBColumn;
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
    tvPurposeClosedBy: TcxGridDBColumn;
    tvPurposeClosedDate: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TLabel;
    tvPurposeClosedReason: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPurposeDblClick(Sender: TObject);
    procedure tvPurposeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPurposeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);

  private
    { Private declarations }
    DateBeginning, DateEnding: TDateTime;
    procedure GetPurposeData;
  public
    { Public declarations }
  end;

var
  frmFollowUpPurpose: TfrmFollowUpPurpose;

implementation

uses uGasBinder, udmFollowUpPurpose, ufrmFollowUpPurposeDEF,
    uGridOperations, ufrmDateRangeDlg;

{$R *.dfm}

procedure TfrmFollowUpPurpose.btnDateRangeClick(Sender: TObject);
var
  frmDateRangeDlg : TfrmDateRangeDlg;
begin
  inherited;
  DateEnding := Date;
  DateBeginning := DateEnding - 365;
  frmDateRangeDlg := TfrmDateRangeDlg.Create(Self);
  try
    frmDateRangeDlg.Top:= btnDateRange.Top + 20;
    frmDateRangeDlg.Left:= btnDateRange.Left + btnDateRange.Width;
    frmDateRangeDlg.StartDate := DateBeginning;
    frmDateRangeDlg.EndDate := DateEnding;

    if frmDateRangeDlg.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRangeDlg.StartDate;
      DateEnding    := frmDateRangeDlg.EndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmDateRangeDlg.Release;
    GetPurposeData;
  end;
end;

procedure TfrmFollowUpPurpose.btnNewClick(Sender: TObject);
var
  frmFollowUpPurposeDEF : TfrmFollowUpPurposeDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmFollowUpPurposeDEF := TfrmFollowUpPurposeDEF.Create(self);
  try
    frmFollowUpPurposeDEF.ID := 0;
    frmFollowUpPurposeDEF.UserID := gasBinder.UserID;
    frmFollowUpPurposeDEF.ShowModal;
  finally
    frmFollowUpPurposeDEF.Release;
    GetPurposeData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmFollowUpPurpose.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmFollowUpPurpose.FormShow(Sender: TObject);
begin
  inherited;

  DateEnding := Date;
  DateBeginning := DateEnding - 365;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);

  tvPurpose.DataController.Filter.BeginUpdate;
  try
    tvPurpose.DataController.Filter.Root.Clear;
    tvPurpose.DataController.Filter.Root.AddItem(tvPurposeClosedDate, foLike, '', 'blank');
  finally
    tvPurpose.DataController.Filter.Active := True;
    tvPurpose.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvPurpose);
  GetPurposeData;
end;

procedure TfrmFollowUpPurpose.GetPurposeData;
begin
  qryPurpose.Close;
  qryPurpose.Parameters.ParamByName('StartDate').Value := DateBeginning;
  qryPurpose.Parameters.ParamByName('EndDate').Value := DateEnding;
  qryPurpose.Open;
end;

procedure TfrmFollowUpPurpose.tvPurposeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmFollowUpPurpose.tvPurposeDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmFollowUpPurposeDEF : TfrmFollowUpPurposeDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvPurpose.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPurpose.DataController.GetValue(iRecordID, tvPurposePurposeID.Index));

  frmFollowUpPurposeDEF := TfrmFollowUpPurposeDEF.Create(self);
  try
    frmFollowUpPurposeDEF.ID := StrToIntDef(sID,0);
    frmFollowUpPurposeDEF.UserID := gasBinder.UserID;
    frmFollowUpPurposeDEF.ShowModal;
  finally
    frmFollowUpPurposeDEF.Release;
    GetPurposeData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmFollowUpPurpose.tvPurposeEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


