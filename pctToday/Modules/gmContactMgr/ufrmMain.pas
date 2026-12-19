unit ufrmMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB, cxDateUtils,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer,  cxEdit, cxLabel, 
  cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxFilter, cxData, cxDataStorage, cxDBData, cxCurrencyEdit,
  cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, 
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, ugasBinder, 
  upctSecureForm, cxTextEdit, cxGridExportLink, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, uGridOperations,
  cxMemo, cxDBLookupComboBox, cxHyperLinkEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, dxPScxExtDBEditorLnks, PCTResetGrid, PCTRefreshButton,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMain = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton9: TToolButton;
    btnCollapseAll: TToolButton;
    btnExpandAll: TToolButton;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    ToolButton6: TToolButton;
    btnFindDups: TToolButton;
    btnIncompleteAddress: TToolButton;
    btnMissingContacts: TToolButton;
    tvContacts: TcxGridDBTableView;
    lvContacts: TcxGridLevel;
    grdContacts: TcxGrid;
    tvContactsID: TcxGridDBColumn;
    tvContactsContact_type: TcxGridDBColumn;
    tvContactsCompany_name: TcxGridDBColumn;
    tvContactsAcctStatus: TcxGridDBColumn;
    tvContactsSales_Person: TcxGridDBColumn;
    tvContactsTitle: TcxGridDBColumn;
    tvContactsStreet_Number: TcxGridDBColumn;
    tvContactsStreet_Name: TcxGridDBColumn;
    tvContactsAddress2: TcxGridDBColumn;
    tvContactsCity: TcxGridDBColumn;
    tvContactsState: TcxGridDBColumn;
    tvContactsZip: TcxGridDBColumn;
    tvContactsPhone: TcxGridDBColumn;
    tvContactsPhone_ext: TcxGridDBColumn;
    tvContactsCell: TcxGridDBColumn;
    tvContactsFax: TcxGridDBColumn;
    tvContactsEmail: TcxGridDBColumn;
    tvContactsLogin_Date: TcxGridDBColumn;
    tvContactsLogin_By: TcxGridDBColumn;
    tvContactsLast_Update_On: TcxGridDBColumn;
    tvContactsLast_Update_By: TcxGridDBColumn;
    dxComponentPrinter1Link2: TdxGridReportLink;
    tvContactsLead_Number: TcxGridDBColumn;
    tvContactsJob_Number: TcxGridDBColumn;
    btnVerify: TToolButton;
    ToolButton3: TToolButton;
    tvContactsStatusDetail: TcxGridDBColumn;
    tvContactsLinkID: TcxGridDBColumn;
    tvContactsFirst_Name: TcxGridDBColumn;
    tvContactsLast_Name: TcxGridDBColumn;
    gvProcess: TcxGridDBTableView;
    gvProcessID: TcxGridDBColumn;
    gvProcessCompany_Name: TcxGridDBColumn;
    gvProcessPhone: TcxGridDBColumn;
    gvProcessCell: TcxGridDBColumn;
    gvProcessEmail: TcxGridDBColumn;
    gvProcessLogin_Date: TcxGridDBColumn;
    gvProcessLogin_By: TcxGridDBColumn;
    gvProcessContact_Type: TcxGridDBColumn;
    gvProcessVerified_Date: TcxGridDBColumn;
    gvProcessVerified_By: TcxGridDBColumn;
    gvProcessFirst_Name: TcxGridDBColumn;
    gvProcessLast_Name: TcxGridDBColumn;
    gvProcessStage: TcxGridDBColumn;
    gvProcessLinkID: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    tvContactsCloseDate: TcxGridDBColumn;
    tvContactsCloseMemo: TcxGridDBColumn;
    tvContactsCloseBy: TcxGridDBColumn;
    btnExport: TToolButton;
    ToolButton5: TToolButton;
    gvProcessCloseDate: TcxGridDBColumn;
    gvProcessCloseMemo: TcxGridDBColumn;
    gvProcessCloseBy: TcxGridDBColumn;
    tvContactsJobCount: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvContactsVendorID: TcxGridDBColumn;
    tvContactsVendorName: TcxGridDBColumn;
    tvContactsContractor_Name: TcxGridDBColumn;
    tvContactsContractorID: TcxGridDBColumn;
    gvProcessName: TcxGridDBColumn;
    gvProcessContractorID: TcxGridDBColumn;
    gvProcessVendorID: TcxGridDBColumn;
    gvProcessVendorName: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    tvContactsContractorStage: TcxGridDBColumn;
    tvContactsContractorStatus: TcxGridDBColumn;
    tvContactsContractorOpenClosed: TcxGridDBColumn;
    gvProcessContractorStage: TcxGridDBColumn;
    gvProcessContractorStatus: TcxGridDBColumn;
    gvProcessContractorOpenClosed: TcxGridDBColumn;
    gvProcessBusinessType: TcxGridDBColumn;
    tvContactsBusinessType: TcxGridDBColumn;
    tvContactsContactAddress: TcxGridDBColumn;
    tvContactsCompanyAddress: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnExpandAllClick(Sender: TObject);
    procedure btnCollapseAllClick(Sender: TObject);
    procedure tvContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnOrphanContactsClick(Sender: TObject);
    procedure btnIncompleteAddressClick(Sender: TObject);
    procedure btnMissingContactsClick(Sender: TObject);
    procedure btnFindDupsClick(Sender: TObject);
    procedure btnVerifyClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure gvProcessDblClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure tvContactsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContactsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvProcessPhoneStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

uses
  udmContactMgr, ufrmAbout, uVersioning, ufrmResults, ufrmMissingContacts,
  ufrmDuplicateContacts, ufrmIncomplete, ufrmOrphanContacts, ufrmVerifyContacts,
  ufrmContactDEF, udmContacts,ufrmLinkedJobs;

{$R *.dfm}

// create form
procedure TfrmMain.FormCreate(Sender: TObject);
begin
  FormRev := '1.3i';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

// show form
procedure TfrmMain.FormShow(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

procedure TfrmMain.tvContactsCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sContactName, sContactID, sJobID : String;
  frmLinkedJobs : TfrmLinkedJobs;
begin
  inherited;
  Screen.Cursor := crHourglass;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'JobCount' then
    begin
      frmLinkedJobs := TfrmLinkedJobs.Create(Self);
      try
        iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
        sJobID := VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsJob_Number.Index));
        sContactID := VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index));
        sContactName :=
          VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsFirst_Name.Index)) + ' '+
            VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsLast_Name.Index));

        frmLinkedJobs.JobID := StrToIntDef(sJobID,0);
        frmLinkedJobs.ContactID := StrToIntDef(sContactID,0);
        frmLinkedJobs.ContactName := sContactName;
        frmLinkedJobs.ShowModal;
      finally
        frmLinkedJobs.Release;
      end;
    end
    else
    begin
      try
        if frmContactDEF = nil then Application.CreateForm(TfrmContactDEF, frmContactDEF);

        with frmContactDEF do
        begin
        iRecordID       := tvContacts.Controller.SelectedRecords[0].RecordIndex;
        sContractor     := VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsCompany_name.Index));
        sContactID      := tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index);
        sLinkID         := VarNullToString(tvContacts.DataController.GetValue(iRecordID, tvContactsLinkID.Index));
        sCaller         := 'CONTACTMGR';
        frmContactDEF.ShowModal;
      end;
      finally
        pctrefreshbutton1.Click;
        btnExpandAll.Click;
        FreeAndNil(frmContactDEF);
      end;
    end;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmMain.tvContactsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

function TfrmMain.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmMain.tvContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvContactsEmail then AAllow := True;
end;

procedure TfrmMain.gvProcessDblClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
  try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do begin
    iRecordID       := gvProcess.Controller.SelectedRecords[0].RecordIndex;
    sContractor     := VarNullToString(gvProcess.DataController.GetValue(iRecordID, gvProcessCompany_name.Index));
    sContactID      := gvProcess.DataController.GetValue(iRecordID, gvProcessID.Index);
    sContractorID :=   gvProcess.DataController.GetValue(iRecordID, gvProcessContractorID.Index);
    sLinkID         := VarNullToString(gvProcess.DataController.GetValue(iRecordID, gvProcessLinkID.Index));
    sCaller         := 'CONTACTMGR';
    frmContactDEF.ShowModal;
  end;
  finally
    pctrefreshbutton1.Click;
    btnExpandAll.Click;
    FreeAndNil(frmContactDEF);
  end;
end;

procedure TfrmMain.gvProcessPhoneStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[gvProcessStage.Index] = '0 - Missing Contact Info' then AStyle := dmContactMgr.cxStyle1;
end;

// handle user tab change
procedure TfrmMain.cxTabControl1Change(Sender: TObject);
begin
  AppLog.Msg := 'ENTER frmMain.cxTabControl1Change()';
  inherited;

  Screen.Cursor := crHourglass;
    //display buttons on toolbar
    btnFindDups.Visible          := True;
    btnIncompleteAddress.Visible := True;
    btnMissingContacts.Visible   := True;

    //open lookup table
    dmContactMgr.qryStatusDetail.Close;
    dmContactMgr.qryStatusDetail.sql.Clear;
    dmContactMgr.qryStatusDetail.sql.add('SELECT * FROM ContractorStatusDetail');
    dmContactMgr.qryStatusDetail.Open;

    if cxTabControl1.TabIndex = 0 then
    begin
      lvContacts.GridView := gvProcess;
      with dmContactMgr.qryProcess do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * ');
        sql.Add('from ContactsView where ((Contact_Type = ''Contractor'') or (Contact_Type = ''Trade Partner''))  ');
        Open;
      end;
      gvProcess.DataController.Filter.BeginUpdate;
      try
        gvProcess.DataController.Filter.Root.Clear;
        gvProcess.DataController.Filter.Root.AddItem(gvProcessStage, foNotLike, '3 - Closed Contacts', '3 - Closed Contacts');
        gvProcess.DataController.Filter.Root.AddItem(gvProcessStage, foNotLike, '2 - Verified Contacts', '2 - Verified Contacts');
      finally
        gvProcess.DataController.Filter.Active := True;
        gvProcess.DataController.Filter.EndUpdate;
      end;
      SaveGridToRegistry(gvProcess);
    end;
    if cxTabControl1.TabIndex = 1 then
    begin
      lvContacts.GridView := tvContacts;
      with dmContactMgr.qryCustomers do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * ');
        sql.Add('from ContactsView');
        Open;
      end;
      SaveGridToRegistry(tvContacts);
    end;
    if cxTabControl1.TabIndex = 2 then
    begin
      lvContacts.GridView := tvContacts;
      with dmContactMgr.qryCustomers do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * ');
        sql.Add('from ContactsView WHERE (Contact_Type = ''Contractor'') OR (Contact_Type = ''Trade Partner'')');
        Open;
      end;
      SaveGridToRegistry(tvContacts);
    end;
    if cxTabControl1.TabIndex = 3 then
    begin
      lvContacts.GridView := tvContacts;
      with dmContactMgr.qryCustomers do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * ');
        sql.Add('from ContactsView WHERE (Contact_Type <> ''Contractor'') AND (Contact_Type <> ''Trade Partner'')');
        Open;
      end;
      SaveGridToRegistry(tvContacts);
    end;
    if cxTabControl1.TabIndex = 4 then
    begin //MAILING LIST
      lvContacts.GridView := tvContacts;
      tvContactsPhone.Visible := False;
      tvContactsCell.Visible  := False;
      tvContactsEmail.Visible := False;
      tvContactsState.Visible := True;
      tvContactsZip.Visible   := True;
    with dmContactMgr.qryCustomers do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT ID, Contact_type, Company_Name, Title, First_Name, Last_Name, Company_Street_Number AS Alt_Street_Number, Company_Street_Name AS Alt_Street_Name, Company_Address2 AS Alt_Address2, ');
      sql.Add('Company_City AS Alt_City, Company_State AS Alt_State, Company_Zip AS Alt_Zip, AcctStatus, StatusDetail ');
      sql.Add('FROM ContactsView WHERE ((Contact_Type = ''Contractor'') AND (Company_City IS NOT NULL) AND (Company_Primary_Address = ''True'') AND (CloseDate is null)) ');
      sql.Add('UNION ALL ');
      sql.Add('SELECT ID, Contact_type, Company_Name, Title, First_Name, Last_Name, Alt_Street_Number, Alt_Street_Name, ');
      sql.Add('Alt_Address2, Alt_City, Alt_State, Alt_Zip, AcctStatus, StatusDetail  ');
      sql.Add('FROM ContactsView AS ContactsView_1 WHERE ((Contact_Type = ''Contractor'') AND (Alt_City IS NOT NULL) AND (Contact_Primary_Address = ''True'') AND (CloseDate is null)) ');
      sql.Add('ORDER BY Last_Name');
      Open;
    end;
    SaveGridToRegistry(tvContacts);
  end;
  Screen.Cursor := crArrow;
end; // end cxTabControl1Change

// btn expand grid view
procedure TfrmMain.btnExpandAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvContacts.GridView).ViewData.Expand(true);
end;

procedure TfrmMain.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdContacts, False, True, True, 'xls');
  end;
end;

// find duplicate contacts
procedure TfrmMain.btnFindDupsClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmDuplicateContacts, frmDuplicateContacts);
  frmDuplicateContacts.ShowModal;
  FreeAndNil(frmDuplicateContacts);
end;

// show contacts w/incomplete address info.
procedure TfrmMain.btnIncompleteAddressClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmIncomplete, frmIncomplete);
  frmIncomplete.ShowModal;
  FreeAndNil(frmIncomplete);
end;

// customers with missing contacts.
procedure TfrmMain.btnMissingContactsClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmMissingContacts, frmMissingContacts);
  frmMissingContacts.ShowModal;
  FreeAndNil(frmMissingContacts);
end;

// show orphaned contacts (no contractor)
procedure TfrmMain.btnOrphanContactsClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmOrphanContacts, frmOrphanContacts);
  frmOrphanContacts.ShowModal;
  FreeAndNil(frmOrphanContacts);
end;

// btn collapse grid view
procedure TfrmMain.btnCollapseAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvContacts.GridView).ViewData.Collapse(true);
end;
// configure report
procedure TfrmMain.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.ShowCustomizeDlg;
end;
// printer page setup
procedure TfrmMain.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;
// preview grid
procedure TfrmMain.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(True,nil);
end;
// print grid
procedure TfrmMain.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True, nil, nil);
end;
// btn refresh gridview
procedure TfrmMain.btnRefreshClick(Sender: TObject);
begin
  inherited;
//  cxTabControl1Change(Self);
end;
// btn reset filter click
procedure TfrmMain.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
//  LoadGridFromRegistry(TcxGridDBTableView(Level1.GridView));
//  btnRefresh.Click;
end;

procedure TfrmMain.btnVerifyClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmVerifyContacts, frmVerifyContacts);
  frmVerifyContacts.ShowModal;
  FreeAndNil(frmVerifyContacts);
end;

end.
