(******************************************************************************
* upctSecureGridForm: gasBinder enabled TForm.
* a pctsecure form w default grid / toolbar
* 6/28/05: Created by Dennis Dean 1998..2009
* NOTES:
*
******************************************************************************)
unit ufrmErrorPolicies;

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
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmErrorPolicies = class(TPCTSecureForm)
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
    gvPolicy: TcxGridDBTableView;
    gvPolicyPolicyID: TcxGridDBColumn;
    gvPolicyTitle: TcxGridDBColumn;
    gvPolicyDefinition: TcxGridDBColumn;
    gvPolicyLinkToFile: TcxGridDBColumn;
    gvPolicyDeptID: TcxGridDBColumn;
    gvPolicySubDeptID: TcxGridDBColumn;
    gvPolicyDateImplemented: TcxGridDBColumn;
    gvPolicyDateSuspended: TcxGridDBColumn;
    gvPolicyDateCreated: TcxGridDBColumn;
    gvPolicyCreatedBy: TcxGridDBColumn;
    btnHelp: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure gvPolicyCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvPolicyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure mitmAboutClick(Sender: TObject);
    procedure btnHelpClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmErrorPolicies: TfrmErrorPolicies;

implementation

uses uGridOperations, udmErrors, ufrmAbout, uVersioning, ugasBinder;

{$R *.dfm}

procedure TfrmErrorPolicies.btnHelpClick(Sender: TObject);
begin
  inherited;
  WinExec(PAnsiChar('gmHelpSystem.exe Key=pctToday User='+ gasBinder.UserID), SW_SHOW);
end;

procedure TfrmErrorPolicies.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FormRev := '1.0';
  inherited;
  if btnReset.StoredLocation = soRegistry then
    for I := 0 to cxGrid.ViewCount - 1 do
      SaveGridToRegistry(TcxCustomGridTableView(cxGrid.Views[I]));

  WindowState := wsMaximized;    
end;

procedure TfrmErrorPolicies.gvPolicyCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmErrorPolicies.gvPolicyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmErrorPolicies.mitmAboutClick(Sender: TObject);
begin
  inherited;
  // show about box
  frmAbout := TfrmAbout.Create(Self);
  with frmAbout do begin
    frmAbout.lblApplicationName.Caption := 'Common Causes Module';
    frmabout.lblVersion.Caption := ExtractExeVersion;
    with memAppDescription.Lines do begin
      Clear;
      Add('This Module provides information and maintenance on common causes for company errors.');
      Add('With this tool you can edit and view the causes and their metrics.  Error lists, ');
      Add('Stories, Suggested Solutions and Policy/Procedure changes are also available to.');
      Add('assist in the reduction of company errors.');
    end;
    ShowModal;
  end;
  FreeAndNil(frmAbout);
end;

end.
