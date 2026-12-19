unit ufrmJobErrorsList;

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
  cxLookAndFeels, cxNavigator, dxDateRanges, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSImgLnk,
  dxScrollbarAnnotations, PCTCollapseAll, PCTExpandAll, dxPScxExtDBEditorLnks,
  Vcl.StdCtrls, cxDBEdit, System.UITypes, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxBarBuiltInMenu, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmJobErrorsList = class(TPCTSecureForm)
    tbButtons: TToolBar;
    btnNewError: TToolButton;
    Separator1: TToolButton;
    btnPrint: TToolButton;
    Separator2: TToolButton;
    gbJobInfo: TcxGroupBox;
    gbErrorInfo: TcxGroupBox;
    tvErrors: TcxGridDBTableView;
    lvErrors: TcxGridLevel;
    grdErrors: TcxGrid;
    lblWonum: TcxLabel;
    lblJobnum: TcxLabel;
    lblContractor: TcxLabel;
    lblSalesRep: TcxLabel;
    tvErrorsID: TcxGridDBColumn;
    tvErrorswonum: TcxGridDBColumn;
    tvErrorsMainDept: TcxGridDBColumn;
    tvErrorsMainItem: TcxGridDBColumn;
    tvErrorsSpecificItem: TcxGridDBColumn;
    tvErrorsMainError: TcxGridDBColumn;
    tvErrorsErrorCost: TcxGridDBColumn;
    tvErrorsErrorComments: TcxGridDBColumn;
    tvErrorsLoginDate: TcxGridDBColumn;
    tvErrorsLoginBy: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    popGrdWoErrorsPopUp: TcxGridPopupMenu;
    tvErrorsLastChangeDate: TcxGridDBColumn;
    tvErrorsjobnum: TcxGridDBColumn;
    tvErrorsPart: TcxGridDBColumn;
    tvErrorsContractor: TcxGridDBColumn;
    tvErrorsSales_Initial: TcxGridDBColumn;
    tvErrorsRptdByDept: TcxGridDBColumn;
    tvErrorsJob_Location: TcxGridDBColumn;
    tvErrorsJob_Name: TcxGridDBColumn;
    tvErrorsRptdBySubDept: TcxGridDBColumn;
    btnEditError: TToolButton;
    tvErrorsErrorDocLink: TcxGridDBColumn;
    tvErrorsWorkorderDocLink: TcxGridDBColumn;
    tvErrorsGreenFolderDocLink: TcxGridDBColumn;
    tvErrorsReviewCompleteDate: TcxGridDBColumn;
    tvErrorsErrorEntryCompleteDate: TcxGridDBColumn;
    tvErrorsSubDept: TcxGridDBColumn;
    tvErrorsDeptComments: TcxGridDBColumn;
    tvErrorsLastChangeBy: TcxGridDBColumn;
    tvErrorsJobsDocLink: TcxGridDBColumn;
    tvErrorsRoomNum: TcxGridDBColumn;
    tvErrorsCabinetNum: TcxGridDBColumn;
    tvErrorsPunchList: TcxGridDBColumn;
    tvErrorsErrorStage: TcxGridDBColumn;
    tvErrorsMfg_Start: TcxGridDBColumn;
    tvErrorsCommitted_Delivery_Date: TcxGridDBColumn;
    tvErrorspcJobDataID: TcxGridDBColumn;
    btnExpandAll: TPCTExpandAll;
    btnCollapseAll: TPCTCollapseAll;
    tvErrorsActionTaken: TcxGridDBColumn;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    edWoNum: TcxDBTextEdit;
    edJobNum: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    Label1: TLabel;
    edtWONum: TcxTextEdit;
    tvErrorswoRegion: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNewErrorClick(Sender: TObject);
    procedure tvErrorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvErrorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvErrorsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvErrorsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvErrorsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure tvErrorsDblClick(Sender: TObject);
    procedure btnEditErrorClick(Sender: TObject);
    procedure tvErrorsWorkorderDocLinkPropertiesStartClick(Sender: TObject);
    procedure tvErrorsGreenFolderDocLinkPropertiesStartClick(Sender: TObject);
    procedure tvErrorsErrorDocLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvErrorsErrorDocLinkPropertiesStartClick(Sender: TObject);
    procedure tvErrorsKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
    FJobID: integer;
    FCaller: String;
    FWONum: integer;
    FErrorID: integer;
    procedure OpenDataSet;
    procedure SetJobID(const Value: integer);
    procedure SetCaller(const Value: String);
    procedure SetWONum(const Value: integer);
    procedure SetErrorID(const Value: integer);
  public
    { Public declarations }
    property Caller: String read FCaller write SetCaller;
    property ErrorID: integer read FErrorID write SetErrorID;
    property JobID: integer read FJobID write SetJobID;
    property WONum: integer read FWONum write SetWONum;
  end;

var
  frmJobErrorsList: TfrmJobErrorsList;


implementation

uses
  ugasBinder, pctUserClass, ufrmAbout, uVersioning, uAssocExec, udmErrors,
  ufrmErrorDataEntry1, ufrmDocumentViewer;

{$R *.dfm}

procedure TfrmJobErrorsList.FormCreate(Sender: TObject);
begin
  FormRev := '2.3j';
  inherited;

  if dmErrors = nil then
    dmErrors := tdmErrors.Create(nil);
end;

procedure TfrmJobErrorsList.FormShow(Sender: TObject);
begin
  inherited;

  OpenDataSet;
  edtWONum.Text := IntToStr(FWONum);

  if ContainsText(FCaller,'WO') then
  begin
    Self.Caption := 'Company Errors for Workorder #' + IntToStr(FWONum);
  end
  else
  begin
    Self.Caption := 'Company Errors for Job #' + qryJobInfo.FieldByName('JobNum').AsString;
  end;

  dxComponentPrinter1Link1.ReportTitle.Text :=
    'Internal Errors List for Job #' + qryJobInfo.FieldByName('JobNum').AsString;
  btnNewError.Visible := True;
  btnEditError.Visible := True;
  grdErrors.SetFocus;
  btnExpandAll.Click;
  tvErrors.Controller.FocusedRowIndex := 0;

  if FErrorID > 0 then
    tvErrors.DataController.Search.Locate(tvErrorsID.Index, IntToStr(FErrorID));
end;

procedure TfrmJobErrorsList.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmJobErrorsList.OpenDataSet;
var
  sSql: String;
begin
  inherited;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  // get wo records
  with dmErrors.qryErrorJobList do
  begin
    Close;
    sql.Clear;

    if ContainsText(FCaller,'WO') then
    begin
      sSql :=
        'SELECT * '+
        'FROM CompanyErrorsViewNEW '+
        'WHERE wonum = ' + IntToStr(FWONum)

    end
    else
    if ContainsText(FCaller,'Job') then
    begin
      sSql :=
        'SELECT * '+
        'FROM CompanyErrorsViewNEW '+
        'WHERE jobnum = '+qryJobInfo.FieldByName('JobNum').AsString;
    end;
    sql.Add(sSql);
    Open;
  end;

  // open lookup tables
  with dmErrors do
  begin
    if qryWORegions.Active = False then
    begin
      with qryWORegions do
      begin
        sql.Clear;
        sql.Add('Select * from WORegions');
        Open;
      end;
    end;

    if qryCityRegions.Active = False then
    begin
      with qryCityRegions do
      begin
        sql.Clear;
        sql.Add('select ID, City from Cities');
        Open;
      end;
    end;

    if tblErrorDepartment.Active = False then tblErrorDepartment.Open;

    if qryErrorItems.Active = False then
    begin
      with qryErrorItems do
      begin
        sql.Clear;
        sql.Add('Select Description, ItemID from ErrorItems');
        Open;
      end;
    end;

    if qrySpecificItem.Active = False then
    begin
      with qrySpecificItem do
      begin
        sql.Clear;
        sql.Add('Select Description, SpecificItemID, ItemID from ErrorSpecificItem');
        Open;
      end;
    end;

    if qryMainError.Active = False then
    begin
      with qryMainError do
      begin
        sql.Clear;
        sql.Add('Select Description, MainErrorID, MainDeptID from ErrorsMain');
        Open;
      end;
    end;

    if tblRptByDept.Active = False then tblRptByDept.Open;

    if qrySubDept.Active = False then
    begin
      with qrySubDept do
      begin
        sql.Clear;
        sql.Add('Select Description, SubDeptID, DeptID from ErrorSubDepartments');
        Open;
      end;
    end;

    if qrySpecificError.Active = False then
    begin
      with qrySpecificError do
      begin
        sql.Clear;
        sql.Add('Select Description, SpecificErrorID, SubDeptID from ErrorsSpecific');
        Open;
      end;
    end;

    if qryErrorCause.Active = False then
    begin
      with qryErrorCause do
      begin
        sql.Clear;
        sql.Add('Select * from ErrorCauses');
        Open;
      end;
    end;
  end;
end;

procedure TfrmJobErrorsList.SetCaller(const Value: String);
begin
  FCaller := Value;
end;

procedure TfrmJobErrorsList.SetErrorID(const Value: integer);
begin
  FErrorID := Value;
end;

procedure TfrmJobErrorsList.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmJobErrorsList.SetWONum(const Value: integer);
begin
  FWONum := Value;
end;

// can we focus this row?
procedure TfrmJobErrorsList.tvErrorsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

// can't click header when in insert row.
procedure TfrmJobErrorsList.tvErrorsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

// display filtered columns in skyblue
procedure TfrmJobErrorsList.tvErrorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// no up/down key in edit mode
procedure TfrmJobErrorsList.tvErrorsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;


procedure TfrmJobErrorsList.tvErrorsErrorDocLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> NULL then
    AText := ExtractFilename(AText);
end;

procedure TfrmJobErrorsList.tvErrorsErrorDocLinkPropertiesStartClick(
  Sender: TObject);
var
  frmDocumentViewer: TfrmDocumentViewer;
begin
  inherited;
  if (VarIsNull(TcxGridDBTableView(lvErrors.GridView).DataController.DataSet.FieldValues['ErrorDocLink'] )) OR
     (TcxGridDBTableView(lvErrors.GridView).DataController.DataSet.FieldValues['ErrorDocLink'] = '' ) then
    Abort;

  frmDocumentViewer := TfrmDocumentViewer.Create(Self);
  try
    frmDocumentViewer.DefaultFolder := TcxGridDBTableView(lvErrors.GridView).DataController.DataSet.FieldValues['ErrorDocLink'];
    frmDocumentViewer.ShowModal;
  finally
    frmDocumentViewer.Release;
  end;
end;

// edit error from gridview
procedure TfrmJobErrorsList.tvErrorsDblClick(Sender: TObject);
begin
  inherited;
  if btnEditError.Visible = True then  // if btn is visible, clickit
    btnEditErrorClick(tvErrors);
end;

function TfrmJobErrorsList.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmJobErrorsList.btnEditErrorClick(Sender: TObject);
var
  iRecordID : Integer;
//  frmErrorDataEntry1 : TfrmErrorDataEntry1;
begin
  inherited;
  if tvErrors.Controller.SelectedRecordCount < 1 then
  begin
    MessageDlg('Please select a record to edit', mtError, [mbOK], 0);
    Abort;
  end;

  iRecordID := tvErrors.Controller.SelectedRecords[0].RecordIndex;
  FErrorID  := tvErrors.DataController.GetValue(iRecordID, tvErrorsID.Index);

  // edit security based on btn edits visibility to user
  Screen.Cursor := crSQLWait;   // cursor wait
  frmErrorDataEntry1 := TfrmErrorDataEntry1.Create(Self);
  try
    frmErrorDataEntry1.sJobnum      := qryJobInfo.FieldByName('JobNum').AsString;
    frmErrorDataEntry1.sPart        := VarNulLToString(TcxGridDBTableView(Self.lvErrors.GridView).DataController.dataset.FieldValues['Part']);
    frmErrorDataEntry1.sContractor  := qryJobInfo.FieldByName('Contractor').AsString;
    frmErrorDataEntry1.sSalesRep    := qryJobInfo.FieldByName('Sales_Initial').AsString;
    frmErrorDataEntry1.sJobName     := qryJobInfo.FieldByName('Job_Name').AsString;
    frmErrorDataEntry1.sJobLocation := qryJobInfo.FieldByName('Job_Location').AsString;
    frmErrorDataEntry1.sErrorID     := VarNullToString(TcxGridDBTableView(Self.lvErrors.GridView).DataController.dataset.FieldValues['ErrorID']);
    frmErrorDataEntry1.sWONum       := VarNullToString(TcxGridDBTableView(Self.lvErrors.GridView).DataController.dataset.FieldValues['wonum']);
    frmErrorDataEntry1.spcJobDataID := IntToStr(FJobID);
    frmErrorDataEntry1.sCaller      := FCaller;
    frmErrorDataEntry1.sDataEntryMode := 'EDIT';
    frmErrorDataEntry1.ShowModal;
  finally
    frmErrorDataEntry1.Release;
    Screen.Cursor := crDefault;
  end;

  Close;
end;

// add new error from speed button
// only visible to authorized users based on gasbinder visible settings.
procedure TfrmJobErrorsList.btnNewErrorClick(Sender: TObject);
var
  sErrorCost: String;
//  frmErrorDataEntry1 : TfrmErrorDataEntry1;
  sNewErrorWO: string;
begin
  inherited;

  // new error form
  Screen.Cursor := crSQLWait;

  frmErrorDataEntry1 := TfrmErrorDataEntry1.Create(Self);
  try
    frmErrorDataEntry1.sJobnum        := qryJobInfo.FieldByName('JobNum').AsString;
    frmErrorDataEntry1.sPart          := qryJobInfo.FieldByName('Part').AsString;
    frmErrorDataEntry1.sContractor    := qryJobInfo.FieldByName('Contractor').AsString;
    frmErrorDataEntry1.sSalesRep      := qryJobInfo.FieldByName('Sales_Initial').AsString;
    frmErrorDataEntry1.sJobName       := qryJobInfo.FieldByName('Job_Name').AsString;
    frmErrorDataEntry1.sJobLocation   := qryJobInfo.FieldByName('Job_Location').AsString;
    frmErrorDataEntry1.sErrorID       := '0';
    frmErrorDataEntry1.sWONum         := FWONum;
    frmErrorDataEntry1.sWORegion      := dmErrors.qryErrorJobList.FieldByName('woRegion').AsString; // VarToStr(TcxGridDBTableView(Self.lvErrors.GridView).DataController.dataset.FieldValues['woRegion']);
    frmErrorDataEntry1.spcJobDataID   := IntToStr(FJobID);
    frmErrorDataEntry1.sCaller        := FCaller;
    frmErrorDataEntry1.sDataEntryMode := 'INSERT';
    frmErrorDataEntry1.ShowModal;
  finally
    frmErrorDataEntry1.Release;
    OpenDataset;
    Screen.Cursor := crDefault;
  end;
end;

// print the form
procedure TfrmJobErrorsList.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True, nil, nil);
end;

// validate user for insert/edit action
procedure TfrmJobErrorsList.tvErrorsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem.index = tvErrorsErrorDocLink.Index) OR
     (AItem.Index = tvErrorsWorkorderDocLink.Index) OR
     (AItem.Index = tvErrorsGreenFolderDocLink.Index) then
    AAllow := True;
end;

// upload documents and pictures for this error
procedure TfrmJobErrorsList.tvErrorsGreenFolderDocLinkPropertiesStartClick(
  Sender: TObject);
var AssocExec: TAssocExec;
begin
  inherited;
  if VarIsNull(TcxGridDBTableView(lvErrors.GridView).DataController.dataset.FieldValues['GreenFolderDocLink']) then
    exit;

  AssocExec := TAssocExec.Create(Self);
  with AssocExec do begin
    AssocExec.FileName := TcxGridDBTableView(lvErrors.GridView).DataController.dataset.FieldValues['GreenFolderDocLink'];
    AssocExec.Execute;
  end;
  FreeAndNil(AssocExec);
end;


procedure TfrmJobErrorsList.tvErrorsKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if Key = VK_RETURN then
//    if btnEditError.Visible = True then  // if btn is visible, clickit
//      btnEditErrorClick(tvErrors);
end;

procedure TfrmJobErrorsList.tvErrorsWorkorderDocLinkPropertiesStartClick(
  Sender: TObject);
var AssocExec: TAssocExec;
begin
  inherited;
  if VarIsNull(TcxGridDBTableView(lvErrors.GridView).DataController.dataset.FieldValues['WorkorderDocLink']) then
    exit;

  AssocExec := TAssocExec.Create(Self);
  with AssocExec do begin
    AssocExec.FileName := TcxGridDBTableView(lvErrors.GridView).DataController.dataset.FieldValues['WorkorderDocLink'];
    AssocExec.Execute;
  end;
  FreeAndNil(AssocExec);
end;


procedure TfrmJobErrorsList.mitmAboutClick(Sender: TObject);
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
