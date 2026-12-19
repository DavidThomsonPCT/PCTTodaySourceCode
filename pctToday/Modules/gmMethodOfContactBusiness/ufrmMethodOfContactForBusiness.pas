unit ufrmMethodOfContactForBusiness;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, dxPScxDBEditorLnks;

type
  TfrmMethodOfContactForBusiness = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvMethod: TcxGridDBTableView;
    lvMethod: TcxGridLevel;
    grdMethod: TcxGrid;
    qryMethod: TADODataSet;
    dsMethod: TDataSource;
    tvMethodID: TcxGridDBColumn;
    tvMethodDescription: TcxGridDBColumn;
    tvMethodRequirement: TcxGridDBColumn;
    tvMethodUsedInBusiness: TcxGridDBColumn;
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
    tvMethodClosedBy: TcxGridDBColumn;
    tvMethodClosedDate: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TLabel;
    tvMethodClosedReason: TcxGridDBColumn;
    tvMethodSortOrder: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvMethodDblClick(Sender: TObject);
    procedure tvMethodEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMethodCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);

  private
    { Private declarations }
    DateBeginning, DateEnding: TDateTime;
    procedure GetPFLData;
  public
    { Public declarations }
  end;

var
  frmMethodOfContactForBusiness: TfrmMethodOfContactForBusiness;

implementation

uses uGasBinder, udmMethodOfContactForBusiness, ufrmMethodOfContactForBusinessDEF,
    uGridOperations, ufrmDateRangeDlg;

{$R *.dfm}

procedure TfrmMethodOfContactForBusiness.btnDateRangeClick(Sender: TObject);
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
    GetPFLData;
  end;
end;

procedure TfrmMethodOfContactForBusiness.btnNewClick(Sender: TObject);
var
  frmMethodOfContactForBusinessDEF : TfrmMethodOfContactForBusinessDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmMethodOfContactForBusinessDEF := TfrmMethodOfContactForBusinessDEF.Create(self);
  try
    frmMethodOfContactForBusinessDEF.ID := 0;
    frmMethodOfContactForBusinessDEF.UserID := gasBinder.UserID;
    frmMethodOfContactForBusinessDEF.ShowModal;
  finally
    frmMethodOfContactForBusinessDEF.Release;
    GetPFLData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMethodOfContactForBusiness.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
end;

procedure TfrmMethodOfContactForBusiness.FormShow(Sender: TObject);
begin
  inherited;

  DateEnding := Date;
  DateBeginning := DateEnding - 365;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);

  tvMethod.DataController.Filter.BeginUpdate;
  try
    tvMethod.DataController.Filter.Root.Clear;
    tvMethod.DataController.Filter.Root.AddItem(tvMethodClosedDate, foLike, '', 'blank');
  finally
    tvMethod.DataController.Filter.Active := True;
    tvMethod.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvMethod);
  GetPFLData;
end;

procedure TfrmMethodOfContactForBusiness.GetPFLData;
begin
  qryMethod.Close;
  qryMethod.Parameters.ParamByName('StartDate').Value := DateBeginning;
  qryMethod.Parameters.ParamByName('EndDate').Value := DateEnding;
  qryMethod.Open;
end;

procedure TfrmMethodOfContactForBusiness.tvMethodCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMethodOfContactForBusiness.tvMethodDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmMethodOfContactForBusinessDEF : TfrmMethodOfContactForBusinessDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvMethod.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvMethod.DataController.GetValue(iRecordID, tvMethodID.Index));

  frmMethodOfContactForBusinessDEF := TfrmMethodOfContactForBusinessDEF.Create(self);
  try
    frmMethodOfContactForBusinessDEF.ID := StrToIntDef(sID,0);
    frmMethodOfContactForBusinessDEF.UserID := gasBinder.UserID;
    frmMethodOfContactForBusinessDEF.ShowModal;
  finally
    frmMethodOfContactForBusinessDEF.Release;
    GetPFLData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMethodOfContactForBusiness.tvMethodEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


