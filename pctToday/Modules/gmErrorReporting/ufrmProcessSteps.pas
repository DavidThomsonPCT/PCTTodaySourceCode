(******************************************************************************
* upctSecureGridForm: gasBinder enabled TForm.
* a pctsecure form w default grid / toolbar
* 6/28/05: Created by Dennis Dean 1998..2009
* NOTES:
*
******************************************************************************)
unit ufrmProcessSteps;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ImgList, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxStyles, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxClasses,
  cxGridLevel, cxControls, cxGrid, cxGridCustomTableView, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxSkinsCore, dxSkinscxPCPainter,
  ExtCtrls, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridCustomView,
  cxGridTableView, cxGridDBTableView, cxDBLookupComboBox, cxCalendar,
  cxTextEdit, cxMemo, cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPScxDBEditorLnks,
  dxPSTextLnk;

type
  TfrmProcessSteps = class(TPCTSecureForm)
    tlbrButtons: TToolBar;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    Level1: TcxGridLevel;
    cxGrid: TcxGrid;
    PCTSecurePrinter: TdxComponentPrinter;
    PCTSecurePrinterLink1: TdxGridReportLink;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    gvProcessSteps: TcxGridDBTableView;
    gvProcessStepsID: TcxGridDBColumn;
    gvProcessStepsMainDept: TcxGridDBColumn;
    gvProcessStepsSubDept: TcxGridDBColumn;
    gvProcessStepsProcessStep: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure gvProcessStepsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure mitmAboutClick(Sender: TObject);
    procedure btnHelpClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvProcessStepsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProcessSteps: TfrmProcessSteps;

implementation

uses uGridOperations, udmErrors, ufrmAbout, uVersioning, ugasBinder;

{$R *.dfm}

procedure TfrmProcessSteps.btnHelpClick(Sender: TObject);
begin
  inherited;
  WinExec(PAnsiChar('gmHelpSystem.exe Key=pctToday User='+ gasBinder.UserID), SW_SHOW);
end;

procedure TfrmProcessSteps.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FormRev := '1.2a';
  inherited;


end;

procedure TfrmProcessSteps.FormShow(Sender: TObject);
begin
  inherited;
  tlbrButtons.SetFocus;

  with dmErrors.qryErrorPolicy do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ErrorsProcessSteps ORDER BY MainDept, SubDept, ProcessStep');
    Open;
  end;
  
end;

procedure TfrmProcessSteps.gvProcessStepsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProcessSteps.gvProcessStepsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvProcessSteps.Controller.FocusedRowIndex = -1) then AAllow := True else AAllow := False;
end;

procedure TfrmProcessSteps.mitmAboutClick(Sender: TObject);
begin
  inherited;
  // show about box
  frmAbout := TfrmAbout.Create(Self);
  with frmAbout do begin
    frmAbout.lblApplicationName.Caption := 'Common Causes Module';
    frmabout.lblVersion.Caption := ExtractExeVersion;
    with memAppDescription.Lines do begin
      Clear;
    end;
    ShowModal;
  end;
  FreeAndNil(frmAbout);
end;

end.
