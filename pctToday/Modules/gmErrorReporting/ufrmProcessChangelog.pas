unit ufrmProcessChangelog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxMemo, cxHyperLinkEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, ToolWin, cxDBLookupComboBox, cxDropDownEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmProcessChangelog = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton3: TToolButton;
    btnCollapseGrid: TToolButton;
    btnExpandGrid: TToolButton;
    ToolButton4: TToolButton;
    gvProcessCL: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvProcessCLPolicyID: TcxGridDBColumn;
    gvProcessCLErrorID: TcxGridDBColumn;
    gvProcessCLLoggedInDate: TcxGridDBColumn;
    gvProcessCLLoggedInBy: TcxGridDBColumn;
    gvProcessCLContact: TcxGridDBColumn;
    gvProcessCLMain_Dept: TcxGridDBColumn;
    gvProcessCLSub_Dept: TcxGridDBColumn;
    gvProcessCLPolicy_Type: TcxGridDBColumn;
    gvProcessCLPolicy_Sort: TcxGridDBColumn;
    gvProcessCLPolicy_Title: TcxGridDBColumn;
    gvProcessCLPolicy_Desc: TcxGridDBColumn;
    gvProcessCLPolicy_Link: TcxGridDBColumn;
    gvProcessCLLink_Timeline: TcxGridDBColumn;
    gvProcessCLLink_Process: TcxGridDBColumn;
    gvProcessCLLink_UserGuide: TcxGridDBColumn;
    gvProcessCLLink_TechSpecs: TcxGridDBColumn;
    gvProcessCLApproved_CustomSales_By: TcxGridDBColumn;
    gvProcessCLApproved_CustomSales_Date: TcxGridDBColumn;
    gvProcessCLApproved_ProdSales_By: TcxGridDBColumn;
    gvProcessCLApproved_ProdSales_Date: TcxGridDBColumn;
    gvProcessCLApproved_Mfg_By: TcxGridDBColumn;
    gvProcessCLApproved_Mfg_Date: TcxGridDBColumn;
    gvProcessCLApproved_OS_By: TcxGridDBColumn;
    gvProcessCLApproved_OS_Date: TcxGridDBColumn;
    gvProcessCLApproved_Process_By: TcxGridDBColumn;
    gvProcessCLApproved_Process_Date: TcxGridDBColumn;
    gvProcessCLPolicyImp_Date: TcxGridDBColumn;
    gvProcessCLPolicyImp_By: TcxGridDBColumn;
    gvProcessCLPolicy_FollowUpDate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    gvProcessCLProcess_Step: TcxGridDBColumn;
    procedure gvProcessCLPolicy_LinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvProcessCLMain_DeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvProcessCLSub_DeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvProcessCLKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvProcessCLCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvProcessCLColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvProcessCLEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvProcessCLEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCollapseGridClick(Sender: TObject);
    procedure btnExpandGridClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure gvProcessCLApproved_CustomSales_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvProcessCLApproved_ProdSales_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvProcessCLApproved_Mfg_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvProcessCLApproved_OS_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvProcessCLApproved_Process_DatePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvProcessCLProcess_StepPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
  private
    { Private declarations }
    function VarNullToString(varValue: Variant):String;
  public
    { Public declarations }
    sPolicyID, sFilePath, sShortCut, sAllowProcess, sMDept, sDeptID, sSDept, sFilePath2, sFilePath3, sFilePath4, sFilePath5,
    sApprovedCS, sApprovedPS, sApprovedMfg, sApprovedOS, sApprovedPro, sProStep : String;
    bAdmin : Boolean;
  end;

var
  frmProcessChangelog: TfrmProcessChangelog;

implementation
uses udmErrors, uGasBinder;
{$R *.dfm}

procedure TfrmProcessChangelog.btnCancelClick(Sender: TObject);
begin
  inherited;

  dmErrors.qryProcessCL.Cancel;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmProcessChangelog.btnCollapseGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(cxGrid1Level1.GridView).ViewData.Collapse(true);
end;

procedure TfrmProcessChangelog.btnExpandGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(cxGrid1Level1.GridView).ViewData.Expand(true);
end;

procedure TfrmProcessChangelog.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmProcessChangelog.btnPostClick(Sender: TObject);
begin
  inherited;

  with dmErrors.qryProcessCL do begin
    if (State = dsInsert) or (State = dsEdit) then begin
      with dmErrors.qryProcessCL do begin
        Edit;
        Post;
      end;
    end;
  end;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmProcessChangelog.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Document Management';
  dxComponentPrinter1.Preview(True,nil);
end;

procedure TfrmProcessChangelog.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Document Management';
  dxComponentPrinter1.Print(True, nil, nil);
end;

procedure TfrmProcessChangelog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0v';
  inherited;

end;

procedure TfrmProcessChangelog.FormShow(Sender: TObject);
begin
  inherited;

  with dmErrors.qryProcessCL do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM ChangeLog_Policy ');
    Sql.Add('WHERE ErrorID IS NULL ');
    Open;
    First;
    while not Eof do begin
      sPolicyID := VarNullToString(FieldValues['PolicyID']);
      sFilePath := 'P:\Process Improvement\Docs\' +sPolicyID+'.pdf';
      sFilePath2 := 'P:\Process Improvement\Process\' +sPolicyID+'.pdf';
      sFilePath3 := 'P:\Process Improvement\TechSpecs\' +sPolicyID+'.pdf';
      sFilePath4 := 'P:\Process Improvement\Timeline\' +sPolicyID+'.pdf';
      sFilePath5 := 'P:\Process Improvement\UserGuides\' +sPolicyID+'.pdf';
    if FileExists(sFilePath) then begin
      sShortCut := 'P:\Process Improvement\Docs\' + sPolicyID+ '.pdf';
      with dmErrors.ADOCommand1 do begin
        CommandText := 'UPDATE ChangeLog_Policy SET Policy_Link = '''+sShortCut+''' WHERE PolicyID LIKE '''+sPolicyID+''' ';
        Execute;
      end;
    end;
    if FileExists(sFilePath2) then begin
      sShortCut := 'P:\Process Improvement\Process\' +sPolicyID+'.pdf';
      with dmErrors.ADOCommand1 do begin
        CommandText := 'UPDATE ChangeLog_Policy SET Link_Process = '''+sShortCut+''' WHERE PolicyID LIKE '''+sPolicyID+''' ';
        Execute;
      end;
    end;
    if FileExists(sFilePath3) then begin
      sShortCut := 'P:\Process Improvement\TechSpecs\' +sPolicyID+'.pdf';
      with dmErrors.ADOCommand1 do begin
        CommandText := 'UPDATE ChangeLog_Policy SET Link_TechSpecs = '''+sShortCut+''' WHERE PolicyID LIKE '''+sPolicyID+''' ';
        Execute;
      end;
    end;
    if FileExists(sFilePath4) then begin
      sShortCut := 'P:\Process Improvement\Timeline\' +sPolicyID+'.pdf';
      with dmErrors.ADOCommand1 do begin
        CommandText := 'UPDATE ChangeLog_Policy SET Link_Timeline = '''+sShortCut+''' WHERE PolicyID LIKE '''+sPolicyID+''' ';
        Execute;
      end;
    end;
    if FileExists(sFilePath5) then begin
      sShortCut := 'P:\Process Improvement\UserGuides\' +sPolicyID+'.pdf';
      with dmErrors.ADOCommand1 do begin
        CommandText := 'UPDATE ChangeLog_Policy SET Link_UserGuide = '''+sShortCut+''' WHERE PolicyID LIKE '''+sPolicyID+''' ';
        Execute;
      end;
    end;
    Next;
    end;
  end;

      // set filter
    with gvProcessCL.DataController.Filter do begin
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      //Root.AddItem(gvProcessCLMain_Dept, foEqual, 'Sales', 'Sales');
      Active := True;
    end;


  // Edit Permissions
  with dmErrors.qryAllowProcess do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllowProcess := VarNullToString(FieldValues['AllowProcess']);
    if sAllowProcess = 'True' then bAdmin := True;
  end;

  //Open Data Sets
  dmErrors.qryProcessCL.Close;
  dmErrors.qryProcessCL.Open;

  dmErrors.qryMainD.Open;
  dmErrors.qrySubD.Open;
  dmErrors.qryProcessStep.Open;

  Screen.Cursor := crArrow;

end;

procedure TfrmProcessChangelog.gvProcessCLApproved_CustomSales_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sApprovedCS := DisplayValue;

  if sApprovedCS = '' then begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_CustomSales_Date'] := Null;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_CustomSales_By'] := Null;
  end
  else begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_CustomSales_Date'] := DisplayValue;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_CustomSales_By'] := gasBinder.UserID;
  end;
end;

procedure TfrmProcessChangelog.gvProcessCLApproved_Mfg_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sApprovedMfg := DisplayValue;

  if sApprovedMfg = '' then begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_Mfg_Date'] := Null;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_Mfg_By']   := Null;
  end
  else begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_Mfg_Date'] := DisplayValue;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_Mfg_By']   := gasBinder.UserID;
  end;
end;

procedure TfrmProcessChangelog.gvProcessCLApproved_OS_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sApprovedOS := DisplayValue;

  if sApprovedOS = '' then begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_OS_Date'] := Null;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_OS_By']   := Null;
  end
  else begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_OS_Date'] := DisplayValue;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_OS_By']   := gasBinder.UserID;
  end;

end;

procedure TfrmProcessChangelog.gvProcessCLApproved_Process_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sApprovedPro := DisplayValue;

  if sApprovedPro = '' then begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_Process_Date'] := Null;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_Process_By']   := Null;
  end
  else begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_Process_Date'] := DisplayValue;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_Process_By']   := gasBinder.UserID;
  end;

end;

procedure TfrmProcessChangelog.gvProcessCLApproved_ProdSales_DatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sApprovedPS := DisplayValue;

  if sApprovedPS = '' then begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_ProdSales_Date'] := Null;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_ProdSales_By']   := Null;
  end
  else begin
    gvProcessCL.DataController.DataSet.FieldValues['Approved_ProdSales_Date'] := DisplayValue;
    gvProcessCL.DataController.DataSet.FieldValues['Approved_ProdSales_By']   := gasBinder.UserID;
  end;

end;

procedure TfrmProcessChangelog.gvProcessCLCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmProcessChangelog.gvProcessCLColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmProcessChangelog.gvProcessCLEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
  var iRecordID : Integer; sMain, sSub : String;
begin
  inherited;

  if (gvProcessCL.Controller.FocusedRowIndex = -1) then begin
   if ((AItem <> gvProcessCLPolicyID) AND (AItem <> gvProcessCLErrorID) AND (AItem <> gvProcessCLLoggedInDate) AND (AItem <> gvProcessCLLoggedInBy) AND (AItem <> gvProcessCLPolicy_Link) AND
     (AItem <> gvProcessCLLink_Timeline) AND (AItem <> gvProcessCLLink_Process) AND (AItem <> gvProcessCLLink_UserGuide) AND (AItem <> gvProcessCLLink_TechSpecs))
   then AAllow := True else AAllow := False;
  end;

  if (gvProcessCL.Controller.FocusedRowIndex > -1) then begin
    if ((AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
    (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
    (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
    (AItem = gvProcessCLProcess_Step)) then AAllow := True else AAllow := False;
  end;

  // Approved Date
  if ((gvProcessCL.Controller.FocusedRowIndex > -1) AND (AItem = gvProcessCLApproved_CustomSales_Date)) then begin
    if (gvProcessCLApproved_CustomSales_Date.DataBinding.Field.Value = Null) then begin
      if ((AItem = gvProcessCLApproved_CustomSales_Date) OR (AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR (AItem = gvProcessCLProcess_Step)) then AAllow := True else AAllow := False;
    end
    else begin
    if ((AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
      (AItem = gvProcessCLProcess_Step)) then AAllow := True else AAllow := False;
    end;
  end;

  // Production Sales
  if ((gvProcessCL.Controller.FocusedRowIndex > -1) AND (AItem = gvProcessCLApproved_ProdSales_Date)) then begin
    if (gvProcessCLApproved_ProdSales_Date.DataBinding.Field.Value = Null) then begin
      if ((AItem = gvProcessCLApproved_ProdSales_Date) OR (AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
      (AItem = gvProcessCLProcess_Step)) then AAllow := True;
    end
    else begin
    if ((AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
      (AItem = gvProcessCLProcess_Step)) then AAllow := True else AAllow := False;
    end;
  end;

  // Mfg Date
  if ((gvProcessCL.Controller.FocusedRowIndex > -1) AND (AItem = gvProcessCLApproved_Mfg_Date)) then begin
    if (gvProcessCLApproved_Mfg_Date.DataBinding.Field.Value = Null) then begin
      if ((AItem = gvProcessCLApproved_Mfg_Date) OR (AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
      (AItem = gvProcessCLProcess_Step)) then AAllow := True;
    end
    else begin
    if ((AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
      (AItem = gvProcessCLProcess_Step)) then AAllow := True else AAllow := False;
    end;
  end;

  // Outside Services Date
  if ((gvProcessCL.Controller.FocusedRowIndex > -1) AND (AItem = gvProcessCLApproved_OS_Date)) then begin
    if (gvProcessCLApproved_OS_Date.DataBinding.Field.Value = Null) then begin
      if ((AItem = gvProcessCLApproved_OS_Date) OR (AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
      (AItem = gvProcessCLProcess_Step)) then AAllow := True;
    end
    else begin
    if ((AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
    (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
    (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
    (AItem = gvProcessCLProcess_Step)) then AAllow := True else AAllow := False;
    end;
  end;

  // Process Improvement
  if ((gvProcessCL.Controller.FocusedRowIndex > -1) AND (AItem = gvProcessCLApproved_Process_Date)) then begin
    if (gvProcessCLApproved_Process_Date.DataBinding.Field.Value = Null) then begin
      if ((AItem = gvProcessCLApproved_Process_Date) OR (AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
      (AItem = gvProcessCLProcess_Step)) then AAllow := True;
    end
    else begin
    if ((AItem = gvProcessCLContact) OR (AItem = gvProcessCLPolicy_Type) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicy_Title) OR (AItem = gvProcessCLPolicy_Desc) OR
      (AItem = gvProcessCLPolicy_FollowUpDate) OR (AItem = gvProcessCLPolicy_Link) OR (AItem = gvProcessCLLink_Timeline) OR (AItem = gvProcessCLLink_Process) OR (AItem = gvProcessCLLink_UserGuide) OR
      (AItem = gvProcessCLLink_TechSpecs) OR (AItem = gvProcessCLPolicy_Sort) OR (AItem = gvProcessCLPolicyImp_Date) OR (AItem = gvProcessCLPolicyImp_By) OR
      (AItem = gvProcessCLProcess_Step)) then AAllow := True else AAllow := False;
    end;
  end;

//  if ((gvProcessCL.Controller.FocusedRowIndex > -1) AND (bAdmin = True)) then begin
//    if ((AItem <> gvProcessCLPolicyID) AND (AItem <> gvProcessCLErrorID) AND (AItem <> gvProcessCLLoggedInDate) AND (AItem <> gvProcessCLLoggedInBy) AND (AItem <> gvProcessCLMain_Dept) AND
//     (AItem <> gvProcessCLSub_Dept)) then AAllow := True else AAllow := False;
//  end;

  // Get new Process Step drop down list based on Main/Sub Depts
  if ((gvProcessCL.Controller.FocusedRowIndex > -1) AND (AItem = gvProcessCLProcess_Step)) then begin
    iRecordID := gvProcessCL.Controller.SelectedRecords[0].RecordIndex;
    sMain := gvProcessCL.DataController.GetValue(iRecordID, gvProcessCLMain_Dept.Index);
    sSub  := gvProcessCL.DataController.GetValue(iRecordID, gvProcessCLSub_Dept.Index);

    with dmErrors.qryProcessStep do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT DISTINCT(ProcessStep) ');
      Sql.Add('FROM ErrorsProcessSteps ');
      Sql.Add('WHERE MainDept = '''+sMain+''' AND SubDept = '''+sSub+''' ');
      Sql.Add('ORDER BY ProcessStep ');
      Open;
    end;
  end;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmProcessChangelog.gvProcessCLEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_Down) or (key = VK_Up) then
    Abort;
end;

procedure TfrmProcessChangelog.gvProcessCLKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvProcessCL.Controller.FocusedRowIndex = -1 then
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmProcessChangelog.gvProcessCLMain_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sMDept := DisplayValue;

//  with dmErrors.qrySearch do begin
//    Close;
//    Sql.Clear;
//    Sql.Add('SELECT * ');
//    Sql.Add('FROM ErrorDepartments ');
//    Sql.Add('WHERE Description = '''+sMDept+''' ');
//    Open;
//    sDeptID := VarNullToString(FieldValues['DeptID']);
//  end;

  with dmErrors.qrySubD do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(SubDept) ');
    Sql.Add('FROM ErrorsProcessSteps ');
    Sql.Add('WHERE MainDept = '''+sMDept+''' ');
    Sql.Add('ORDER BY SubDept ');
    Open;
  end;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmProcessChangelog.gvProcessCLPolicy_LinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmProcessChangelog.gvProcessCLProcess_StepPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sProStep := DisplayValue;
end;

procedure TfrmProcessChangelog.gvProcessCLSub_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sSDept := DisplayValue;

  with dmErrors.qryProcessStep do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(ProcessStep) ');
    Sql.Add('FROM ErrorsProcessSteps ');
    Sql.Add('WHERE MainDept = '''+sMDept+''' AND SubDept = '''+sSDept+''' ');
    Sql.Add('ORDER BY ProcessStep ');
    Open;
  end;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

function TfrmProcessChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
