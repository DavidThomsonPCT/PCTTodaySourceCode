(******************************************************************************
* upctSecureGridForm: gasBinder enabled TForm.
* a pctsecure form w default grid / toolbar
* 6/28/05: Created by Dennis Dean 1998..2009
* NOTES:
*
******************************************************************************)
unit ufrmSuggestedSolutions;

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
  cxGridTableView, cxGridDBTableView, cxTextEdit, cxDBLookupComboBox,
  cxCalendar, cxMemo, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxDBEditorLnks,
  dxPSTextLnk, dxScrollbarAnnotations;

type
  TfrmSuggestedSolutions = class(TPCTSecureForm)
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
    PCTSecurePrinter: TdxComponentPrinter;
    PCTSecurePrinterLink1: TdxGridReportLink;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    cxGrid1: TcxGrid;
    gvSuggSolutions: TcxGridDBTableView;
    gvSuggSolutionsSuggestionID: TcxGridDBColumn;
    gvSuggSolutionsErrorID: TcxGridDBColumn;
    gvSuggSolutionsMainDept: TcxGridDBColumn;
    gvSuggSolutionsSubDept: TcxGridDBColumn;
    gvSuggSolutionsDateSuggested: TcxGridDBColumn;
    gvSuggSolutionsSuggestedBy: TcxGridDBColumn;
    gvSuggSolutionsMainItem: TcxGridDBColumn;
    gvSuggSolutionsSpecificItem: TcxGridDBColumn;
    gvSuggSolutionsErrorComments: TcxGridDBColumn;
    gvSuggSolutionsActionTaken: TcxGridDBColumn;
    gvSuggSolutionsTheStoryComments: TcxGridDBColumn;
    gvSuggSolutionsSolutionComments: TcxGridDBColumn;
    gvSuggSolutionsLastChangeBy: TcxGridDBColumn;
    gvSuggSolutionsLastChangeDate: TcxGridDBColumn;
    gvSuggSolutionsCauseOfError: TcxGridDBColumn;
    Level1: TcxGridLevel;
    PCTSecurePrinterLink2: TdxCompositionReportLink;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure gvSuggSolutionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvSuggSolutionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnHelpClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sDeptID, sDeptDesc, sSubDeptID, sSubDeptDesc: String;
  end;

var
  frmSuggestedSolutions: TfrmSuggestedSolutions;

implementation

uses uGridOperations, udmErrors, ufrmAbout, uVersioning, ugasBinder;

{$R *.dfm}

// create form
procedure TfrmSuggestedSolutions.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;

  WindowState := wsMaximized;
end;

// show form
procedure TfrmSuggestedSolutions.FormShow(Sender: TObject);
var
  sSql: String;
  I: Integer;
begin
  inherited;

  // get the data, hard filter for Department
  with dmErrors.qryCauseSugSol do begin
    sql.Clear;
    sql.add('select * from ErrorSuggSolutionsView where MainDept=' + sDeptID); // + ' AND SolutionsAcceptedDate IS NOT NULL');
    Open;
  end;

  // add soft filter for subdept
  with gvSuggSolutions.DataController.Filter do begin
    BeginUpdate;
    try
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvSuggSolutionsSubDept, foEqual, sSubDeptID, sSubDeptDesc);
    finally
      Active := True;
      EndUpdate;
    end;
  end;

  // store grid configs
  if btnReset.StoredLocation = soRegistry then
    for I := 0 to cxGrid1.ViewCount - 1 do
      SaveGridToRegistry(TcxCustomGridTableView(cxGrid1.Views[I]));

  Self.Caption := 'Suggested Solutions for ' + sDeptDesc + ' (Stage 4 Complete)';
  pctSecurePrinterLink1.ReportTitle.Text := Self.Caption;

  // set visible components
  cxGrid1.Visible := True;
  Level1.Visible := True;
  gvSuggSolutionsSuggestionID.Visible := False;
  gvSuggSolutionsErrorID.Visible  := True;
  gvSuggSolutionsMainDept.Visible := False;
  gvSuggSolutionsSubDept.Visible  := True;
  gvSuggSolutionsMainItem.Visible := False;
  gvSuggSolutionsSpecificItem.Visible  := False;
  gvSuggSolutionsErrorComments.Visible := True;
  gvSuggSolutionsActionTaken.Visible   := True;
  gvSuggSolutionsTheStoryComments.Visible := True;
  gvSuggSolutionsSolutionComments.Visible := True;
  gvSuggSolutionsDateSuggested.Visible  := False;
  gvSuggSolutionsSuggestedBy.Visible    := False;
  gvSuggSolutionsCauseOfError.Visible   := True;
  gvSuggSolutionsLastChangeBy.Visible   := False;
  gvSuggSolutionsLastChangeDate.Visible := False;
end;


// show filtered column headers in sky blue
procedure TfrmSuggestedSolutions.gvSuggSolutionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// no grid edits allowed
procedure TfrmSuggestedSolutions.gvSuggSolutionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

// close form
procedure TfrmSuggestedSolutions.btnHelpClick(Sender: TObject);
begin
  inherited;
  WinExec(PAnsiChar('gmHelpSystem.exe Key=pctToday User='+ gasBinder.UserID), SW_SHOW);
end;

procedure TfrmSuggestedSolutions.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

// show about
procedure TfrmSuggestedSolutions.mitmAboutClick(Sender: TObject);
begin
  inherited;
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
