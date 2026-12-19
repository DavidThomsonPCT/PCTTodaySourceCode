unit ufrmPolicyChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxHyperLinkEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPSContainerLnk, cxDBLookupComboBox, dxPScxCommon,
  cxDropDownEdit, cxMemo, dxSkinscxPCPainter, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxExtDBEditorLnks,
  dxScrollbarAnnotations;

type
  TfrmPolicyChangeLog = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton3: TToolButton;
    gvPolicyCL: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvPolicyCLPolicyID: TcxGridDBColumn;
    gvPolicyCLLoggedInDate: TcxGridDBColumn;
    gvPolicyCLLoggedInBy: TcxGridDBColumn;
    gvPolicyCLContact: TcxGridDBColumn;
    gvPolicyCLMain_Dept: TcxGridDBColumn;
    gvPolicyCLSub_Dept: TcxGridDBColumn;
    gvPolicyCLPolicy_Title: TcxGridDBColumn;
    gvPolicyCLPolicy_Desc: TcxGridDBColumn;
    gvPolicyCLPolicy_Link: TcxGridDBColumn;
    gvPolicyCLPolicyImp_Date: TcxGridDBColumn;
    gvPolicyCLPolicyImp_By: TcxGridDBColumn;
    gvPolicyCLPolicy_FollowUpDate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    btnCollapseGrid: TToolButton;
    btnExpandGrid: TToolButton;
    ToolButton4: TToolButton;
    dxComponentPrinter1Link2: TdxGridReportLink;
    gvPolicyCLPolicy_Type: TcxGridDBColumn;
    gvPolicyCLPolicy_Sort: TcxGridDBColumn;
    procedure gvPolicyCLPolicy_LinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvPolicyCLKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvPolicyCLCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvPolicyCLColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvPolicyCLEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvPolicyCLEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnCollapseGridClick(Sender: TObject);
    procedure btnExpandGridClick(Sender: TObject);
    procedure gvPolicyCLMain_DeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvPolicyCLSub_DeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
  private
    { Private declarations }
    function VarNullToString(varValue: Variant):String;
  public
    { Public declarations }
    sPolicyID, sFilePath, sShortCut, sMDept, sSDept, sAllowProcess : String;
    bAdmin : Boolean;
  end;

var
  frmPolicyChangeLog: TfrmPolicyChangeLog;

implementation
uses
  udmLeads, ugasBinder;

{$R *.dfm}

procedure TfrmPolicyChangeLog.btnCancelClick(Sender: TObject);
begin
  inherited;

  dmLeads.qryPolicyCL.Cancel;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;

end;

procedure TfrmPolicyChangeLog.btnCollapseGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(cxGrid1Level1.GridView).ViewData.Collapse(true);
end;

procedure TfrmPolicyChangeLog.btnExpandGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(cxGrid1Level1.GridView).ViewData.Expand(true);
end;

procedure TfrmPolicyChangeLog.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmPolicyChangeLog.btnPostClick(Sender: TObject);
begin
  inherited;

  with dmLeads.qryPolicyCL do begin
    if (State = dsInsert) or (State = dsEdit) then begin
      with dmLeads.qryPolicyCL do begin
        Edit;
        Post;
      end;
    end;
  end;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;

end;

procedure TfrmPolicyChangeLog.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1Link2.ReportTitle.Text := 'Document Manager';
  dxComponentPrinter1.Preview(True,nil);
end;

procedure TfrmPolicyChangeLog.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Document Manager';
  dxComponentPrinter1.Print(True, nil, nil);
end;

procedure TfrmPolicyChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '1.1c';
  inherited;

end;

procedure TfrmPolicyChangeLog.FormShow(Sender: TObject);
begin
  inherited;

  with dmLeads.qryPolicyCL do begin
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
    if FileExists(sFilePath) then begin
      sShortCut := 'P:\Process Improvement\Docs\' + sPolicyID+ '.pdf';
      with dmLeads.ADOCommand1 do begin
        CommandText := 'UPDATE ChangeLog_Policy SET Policy_Link = '''+sShortCut+''' WHERE PolicyID LIKE '''+sPolicyID+''' ';
        Execute;
      end;
    end;
    Next;
    end;
  end;

      // set filter
    with gvPolicyCL.DataController.Filter do begin
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvPolicyCLMain_Dept, foEqual, 'Sales', 'Sales');
      Active := True;
    end;

  with dmLeads.qryAllowLeads do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllowProcess := VarNullToString(FieldValues['AllowProcess']);
    if sAllowProcess = 'True' then bAdmin := True;
  end;

  // Open Datasets
  dmLeads.qryPolicyCL.Close;
  dmLeads.qryPolicyCL.Open;

  dmLeads.qryMDept.Open;
  dmLeads.qrySDept.Open;

  Screen.Cursor := crArrow;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmPolicyChangeLog.gvPolicyCLCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmPolicyChangeLog.gvPolicyCLColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmPolicyChangeLog.gvPolicyCLEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;

  if (gvPolicyCL.Controller.FocusedRowIndex = -1) then begin
   if ((AItem <> gvPolicyCLPolicyID) AND (AItem <> gvPolicyCLMain_Dept) AND (AItem <> gvPolicyCLLoggedInDate) AND (AItem <> gvPolicyCLLoggedInBy) AND
     (AItem <> gvPolicyCLPolicy_Link)) then AAllow := True else AAllow := False;
  end;

  if (gvPolicyCL.Controller.FocusedRowIndex > -1) then begin
    if ((AItem = gvPolicyCLPolicy_FollowUpDate) OR (AItem = gvPolicyCLPolicy_Link) OR (AItem = gvPolicyCLPolicy_Sort)) then AAllow := True else AAllow := False;
  end;

  if ((gvPolicyCL.Controller.FocusedRowIndex > -1) AND (bAdmin = True)) then begin
    if ((AItem <> gvPolicyCLPolicyID) AND (AItem <> gvPolicyCLLoggedInDate) AND (AItem <> gvPolicyCLLoggedInBy) AND (AItem <> gvPolicyCLMain_Dept) AND (AItem <> gvPolicyCLSub_Dept) AND
     (AItem <> gvPolicyCLPolicy_Link)) then AAllow := True else AAllow := False;
  end;
  

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmPolicyChangeLog.gvPolicyCLEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_Down) or (key = VK_Up) then
    Abort;
end;

procedure TfrmPolicyChangeLog.gvPolicyCLKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvPolicyCL.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmPolicyChangeLog.gvPolicyCLMain_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
//  sMDept := DisplayValue;
end;

procedure TfrmPolicyChangeLog.gvPolicyCLPolicy_LinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmPolicyChangeLog.gvPolicyCLSub_DeptPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
//  sSDept := DisplayValue;
//    with dmLeads.qrySDept do begin
//      Close;
//      Sql.Clear;
//      Sql.Add('SELECT * ');
//      Sql.Add('FROM ErrorSubDepartments ');
//      Sql.Add('WHERE Description = '''+sSDept+''' ');
//      Open;
//    end;
end;

function TfrmPolicyChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
