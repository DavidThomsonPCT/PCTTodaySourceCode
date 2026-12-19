//Title: Check Contractors
//Checks to see if there are any contractors in the PCJobData table that are not
//in the Contractor table.  If any are found, they are displayed.
unit ufrmCheckContractors;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  DB, ADODB, cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxCustomData, cxVariants, cxCalendar, cxGraphics, Menus, JvMenus,
  ComCtrls, ToolWin, JvComponent, JvComputerInfoEx, dxPSCore, dxPScxCommon,
  uPCTSecureForm, cxStyles, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxSkinsCore, dxSkinscxPCPainter, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPScxExtDBEditorLnks;

type
  TfrmContractorCheck = class(TPCTSecureForm)
    grdContractorCheckDBTableView1: TcxGridDBTableView;
    grdContractorCheckLevel1: TcxGridLevel;
    grdContractorCheck: TcxGrid;
    grdContractorCheckDBTableView1Contractor: TcxGridDBColumn;
    grdContractorCheckDBTableView1Job_Name: TcxGridDBColumn;
    grdContractorCheckDBTableView1JobNum: TcxGridDBColumn;
    grdContractorCheckDBTableView1Sales_Initial: TcxGridDBColumn;
    grdContractorCheckDBTableView1Approved_Sales: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnRefreshGrid: TToolButton;
    ToolButton4: TToolButton;
    btnPrintGrid: TToolButton;
    btnPrintPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton9: TToolButton;
    btnCollapseGrid: TToolButton;
    btnExpandGrid: TToolButton;
    JvPopupMenu1: TJvPopupMenu;
    ExpandGrid1: TMenuItem;
    CollapseGrid1: TMenuItem;
    Refresh1: TMenuItem;
    ChangeName1: TMenuItem;
    Exit1: TMenuItem;
    AddtoContractorTable1: TMenuItem;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton1: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdContractorCheckDBTableView1ContractorCustomDrawFooterCell(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure Exit1Click(Sender: TObject);
    procedure Refresh1Click(Sender: TObject);
    procedure btnCollapseGridClick(Sender: TObject);
    procedure btnExpandGridClick(Sender: TObject);
    procedure CollapseGrid1Click(Sender: TObject);
    procedure ExpandGrid1Click(Sender: TObject);
    procedure ChangeName1Click(Sender: TObject);
    procedure grdContractorCheckDBTableView1MouseUp(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure AddtoContractorTable1Click(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPrintGridClick(Sender: TObject);
    procedure btnPrintPreviewClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    bChangesMade: Boolean;
  end;

var
  frmContractorCheck: TfrmContractorCheck;

implementation

uses
  ufrmChangeOrphanSpelling, uHandleQuotes, udmLeads, uGasBinder,
  ufrmLeads;

{$R *.dfm}

(*******************************************************************************
Function: FormShow
  Opens qryContractorCheck and qryContractorCount.  Also sets bChangesMade to
  False.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorCheck.FormShow(Sender: TObject);
begin
  inherited;
  try
    Screen.Cursor:= crSQLWait;
    with dmLeads.qryExtraQry2 do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT COUNT (DISTINCT Contractor) FROM PCJobData ' +
            'WHERE (Contractor NOT IN ' +
            '(SELECT DISTINCT Name FROM Contractor)) ' +
            'OR (Contractor IS NULL)');
      Open;
    end;    // with

    with dmLeads.qryExtraQry do begin
      Close;
      SQL.Clear;
      SQL.Add('select contractor, job_name, jobnum, sales_initial, approved_sales ' +
            'from pcjobdata ' +
            'left join contractor on contractor.name = pcjobdata.[contractor] ' +
            'where pcjobdata.[contractor] not in (select contractor.Name from contractor) ' +
            'or pcjobdata.Contractor is Null');
      Open;
    end;    // with
    //qryContractorCheck.Open;
    //qryContractorCount.Open;
    bChangesMade:= False;
  finally
    Screen.Cursor:= crArrow;
  end;
end;

(*******************************************************************************
Function: FormClose
  Closes qryContractorCheck and qryContractorCount.  Also, if necessary,
  refreshes the Main grid.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorCheck.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  {qryContractorCheck.Close;
  qryContractorCount.Close;}
  dmLeads.qryExtraQry.Close;
  dmLeads.qryExtraQry2.Close;
  if bChangesMade then begin
    self.Hide;
    frmLeads.btnRefreshGrid.Click;
  end;
end;

(*******************************************************************************
Function: grdContractorCheckDBTableView1ContractorCustomDrawFooterCell
  Sets the group footer count to the number of orphan contractors, not the
  number of records.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorCheck.grdContractorCheckDBTableView1ContractorCustomDrawFooterCell(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  AViewInfo.Text:= dmLeads.qryExtraQry2.Fields[0].AsString;
end;

(*******************************************************************************
Function: Exit1Click
  Right-Click routine that closes the form.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorCheck.Exit1Click(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

(*******************************************************************************
Function: Refresh1Click
  Right-Click routine that refreshes the data on the form.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorCheck.Refresh1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor:= crSQLWait;
  with dmLeads.qryExtraQry do begin
    Close;
    Open;
  end;    // with
  with dmLeads.qryExtraQry2 do begin
    Close;
    Open;
  end;    // with
  Screen.Cursor:= crArrow;
end;

(*******************************************************************************
Function: btnCollapseGridClick
  Collapses the view of the grid.

Parameters:
  none

Returns:
  none

See Also:
  <CollapseGrid1Click>
*******************************************************************************)
procedure TfrmContractorCheck.btnCollapseGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(grdContractorCheckLevel1.GridView).ViewData.Collapse(true);
end;

(*******************************************************************************
Function: btnExpandGridClick
  Expands the view of the grid.

Parameters:
  none

Returns:
  none

See Also:
  <ExpandGrid1Click>
*******************************************************************************)
procedure TfrmContractorCheck.btnExpandGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(grdContractorCheckLevel1.GridView).ViewData.Expand(true);
end;

(*******************************************************************************
Function: CollapseGrid1Click
  Collapses the view of the grid.

Parameters:
  none

Returns:
  none

See Also:
  <btnCollapseGridClick>
*******************************************************************************)
procedure TfrmContractorCheck.CollapseGrid1Click(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(grdContractorCheckLevel1.GridView).ViewData.Collapse(true);
end;

(*******************************************************************************
Function: ExpandGrid1Click
  Expands the view of the grid.

Parameters:
  none

Returns:
  none

See Also:
  <btnExpandGridClick>
*******************************************************************************)
procedure TfrmContractorCheck.ExpandGrid1Click(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(grdContractorCheckLevel1.GridView).ViewData.Expand(true);
end;

(*******************************************************************************
Function: ChangeName1Click
  Right-Click routine that calls up the change splling form for orphan
  contractors.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorCheck.ChangeName1Click(Sender: TObject);
var
  RecordID: Integer;
  SelectedContractor: String;
begin
  inherited;
  try
    if frmChangeOrphanSpelling = nil then
      Application.CreateForm(TfrmChangeOrphanSpelling, frmChangeOrphanSpelling);

    if grdContractorCheckDBTableView1.Controller.SelectedRecordCount < 1 then
      exit;
    RecordID:= grdContractorCheckDBTableView1.Controller.SelectedRecords[0].RecordIndex;
    SelectedContractor:= grdContractorCheckDBTableView1.DataController.GetValue(RecordID, grdContractorCheckDBTableView1Contractor.Index);
  
    //view name change form.
    //cxGrid1DBTableView1.Columns[HitColumn].
    frmChangeOrphanSpelling.edtCurrentSpelling.Text:= SelectedContractor;
    frmChangeOrphanSpelling.ShowModal;
  finally
  	// free resources
    FreeAndNil(frmChangeOrphanSpelling);
  end;  // try/finally
end;

(*******************************************************************************
Function: grdContractorCheckDBTableView1MouseUp
  Checks to see if the mouse button pushed is a right click.  If so, opens the
  right click menu JvPopupMenu1.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorCheck.grdContractorCheckDBTableView1MouseUp(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
var
  MousePosition: TPoint;
begin
  inherited;
  if Button = mbRight then begin
    GetCursorPos(MousePosition);
    JvPopupMenu1.Popup(MousePosition.X,MousePosition.Y);
  end;
end;

(*******************************************************************************
Function: btnRefreshGridClick
  Refreshes the grid by calling Refresh1Click

Parameters:
  none

Returns:
  none

See Also:
  <Refresh1Click>
*******************************************************************************)
procedure TfrmContractorCheck.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  Refresh1Click(self);
end;

(*******************************************************************************
Function: AddtoContractorTable1Click
  Right-Click routine that adds an orphan contractor to the contractor table.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorCheck.AddtoContractorTable1Click(Sender: TObject);
var
  RecordID: Integer;
  SelectedContractor: String;
  sStatement: String;
  Cursor: Pointer;
begin
  inherited;
  if grdContractorCheckDBTableView1.Controller.SelectedRecordCount < 1 then
    exit;
  RecordID:= grdContractorCheckDBTableView1.Controller.SelectedRecords[0].RecordIndex;
  SelectedContractor:= grdContractorCheckDBTableView1.DataController.GetValue(RecordID, grdContractorCheckDBTableView1Contractor.Index);
  if MessageDlg('Are you sure you want to add ''' + SelectedContractor +
                ''' to the contractor table?',MtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
    sStatement:= ('INSERT INTO Contractor (Name, LastUpdateOn, LastUpdateBy) VALUES(''' +
                               HandleQuotes(SelectedContractor) + ''',''' +
                               DateTimeToStr(Now) + ''',''' + GASBinder.UserID + ''')');
    with dmLeads.ADOCommand1 do begin //dbMPCS.Execute(sStatement, nil, False, Cursor);
      CommandText:= sStatement;
      Execute;
    end;
    bChangesMade:= True;
    MessageDlg('Contractor successfully added to the contractor table',MtInformation, [mbOK], 0);
  end;
end;

(*******************************************************************************
Function: btnConfigureReportClick
  Calls built in report designer.  For customizing the look of the printed
  report

Parameters:
  none

Returns:
  none

See Also:
  <btnPrintGridClick>, <btnPrintPreviewClick>, <btnPageSetupClick>
*******************************************************************************)
procedure TfrmContractorCheck.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.DesignReport(nil);
end;

(*******************************************************************************
Function: btnPrintGridClick
  Prints the grid

Parameters:
  none

Returns:
  none

See Also:
  <btnConfigureReportClick>, <btnPrintPreviewClick>, <btnPageSetupClick>
*******************************************************************************)
procedure TfrmContractorCheck.btnPrintGridClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True,nil,nil);
end;

(*******************************************************************************
Function: btnPrintPreviewClick
  Shows the grid as it will be printed.

Parameters:
  none

Returns:
  none

See Also:
  <btnConfigureReportClick>, <btnPrintGridClick>, <btnPageSetupClick>
*******************************************************************************)
procedure TfrmContractorCheck.btnPrintPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(true, nil);
end;

(*******************************************************************************
Function: btnPageSetupClick
  Sets page defaults. Paper size, margins, etc.

Parameters:
  none

Returns:
  none

See Also:
  <btnConfigureReportClick>, <btnPrintGridClick>, <btnPrintPreviewClick>
*******************************************************************************)
procedure TfrmContractorCheck.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmContractorCheck.FormCreate(Sender: TObject);
begin
  FormRev:= '1.00';
  inherited;
end;

procedure TfrmContractorCheck.mitmAboutClick(Sender: TObject);
begin
  frmLeads.mitmAboutClick(Sender);
end;

end.
