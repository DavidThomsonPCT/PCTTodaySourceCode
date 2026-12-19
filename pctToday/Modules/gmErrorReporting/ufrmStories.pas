(******************************************************************************
* upctSecureGridForm: gasBinder enabled TForm.
* a pctsecure form w default grid / toolbar
* 6/28/05: Created by Dennis Dean 1998..2009
* NOTES:
*
******************************************************************************)
unit ufrmStories;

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
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxDBLookupComboBox, cxCurrencyEdit,
  cxMemo, cxGridExportLink, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxCalendar, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxDBEditorLnks,
  dxPSTextLnk, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxBarBuiltInMenu, Vcl.AppEvnts;

type
  TfrmStories = class(TPCTSecureForm)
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
    gvErrorList: TcxGridDBTableView;
    gvErrorListErrorID: TcxGridDBColumn;
    gvErrorListJobnum: TcxGridDBColumn;
    gvErrorListPart: TcxGridDBColumn;
    gvErrorListWonum: TcxGridDBColumn;
    gvErrorListMainDept: TcxGridDBColumn;
    gvErrorListMainItem: TcxGridDBColumn;
    gvErrorListSpecificItem: TcxGridDBColumn;
    gvErrorListMainError: TcxGridDBColumn;
    gvErrorListErrorCost: TcxGridDBColumn;
    gvErrorListErrorComments: TcxGridDBColumn;
    gvErrorListActionTaken: TcxGridDBColumn;
    gvErrorListTheStoryComments: TcxGridDBColumn;
    gvErrorListSubDept: TcxGridDBColumn;
    gvErrorListCauseOfError: TcxGridDBColumn;
    gvErrorListIndividualSuggestion: TcxGridDBColumn;
    gvErrorListTeamSuggestion: TcxGridDBColumn;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    gvErrorListEmployeeID: TcxGridDBColumn;
    gvErrorListwoRegion: TcxGridDBColumn;
    gvErrorListDateErrorOccurred: TcxGridDBColumn;
    gvErrorListIndivInformedDate: TcxGridDBColumn;
    ToolButton1: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvErrorListEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvErrorListCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvErrorListDblClick(Sender: TObject);
    procedure btnHelpClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sDeptID, sDeptDesc, sSubDeptID, sSubDeptDesc,sCauseID: String;
    sJobNum, sPart, sWoNum, sWoRegion, sErrorID : String;    // key fields
  end;

var
  frmStories: TfrmStories;

implementation

uses
  uGridOperations, udmErrors, ufrmAbout, uVersioning, ufrmErrorDataEntry1,
  ufrmJobErrorsList, ugasBinder, ufrmCommonCauseDataEntry;

{$R *.dfm}

// create form
procedure TfrmStories.FormCreate(Sender: TObject);
begin
  FormRev := '1.1f';
  inherited;

  WindowState := wsMaximized;
//  jvGradient1.Visible := True;
end;

// show form
procedure TfrmStories.FormShow(Sender: TObject);
var sSql: String;
       I: Integer;
begin
  inherited;

  // open lookup tables
  with dmErrors do begin
    qrySpecificItem.Open;
    qryEmployees.Open;
  end;

  // get the data hard filter for sub department
  with dmErrors do begin
    qryCauseErrList.sql.Clear;
    sSql := 'SELECT ErrorID,Jobnum,Part,woNum,MainDept,SubDept,MainItem, ';
    sSql := sSql + 'SpecificItem,MainError,ErrorCost,ErrorComments,ActionTaken,TheStoryComments, CauseOfError, ';
    sSql := sSql + 'IndividualSuggestion, TeamSuggestion, EmployeeID, woRegion, DateErrorOccurred, IndividualInformDate ';
    sSql := sSql + 'FROM companyErrorsView ';
    sSql := sSql + 'WHERE (ReviewCompleteDate IS NOT NULL) '; //AND (AwarnessCompleteDate IS NULL) ';  BR:9/3/09
    sSql := sSql + 'AND (CloseDate IS NULL) AND (DeleteDate IS NULL)';
    sSql := sSql + 'AND (SubDept=''' + sSubDeptID + ''')';
    qryCauseErrList.sql.Add(sSql);
    qryCauseErrList.Open;
  end;

  // add soft filter for subdept
  with gvErrorList.DataController.Filter do begin
      BeginUpdate;
      try
        Active := False;
        Root.Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(gvErrorListCauseOfError, foEqual, sCauseID, frmCommonCauseDataEntry.edCauseTitle.Text);
      finally
        Active := True;
        EndUpdate;
      end;
  end;
  I := dmErrors.qryCauseErrList.RecordCount;

  // store grid configs
  if btnReset.StoredLocation = soRegistry then
    for I := 0 to cxGrid.ViewCount - 1 do
      SaveGridToRegistry(TcxCustomGridTableView(cxGrid.Views[I]));

  Self.Caption := 'Building Awareness for Cause ''' + frmCommonCauseDataEntry.edCauseTitle.Text +''' in '+ sSubDeptDesc + ' Sub-Dept.';
  pctSecurePrinterLink1.ReportTitle.Text := Self.Caption;
  Level1.GridView := gvErrorList;
  Level1.Visible  := True;
  gvErrorListJobnum.Visible    := False;
  gvErrorListErrorcost.Visible := True;
  Screen.Cursor := crArrow;


//  // show export button
//  if (gasBinder.UserID <> 'Paul') and (gasBinder.UserID <> 'Bianca') and (gasBinder.userID <> 'Dennis') then
//    btnExport.Visible := False;
//
end;

// close form
procedure TfrmStories.btnExportClick(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crSQLWait;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, cxGrid, False, True, True, 'xls');
  end;
    Screen.Cursor := crArrow;
end;

procedure TfrmStories.btnHelpClick(Sender: TObject);
begin
  inherited;
  WinExec(PAnsiChar('gmHelpSystem.exe Key=pctToday User='+ gasBinder.UserID), SW_SHOW);
end;

procedure TfrmStories.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmStories.gvErrorListCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmStories.gvErrorListDblClick(Sender: TObject);
var vRecIdx, vErrorNo: Variant; sPart, sJobNum, sErrorID : String;
begin
  inherited;
  if gvErrorList.Controller.SelectedRecordCount < 1 then begin
    MessageDlg('Please select a record to edit', mtError, [mbOK], 0);
    Abort;
  end;
  Screen.Cursor       := crSQLWait;   // cursor wait
  frmErrorDataEntry1  := TfrmErrorDataEntry1.Create(Self);

  with frmErrorDataEntry1 do begin
    sDataEntryMode := 'EDIT';
    sJobnum  := TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['Jobnum'];
    sPart    := TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['Part'];
    sErrorID := TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['ErrorID'];
    sWONum   := TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['WONum'];
    sCaller  := 'COMMONCAUSES';  // define the calling form
    sDataEntryMode := 'EDIT';
    Screen.Cursor := crArrow;
    ShowModal;
  end;
  FreeAndNil(frmErrorDataEntry1);
//  gvErrorList.DataController.RefreshExternalData;
//
//  sJobNum := TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['Jobnum'];
//  sPart   := TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['Part'];
//  sErrorID:= TcxGridDBTableView(Self.level1.GridView).DataController.dataset.FieldValues['ErrorID'];
  
end;

procedure TfrmStories.gvErrorListEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmStories.mitmAboutClick(Sender: TObject);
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
