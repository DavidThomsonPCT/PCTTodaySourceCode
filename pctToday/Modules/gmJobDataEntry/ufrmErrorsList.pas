unit ufrmErrorsList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
   cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxContainer, cxGroupBox, ToolWin,
  cxLabel, cxTextEdit, cxCurrencyEdit, cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore,
  dxPSContainerLnk, cxDropDownEdit, cxDBLookupComboBox, ADODB, cxMemo,
  cxHyperLinkEdit, DateUtils, cxLookAndFeelPainters, cxCheckBox,
  PCTExpandAll, PCTCollapseAll, PCTPrint, dxPScxCommon, cxLookAndFeels,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmErrorsList = class(TPCTSecureForm)
    tbButtons: TToolBar;
    gbJobInfo: TcxGroupBox;
    gbErrorInfo: TcxGroupBox;
    gvWOErrors: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    lblContractor: TcxLabel;
    lblSalesRep: TcxLabel;
    edContractor: TcxTextEdit;
    edOwner: TcxTextEdit;
    gvWOErrorsID: TcxGridDBColumn;
    gvWOErrorswonum: TcxGridDBColumn;
    gvWOErrorsMainDept: TcxGridDBColumn;
    gvWOErrorsMainItem: TcxGridDBColumn;
    gvWOErrorsSpecificItem: TcxGridDBColumn;
    gvWOErrorsMainError: TcxGridDBColumn;
    gvWOErrorsErrorCost: TcxGridDBColumn;
    gvWOErrorsErrorComments: TcxGridDBColumn;
    gvWOErrorsLoginDate: TcxGridDBColumn;
    gvWOErrorsLoginBy: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    popGrdWoErrorsPopUp: TcxGridPopupMenu;
    gvWOErrorsLastChangeDate: TcxGridDBColumn;
    gvWOErrorsjobnum: TcxGridDBColumn;
    gvWOErrorsPart: TcxGridDBColumn;
    gvWOErrorsContractor: TcxGridDBColumn;
    gvWOErrorsSales_Initial: TcxGridDBColumn;
    gvWOErrorsRptdByDept: TcxGridDBColumn;
    gvWOErrorsJob_Location: TcxGridDBColumn;
    gvWOErrorsJob_Name: TcxGridDBColumn;
    gvWOErrorsRptdBySubDept: TcxGridDBColumn;
    gvWOErrorsErrorDocLink: TcxGridDBColumn;
    gvWOErrorsWorkorderDocLink: TcxGridDBColumn;
    gvWOErrorsGreenFolderDocLink: TcxGridDBColumn;
    gvWOErrorsReviewCompleteDate: TcxGridDBColumn;
    gvWOErrorsErrorEntryCompleteDate: TcxGridDBColumn;
    gvWOErrorsSubDept: TcxGridDBColumn;
    gvWOErrorsDeptComments: TcxGridDBColumn;
    gvWOErrorsLastChangeBy: TcxGridDBColumn;
    gvWOErrorsJobsDocLink: TcxGridDBColumn;
    gvWOErrorsCommonCause: TcxGridDBColumn;
    gvWOErrorsRoomNum: TcxGridDBColumn;
    gvWOErrorsCabinetNum: TcxGridDBColumn;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    ToolButton1: TToolButton;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvWOErrorsSpecificError: TcxGridDBColumn;
    gvWOErrorsQuantity: TcxGridDBColumn;
    gvWOErrorsUnitOfMeasure: TcxGridDBColumn;
    gvWOErrorsActionTaken: TcxGridDBColumn;
    gvWOErrorspcJobDataID: TcxGridDBColumn;
    gvWOErrorswologgedin: TcxGridDBColumn;
    gvWOErrorsRootCauseComments: TcxGridDBColumn;
    gvWOErrorsErrorEntryCompletedBy: TcxGridDBColumn;
    gvWOErrorsSubDeptCompleteDate: TcxGridDBColumn;
    gvWOErrorsReviewCompletedBy: TcxGridDBColumn;
    gvWOErrorsErrorCompleteDate: TcxGridDBColumn;
    gvWOErrorsErrorCompletedBy: TcxGridDBColumn;
    gvWOErrorsErrorCompleted: TcxGridDBColumn;
    gvWOErrorsTheStoryComments: TcxGridDBColumn;
    gvWOErrorsSolutionsAcceptedBy: TcxGridDBColumn;
    gvWOErrorsSolutionsAcceptedDate: TcxGridDBColumn;
    gvWOErrorsDateErrorOccurred: TcxGridDBColumn;
    gvWOErrorsPolicyChangeID: TcxGridDBColumn;
    gvWOErrorsIndividualSuggestion: TcxGridDBColumn;
    gvWOErrorsTeamSuggestion: TcxGridDBColumn;
    gvWOErrorsIndividualInformDate: TcxGridDBColumn;
    gvWOErrorsTeamInformDate: TcxGridDBColumn;
    gvWOErrorsAwarenessCompleteby: TcxGridDBColumn;
    gvWOErrorsAwarnessCompleteDate: TcxGridDBColumn;
    gvWOErrorsDeleteDate: TcxGridDBColumn;
    gvWOErrorsDeletedBy: TcxGridDBColumn;
    gvWOErrorsDeleteComments: TcxGridDBColumn;
    gvWOErrorswoRegion: TcxGridDBColumn;
    gvWOErrorsShopIncomplete: TcxGridDBColumn;
    gvWOErrorsShippedIncomplete: TcxGridDBColumn;
    gvWOErrorsCloseDate: TcxGridDBColumn;
    gvWOErrorsCloseBy: TcxGridDBColumn;
    gvWOErrorsCloseComments: TcxGridDBColumn;
    gvWOErrorsVendorName: TcxGridDBColumn;
    gvWOErrorsVendorCommonCause: TcxGridDBColumn;
    gvWOErrorsIdentByEmployee: TcxGridDBColumn;
    gvWOErrorsIDByEmployeePosition: TcxGridDBColumn;
    gvWOErrorsEmployeeID: TcxGridDBColumn;
    gvWOErrorsEmployeePositionID: TcxGridDBColumn;
    gvWOErrorsDepartment: TcxGridDBColumn;
    gvWOErrorsTaskName: TcxGridDBColumn;
    gvWOErrorsFinalized_Sales: TcxGridDBColumn;
    gvWOErrorsFinalized_Sales_Amount: TcxGridDBColumn;
    gvWOErrorsShipped: TcxGridDBColumn;
    gvWOErrorsMfg_Start: TcxGridDBColumn;
    gvWOErrorsOwner: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvWOErrorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvWOErrorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvWOErrorsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvWOErrorsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvWOErrorsWorkorderDocLinkPropertiesStartClick(Sender: TObject);
    procedure gvWOErrorsGreenFolderDocLinkPropertiesStartClick(Sender: TObject);
    procedure gvWOErrorsErrorDocLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    function VarNullToString(varValue: Variant):String;
    procedure OpenCustomDataSet;
  private
    { Private declarations }
    procedure OpenDataSet;

  public
    { Public declarations }
    sJobNum, sPart, sWoNum, sWoRegion, sErrorID, sJobOwner,   // key fields
    sContractor, sSalesRep, sJobLocation, sJobName, // display on screen
    spcJobDataID, sCaller : String;             // calling form
  end;

var
  frmErrorsList: TfrmErrorsList;


implementation
uses
  ugasBinder, pctUserClass, ufrmAbout, uVersioning, uAssocExec, udmJobDataEntry,
  ufrmJobDataEntry;

{$R *.dfm}

// create form
procedure TfrmErrorsList.FormCreate(Sender: TObject);
begin
  FormRev := '3.1c';
  inherited;

end;

// show form
procedure TfrmErrorsList.FormShow(Sender: TObject);
//var sSql: String;
begin
  inherited;

  if sCaller = 'Production' then OpenDataSet;
  if sCaller = 'Custom' then OpenCustomDataSet;


  if sCaller = 'Production' then Self.Caption := 'Company Errors for Project ' + sJobOwner else Self.Caption := 'Company Errors for Contractor ' + sContractor;
  dxComponentPrinter1.PrintTitle := 'Company Errors for Project ' + sJobOwner;
  edContractor.Text := frmJobDataEntry.sContractor;
  edOwner.Text      := frmJobDataEntry.sJobOwner;
  PCTExpandAll1.Click;
  cxGrid1.SetFocus;
end;

// close form
procedure TfrmErrorsList.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // close form
  Action := caFree;
end;


// open the data sets
procedure TfrmErrorsList.OpenCustomDataSet;
var sSql: String;
begin
  inherited;

  // get wo records
  with dmJobDataEntry.qryErrorJobList do begin
    Close;
    sql.Clear;
    sSql := 'Select * from CompanyErrorsViewNEW where Contractor = ''' + sContractor + ''''; //+ ' and part='''' ';
    sSql := sSql + ' Order by Jobnum, part';
    sql.Add(sSql);
    Open;
  end;
end;


// open the data sets
procedure TfrmErrorsList.OpenDataSet;
var sSql: String;
begin
  inherited;


  // get wo records
  with dmJobDataEntry.qryErrorJobList do begin
    Close;
    sql.Clear;
    sSql := 'Select * from CompanyErrorsViewNEW where Owner = ''' + sJobOwner + ''''; //+ ' and part='''' ';
    sSql := sSql + ' Order by Jobnum, part';
    sql.Add(sSql);
    Open;
  end;

// // open lookup tables
//  with dmErrors do begin
//    if qryWORegions.Active = False then
//      with qryWORegions do begin
//        sql.Clear;
//        sql.Add('Select * from WORegions');
//        Open;
//      end;
//
//    if qryCityRegions.Active = False then
//      with qryCityRegions do begin
//        sql.Clear;
//        sql.Add('select ID, City from Cities');
//        Open;
//      end;
//
//    if tblErrorDepartment.Active = False then
//      tblErrorDepartment.Open;
//
//    if qryErrorItems.Active = False then
//      with qryErrorItems do begin
//        sql.Clear;
//        sql.Add('Select Description, ItemID from ErrorItems');
//        Open;
//      end;
//
//    if qrySpecificItem.Active = False then
//      with qrySpecificItem do begin
//        sql.Clear;
//        sql.Add('Select Description, SpecificItemID, ItemID from ErrorSpecificItem');
//        Open;
//      end;
//
//    if qryMainError.Active = False then
//      with qryMainError do begin
//        sql.Clear;
//        sql.Add('Select Description, MainErrorID, MainDeptID from ErrorsMain');
//        Open;
//      end;
//
//    if tblRptByDept.Active = False then
//      tblRptByDept.Open;
//
//    if qrySubDept.Active = False then
//      with qrySubDept do begin
//        sql.Clear;
//        sql.Add('Select Description, SubDeptID, DeptID from ErrorSubDepartments');
//        Open;
//      end;
//
//    if qrySpecificError.Active = False then
//      with qrySpecificError do begin
//        sql.Clear;
//        sql.Add('Select Description, SpecificErrorID, SubDeptID from ErrorsSpecific');
//        Open;
//      end;
//
//    if qryErrorCause.Active = False then
//      with qryErrorCause do begin
//        sql.Clear;
//        sql.Add('Select * from ErrorCauses');
//        Open;
//      end;
//  end;
end;
                                                                                           


// can we focus this row?
procedure TfrmErrorsList.gvWOErrorsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
//  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
//     (ARecord.RecordIndex <> -1) then
//    AAllow:= False;
end;


// display filtered columns in skyblue
procedure TfrmErrorsList.gvWOErrorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// no up/down key in edit mode
procedure TfrmErrorsList.gvWOErrorsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;


procedure TfrmErrorsList.gvWOErrorsErrorDocLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> NULL then
    AText := ExtractFilename(AText);
end;


// edit error from gridview
function TfrmErrorsList.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;




// print the form
procedure TfrmErrorsList.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True, nil, nil);
end;

// validate user for insert/edit action
procedure TfrmErrorsList.gvWOErrorsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
//  if (AItem.index = gvWOErrorsErrorDocLink.Index) OR
//     (AItem.Index = gvWOErrorsWorkorderDocLink.Index) OR
//     (AItem.Index = gvWOErrorsGreenFolderDocLink.Index) then
//    AAllow := True;
end;

// upload documents and pictures for this error
procedure TfrmErrorsList.gvWOErrorsGreenFolderDocLinkPropertiesStartClick(
  Sender: TObject);
var AssocExec: TAssocExec;
begin
  inherited;
  if VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['GreenFolderDocLink']) then
    exit;

  AssocExec := TAssocExec.Create(Self);
  with AssocExec do begin
    AssocExec.FileName := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['GreenFolderDocLink'];
    AssocExec.Execute;
  end;
  FreeAndNil(AssocExec);
end;


procedure TfrmErrorsList.gvWOErrorsWorkorderDocLinkPropertiesStartClick(
  Sender: TObject);
var AssocExec: TAssocExec;
begin
  inherited;
  if VarIsNull(TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['WorkorderDocLink']) then
    exit;

  AssocExec := TAssocExec.Create(Self);
  with AssocExec do begin
    AssocExec.FileName := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['WorkorderDocLink'];
    AssocExec.Execute;
  end;
  FreeAndNil(AssocExec);
end;


procedure TfrmErrorsList.mitmAboutClick(Sender: TObject);
var
  sMsg:String;
begin
  inherited;

  with frmAbout do begin
    frmAbout := TfrmAbout.Create(Self);
    frmAbout.lblApplicationName.Caption := ExtractFileName(Application.ExeName);
    frmAbout.lblVersion.Caption := 'App Version: ' + ExtractExeVersion; // application version
    frmAbout.memAppDescription.Lines.Clear;
    sMsg := 'Job Errors List Form (Revision ' + FormRev +').';
    sMsg := sMsg + 'This shared resource module provides access to the company errors tracking system.';
    sMsg := sMsg + 'All errors for a specified jobnumber are visible here.';
    frmAbout.memAppDescription.Lines.Add(sMsg);
    frmAbout.ShowModal;
  end;
end;


end.
