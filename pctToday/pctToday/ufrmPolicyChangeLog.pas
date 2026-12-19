unit ufrmPolicyChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics, ShellAPI,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxHyperLinkEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPSContainerLnk, cxDBLookupComboBox, dxPScxCommon,
  cxDropDownEdit, cxMemo, dxSkinscxPCPainter, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, cxGridExportLink,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, System.ImageList, Vcl.ImgList, cxImageList, System.Actions,
  Vcl.ActnList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxUIAClasses;

type
  TfrmPolicyChangeLog = class(TPCTSecureForm)
    tvPolicy: TcxGridDBTableView;
    lvPolicy: TcxGridLevel;
    grdPolicy: TcxGrid;
    tvPolicyPolicyID: TcxGridDBColumn;
    tvPolicyLoggedInDate: TcxGridDBColumn;
    tvPolicyLoggedInBy: TcxGridDBColumn;
    tvPolicyContact: TcxGridDBColumn;
    tvPolicyMain_Dept: TcxGridDBColumn;
    tvPolicySub_Dept: TcxGridDBColumn;
    tvPolicyPolicy_Title: TcxGridDBColumn;
    tvPolicyPolicy_Desc: TcxGridDBColumn;
    tvPolicyPolicy_Link: TcxGridDBColumn;
    tvPolicyPolicyImp_Date: TcxGridDBColumn;
    tvPolicyPolicyImp_By: TcxGridDBColumn;
    tvPolicyPolicy_FollowUpDate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxGridReportLink;
    tvPolicyPolicy_Type: TcxGridDBColumn;
    tvPolicyPolicy_Sort: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    cxImageList1: TcxImageList;
    dsPolicy: TDataSource;
    pnlToolBar: TPanel;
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
    pmFile: TPopupMenu;
    FileStatus1: TMenuItem;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    ToolButton5: TToolButton;
    btnAdmin: TToolButton;
    datPolicy: TFDQuery;
    qryAllowLeads: TFDQuery;
    updCommand: TFDCommand;
    procedure tvPolicyPolicy_LinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPolicyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvPolicyCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvPolicyColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvPolicyEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvPolicyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnCollapseGridClick(Sender: TObject);
    procedure btnExpandGridClick(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FileStatus1Click(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sPolicyID, sFilePath, sShortCut, sMDept, sSDept, sAllowProcess : String;
    bAdmin : Boolean;
  end;

var
  frmPolicyChangeLog: TfrmPolicyChangeLog;

implementation

uses udmPctToday, ugasBinder, ufrmFileInfo;

{$R *.dfm}

procedure TfrmPolicyChangeLog.acCancelExecute(Sender: TObject);
begin
  inherited;
  datPolicy.Cancel;
end;

procedure TfrmPolicyChangeLog.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datPolicy.State in [dsInsert, dsEdit] then datPolicy.Post;
end;

procedure TfrmPolicyChangeLog.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datPolicy.Active and (datPolicy.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPolicyChangeLog.btnCollapseGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvPolicy.GridView).ViewData.Collapse(true);
end;

procedure TfrmPolicyChangeLog.btnExpandGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvPolicy.GridView).ViewData.Expand(true);
end;

procedure TfrmPolicyChangeLog.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPolicy, False, True, True, 'xls');
  end;
end;

procedure TfrmPolicyChangeLog.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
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

procedure TfrmPolicyChangeLog.FileStatus1Click(Sender: TObject);
var
  iIdx: integer;
  sFileName : String;
  frmFileInfo : TfrmFileInfo;
begin
  inherited;
  iIdx := tvPolicy.Controller.SelectedRecords[0].RecordIndex;
  sFileName := VarToStr(tvPolicy.DataController.GetValue(iIdx, tvPolicyPolicy_Link.Index));
  if Length(sFileName) > 0 then
  begin
    frmFileInfo := TfrmFileInfo.Create(Self);
    try
      frmFileInfo.FileName := sFileName;
      frmFileInfo.ShowModal;
    finally
      frmFileInfo.Release;
    end;
  end;
end;

procedure TfrmPolicyChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '1.1i';
  inherited;
end;

procedure TfrmPolicyChangeLog.FormShow(Sender: TObject);
begin
  inherited;

  qryAllowLeads.Close;
  qryAllowLeads.ParamByName('UserID').AsString := gasBinder.UserID;
  qryAllowLeads.Open();
  sAllowProcess := VarToStr(qryAllowLeads.FieldValues['AllowProcess']);
  if sAllowProcess = 'True' then bAdmin := True;
  qryAllowLeads.Close;

  if bAdmin then tvPolicy.NewItemRow.Visible := True;

  datPolicy.Close;
  datPolicy.Open;

  while not datPolicy.eof do
  begin
    sPolicyID := VarToStr(datPolicy.FieldByName('PolicyID').AsString);
    sFilePath := '\\PCT-FS1\PCT Public Share\Process Improvement\Docs\' +sPolicyID+'.pdf';
    if FileExists(sFilePath) then
    begin
      sShortCut := '\\PCT-FS1\PCT Public Share\Process Improvement\Docs\' + sPolicyID+ '.pdf';
      with updCommand do
      begin
        CommandText.text := 'UPDATE ChangeLog_Policy SET Policy_Link = '''+sShortCut+''' WHERE PolicyID LIKE '''+sPolicyID+''' ';
        Execute;
      end;
    end;
    Next;
    datPolicy.Next;
  end;

  datPolicy.Close;
  datPolicy.Open;

  Screen.Cursor := crDefault;
end;

procedure TfrmPolicyChangeLog.tvPolicyCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmPolicyChangeLog.tvPolicyColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmPolicyChangeLog.tvPolicyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvPolicyPolicy_Link) then AAllow := True;
  if (tvPolicy.Controller.FocusedRowIndex = -1) then AAllow := True;
  if (btnAdmin.Down = True) then AAllow := True;
end;

procedure TfrmPolicyChangeLog.tvPolicyEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_Down) or (key = VK_Up) then Abort;
end;

procedure TfrmPolicyChangeLog.tvPolicyKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvPolicy.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmPolicyChangeLog.tvPolicyPolicy_LinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

end.

