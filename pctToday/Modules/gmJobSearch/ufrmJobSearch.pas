unit ufrmJobSearch;

interface

uses
  Winapi.Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, StdCtrls, Mask, DBCtrls, cxGraphics,
  dxSkinsCore, cxDBEdit, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, JvGIF, System.UITypes,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxLabel, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxExtDBEditorLnks, JvXPCore, JvXPButtons, cxPC, Vcl.Buttons, cxMemo,
  cxRichEdit, dxScrollbarAnnotations, cxCurrencyEdit, Data.Win.ADODB,
  cxCustomListBox, cxListBox, cxCheckBox, Datasnap.DBClient, Datasnap.Provider,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses,
  cxHyperLinkEdit;

type
  TfrmJobSearch = class(TPCTSecureForm)
    pnlSearchResults: TJvCaptionPanel;
    ToolBar2: TToolBar;
    btnOutsideServices: TToolButton;
    tvSearchResults: TcxGridDBTableView;
    lvSearchResults: TcxGridLevel;
    grdSearchResults: TcxGrid;
    tvSearchResultsJobNum: TcxGridDBColumn;
    tvSearchResultsBuyer: TcxGridDBColumn;
    tvSearchResultsOwner: TcxGridDBColumn;
    tvSearchResultsJob_Name: TcxGridDBColumn;
    tvSearchResultsContractor: TcxGridDBColumn;
    tvSearchResultsStreet_Num: TcxGridDBColumn;
    tvSearchResultsStreet_Name: TcxGridDBColumn;
    tvSearchResultsJob_Location: TcxGridDBColumn;
    tvSearchResultsctjobid: TcxGridDBColumn;
    tvSearchResultsPart: TcxGridDBColumn;
    tvSearchResultssales_initial: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    btnErrors: TToolButton;
    tvSearchResultsSales_Class: TcxGridDBColumn;
    ToolButton7: TToolButton;
    tvSearchResultsLot_Num: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pcSearch: TcxPageControl;
    tsJobSearch: TcxTabSheet;
    tsJobLink: TcxTabSheet;
    pnlSearchCriteria: TJvCaptionPanel;
    lblJob_Num: TLabel;
    lblBuyer: TLabel;
    lblOwner: TLabel;
    lblJob_Name: TLabel;
    lblContractor: TLabel;
    lblStreet_Num: TLabel;
    lblStreet_Name: TLabel;
    lblJob_Location: TLabel;
    lblSalesInitial: TLabel;
    cbContractor: TcxDBLookupComboBox;
    tvSearchResultsLinkedCount: TcxGridDBColumn;
    Label1: TLabel;
    edtSearchAll: TEdit;
    btnClearSearchAll: TJvXPToolButton;
    tvSearchResultsJoblinkID: TcxGridDBColumn;
    edOwner: TcxTextEdit;
    edJob_Name: TcxTextEdit;
    edBuyer: TcxTextEdit;
    edStreet_Num: TcxTextEdit;
    edStreet_Name: TcxTextEdit;
    cbSalesInitial: TcxComboBox;
    cbJobLocation: TcxComboBox;
    pnlLinkedJobs: TJvCaptionPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    lbLinked: TLabel;
    edtStreetNumber: TEdit;
    edtStreetName: TEdit;
    edtJobLocation: TEdit;
    edtJobNumber: TEdit;
    btnLinkResults: TButton;
    pnlLinkResults: TJvCaptionPanel;
    datLinkID: TADODataSet;
    qryLinkResults: TADODataSet;
    qryLinkResultsID: TBCDField;
    qryLinkResultsJobNum: TFloatField;
    qryLinkResultsPart: TWideStringField;
    qryLinkResultsJobNumPart: TWideStringField;
    qryLinkResultsStreet_Num: TWideStringField;
    qryLinkResultsStreet_Name: TWideStringField;
    qryLinkResultsJob_Location: TWideStringField;
    qryLinkResultsLinkID: TIntegerField;
    qryLinkResultsLinked: TIntegerField;
    qryLinkResultsContractor: TWideStringField;
    qryLinkResultsSales_Initial: TWideStringField;
    dspLinkResults: TDataSetProvider;
    cdsLinkResults: TClientDataSet;
    dsLinkResults: TDataSource;
    qryJobInfo: TADODataSet;
    datLinkedJobs: TADODataSet;
    qryLinkResultsBuyer: TWideStringField;
    qryLinkResultsOwner: TWideStringField;
    grdLinkResults: TcxGrid;
    tvLinkResults: TcxGridDBTableView;
    tvLinkResultsID: TcxGridDBColumn;
    tvLinkResultsJobNum: TcxGridDBColumn;
    tvLinkResultsPart: TcxGridDBColumn;
    tvLinkResultsJobNumPart: TcxGridDBColumn;
    tvLinkResultsContractor: TcxGridDBColumn;
    tvLinkResultsStreet_Num: TcxGridDBColumn;
    tvLinkResultsStreet_Name: TcxGridDBColumn;
    tvLinkResultsJob_Location: TcxGridDBColumn;
    tvLinkResultsSales_Initial: TcxGridDBColumn;
    tvLinkResultsLinkID: TcxGridDBColumn;
    tvLinkResultsLinked: TcxGridDBColumn;
    lvLinkResults: TcxGridLevel;
    tvLinkResultsBuyer: TcxGridDBColumn;
    tvLinkResultsOwner: TcxGridDBColumn;
    qryLinkResultsJob_Name: TWideStringField;
    tvLinkResultsJob_Name: TcxGridDBColumn;
    btnLink: TButton;
    dxComponentPrinter2: TdxComponentPrinter;
    dxComponentPrinter2Link1: TdxGridReportLink;
    delSingleLinks: TADOCommand;
    Label6: TLabel;
    edLot_Num: TcxTextEdit;
    tvSearchResultsJobFolderLink: TcxGridDBColumn;
    Label7: TLabel;
    edProjectName: TcxTextEdit;
    tvSearchResultsProjectName: TcxGridDBColumn;
    edJob_Num: TcxTextEdit;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSearch: TToolButton;
    btnClear: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapase: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton5: TToolButton;
    btnJobPictures: TToolButton;
    ToolButton6: TToolButton;
    Image2: TImage;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure edStreet_NameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnClearClick(Sender: TObject);
    procedure tvSearchResultsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnOutsideServicesClick(Sender: TObject);
    procedure tvSearchResultsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnJobPicturesClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    function VarNullToZero(varValue: Variant):String;
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure tvSearchResultsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSearchResultsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvSearchResultsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvSearchResultsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelClick(Sender: TObject);
    procedure edtSearchAllKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDupJobNumPropertiesEditValueChanged(Sender: TObject);
    procedure edDupStreetNumPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnClearSearchAllClick(Sender: TObject);
    procedure tvLinkResultsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLinkResultsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure btnLinkResultsClick(Sender: TObject);
    procedure edtJobNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtStreetNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnLinkClick(Sender: TObject);
    procedure tvSearchResultsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure pcSearchChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FLinkID: integer;
    procedure GetMatchingJobs;
  public
    { Public declarations }
   sJobID, sJobNum, sCheckCount : String;
   bAdmin, bDupSearch : Boolean;
  end;

var
  frmJobSearch: TfrmJobSearch;

implementation
uses udmJobSearch, ufrmJobInfo, ufrmResultsWo, ufrmDocumentViewer, udmGasBinder, uGasBinder,
  ufrmLinkedJobs;

{$R *.dfm}

type
  // A custom DragObject - our controls require it to be inherited from TDragControlObject
  // ot better from TcxDragControlObject (cxControls.pas) that is derived from TDragControlObject
  TcxDragCellControlObject = class(TcxDragControlObject)
  public
    DragRecord: Integer;
    DragItem: Integer;
    // You may also wish to replace these properties by a single one - to store the cell value
    // in the DragControl, instead of fetching in in the target control's OnDragDrop event handler
    // e.g.   DragValue: Variant;
  end;

procedure TfrmJobSearch.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmJobSearch.qryResults.Cancel;

  bAdmin            := False;
  frmJobSearch.Caption := 'Job Search';
end;

procedure TfrmJobSearch.btnClearClick(Sender: TObject);
begin
  inherited;
      with dmJobsearch.qrySearch do begin
//           ClearFields;
      end;
     dmJobSearch.qryResults.Close;
     btnOutsideServices.Enabled := False;
     btnErrors.Enabled := False;
     btnJobPictures.Enabled := False;

     frmJobSearch.Caption := 'Job Search';
     bAdmin := False;
end;

procedure TfrmJobSearch.btnClearSearchAllClick(Sender: TObject);
begin
  inherited;
  edtSearchAll.Clear;
end;

procedure TfrmJobSearch.btnOutsideServicesClick(Sender: TObject);
var
  iRecordID : integer; sJobID : String;
begin
  inherited;
  try
    Screen.Cursor:= crSQLWait;
    if frmResultsWO = nil then
    Application.CreateForm(TfrmResultsWO, frmResultsWO);

    with frmResultsWO do begin
      iRecordID    := tvSearchResults.Controller.SelectedRecords[0].RecordIndex;
      sJobID       := tvSearchResults.DataController.GetValue(iRecordID, tvSearchResultsctJobID.Index);
      sJobNum      := tvSearchResults.DataController.GetValue(iRecordID, tvSearchResultsJobNum.Index);
      ShowModal;
    end;
  finally
    // free resources
    FreeAndNil(frmResultsWO);
    Screen.Cursor:= crArrow;
    btnOutsideServices.Enabled := False;
    btnErrors.Enabled := False;
  end  // try/finally
end;

procedure TfrmJobSearch.btnGoldenKeyClick(Sender: TObject);
begin
  inherited;
  frmJobSearch.Caption := 'Job Search - Admin';
  bAdmin := True;
end;

procedure TfrmJobSearch.btnSearchClick(Sender: TObject);
var
  tStart, tStop : TTime; sStreetName, sJobName, sBuyer, sOwner : String;
begin
  inherited;

  tStart := Time;
  Screen.Cursor := crHourGlass;

  if pcSearch.ActivePageIndex = 0 then
  begin

    btnJobPictures.Enabled := False;
    sStreetName := '%' + edStreet_Name.Text + '%';
    sJobName    := '%' + edJob_Name.Text + '%';
    sBuyer      := '%' + edBuyer.Text + '%';
    sOwner      := '%' + edOwner.Text + '%';

    with dmJobsearch.qryresults do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT  PD.ID, PD.JobNum, PD.Part, PD.Lot_Num, PD.Sales_Class, PD.Buyer, PD.Owner, PD.Job_Name, PD.Contractor, ');
      SQL.Add('CTL.Street_Num, CTL.Street_Name, PD.Job_Location, PD.sales_initial, PD.JobFolderLink, PP.ProjectName ');
      SQL.Add('	,(SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END ');
      SQL.Add('	  FROM LinkedJobs ');
      SQL.Add('	  WHERE LinkID IN (SELECT LinkID FROM LinkedJobs WHERE JobID = PD.ID)) AS LinkedCount ');
      SQL.Add('FROM pcJobData as PD ');
      SQL.Add(' INNER JOIN customteamlog as CTL on PD.ID = CTL.jobnum ');
      SQL.Add(' LEFT OUTER JOIN ProductProjects as PP on PP.ID = PD.ProjectID ');
      SQL.Add('WHERE PD.JobNum LIKE ''%'+edJob_Num.Text+'%'' ');
      SQL.Add(' AND COALESCE(PD.Sales_Initial,'''') LIKE ''%'+cbSalesInitial.Text+'%'' ');
      SQL.Add(' AND COALESCE(PD.Contractor,'''') LIKE ''%'+cbContractor.Text+'%'' ');
      SQL.Add(' AND COALESCE(PD.Job_Name,'''') LIKE ''%'+edJob_Name.Text+'%'' ');
      SQL.Add(' AND COALESCE(PD.Buyer,'''') LIKE ''%'+edBuyer.Text+'%'' ');
      SQL.Add(' AND COALESCE(PD.Owner,'''') LIKE ''%'+edOwner.Text+'%'' ');
      SQL.Add(' AND COALESCE(CTL.Street_Num,'''') LIKE '''+edStreet_Num.Text+'%'' ');
      SQL.Add(' AND COALESCE(CTL.Street_Name,'''') LIKE ''%'+edStreet_Name.Text+'%'' ');
      SQL.Add(' AND COALESCE(PD.Job_Location,'''') LIKE ''%'+cbJobLocation.Text+'%'' ');
      SQL.Add(' AND COALESCE(PD.Lot_Num,'''') LIKE ''%'+edLot_Num.Text+'%'' ');
      SQL.Add(' AND COALESCE(PP.ProjectName,'''') LIKE ''%'+edProjectName.Text+'%'' ');
      Open;
    end;
  end;

  tStop := Time;
  ShowStatusMsg('Search completed in ' + FormatDateTime('s.z', tStop - tStart) + ' seconds.');
  Screen.Cursor := crArrow;
  btnOutsideServices.Enabled := False;
  btnErrors.Enabled := False;

  if tvSearchResults.ViewData.RowCount > 0 then btnJobPictures.Enabled := True;
end;

procedure TfrmJobSearch.btnJobPicturesClick(Sender: TObject);
var
  frmDocumentViewer :TfrmDocumentViewer;
begin
  inherited;
  frmDocumentViewer := TfrmDocumentViewer.Create(Self);
  try
    frmDocumentViewer.JobNum := StrToIntDef(edJob_Num.Text,0);
    frmDocumentViewer.ShowModal;
  finally
    frmDocumentViewer.Release;
  end;
end;

procedure TfrmJobSearch.btnLinkClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;

  if FLinkID = 0 then
  begin
    datLinkID.Close;
    datLinkID.Open;
    datLinkID.Insert;
    datLinkID.FieldByName('LinkDate').AsDateTime := Now;
    datLinkID.Post;
    FLinkID := datLinkID.FieldByName('LinkID').AsInteger; // New Link
    datLinkID.Close;
  end;

  if not(datLinkedJobs.Active) then datLinkedJobs.Open;

  if not(datLinkedJobs.Locate('JobID',qryJobInfo.FieldByName('ID').AsInteger,[])) then
  begin
    datLinkedJobs.Insert;
    datLinkedJobs.FieldByName('LinkID').AsInteger := FLinkID;
    datLinkedJobs.FieldByName('JobID').AsInteger := qryJobInfo.FieldByName('ID').AsInteger;
    datLinkedJobs.Post;
  end;

  try
    cdsLinkResults.DisableControls;
    cdsLinkResults.Filter := 'Linked = 1';
    cdsLinkResults.Filtered := True;
    cdsLinkResults.First;
    while not cdsLinkResults.eof do
    begin
      if not(datLinkedJobs.Locate('JobID',cdsLinkResults.FieldByName('ID').AsInteger,[])) then
      begin
        datLinkedJobs.Insert;
        datLinkedJobs.FieldByName('LinkID').AsInteger := FLinkID;
        datLinkedJobs.FieldByName('JobID').AsInteger := cdsLinkResults.FieldByName('ID').AsInteger;
        datLinkedJobs.Post;
      end;

      cdsLinkResults.Next;
    end;

  finally
    cdsLinkResults.Filtered := False;
    cdsLinkResults.EnableControls;
  end;

  cdsLinkResults.DisableControls;
  cdsLinkResults.Filter := 'LinkID <> 0 AND Linked = 0';
  cdsLinkResults.Filtered := True;
  cdsLinkResults.First;
  while not cdsLinkResults.eof do
  begin
    if (datLinkedJobs.Locate('JobID',cdsLinkResults.FieldByName('ID').AsInteger,[])) then
      datLinkedJobs.Delete;

    cdsLinkResults.Next;
  end;
  delSingleLinks.Execute;
  cdsLinkResults.Filtered := False;
  GetMatchingJobs;
  cdsLinkResults.EnableControls;

  Screen.Cursor := crDefault;

end;

procedure TfrmJobSearch.btnLinkResultsClick(Sender: TObject);
begin
  inherited;
  GetMatchingJobs;
end;

procedure TfrmJobSearch.edDupJobNumPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  bDupSearch := True;
//  btnSearch.Click;
end;

procedure TfrmJobSearch.edDupStreetNumPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  bDupSearch := True;
  btnSearch.Click;
end;

procedure TfrmJobSearch.edStreet_NameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  frmJobSearch.Caption := 'Job Search';
  if Key = VK_Return then btnSearch.Click;
end;

procedure TfrmJobSearch.edtJobNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(edtJobNumber.Text) > 0) then
  begin
    FLinkID := 0;
    lbLinked.Visible := False;
    qryJobInfo.Close;
    qryJobInfo.Parameters.ParamByName('JobNum').Value := edtJobNumber.Text;
    qryJobInfo.Open;
    if qryJobInfo.RecordCount = 1 then
    begin
      edtStreetNumber.Enabled := True;
      edtStreetName.Enabled := True;
      edtJobLocation.Enabled := True;
      btnLinkResults.Enabled := True;
      edtStreetNumber.Text := qryJobInfo.FieldByName('Street_Num').AsString;
      edtStreetName.Text := qryJobInfo.FieldByName('Street_Name').AsString;
      edtJobLocation.Text := qryJobInfo.FieldByName('Job_Location').AsString;
      if qryJobInfo.FieldByName('LinkID').AsInteger > 0 then
      begin
        lbLinked.Visible := qryJobInfo.FieldByName('LinkID').AsInteger > 0;
        lbLinked.Caption := 'Has a LinkID: '+qryJobInfo.FieldByName('LinkID').AsString;
        FLinkID := qryJobInfo.FieldByName('LinkID').AsInteger;
      end;
      GetMatchingJobs;
    end
    else
    begin
      lbLinked.Visible := False;
      MessageDlg('No Job Found.', mtInformation, [mbOK], 0);
      edtStreetNumber.Clear;
      edtStreetName.Clear;
      edtJobLocation.Clear;
      edtJobNumber.SetFocus;
      edtStreetNumber.Enabled := False;
      edtStreetName.Enabled := False;
      edtJobLocation.Enabled := False;
      btnLinkResults.Enabled := False;
      btnLink.Enabled := False;
      cdsLinkResults.Close;
    end;
  end;
end;

procedure TfrmJobSearch.edtSearchAllKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(Trim(edtSearchAll.Text)) > 0) then
  begin
    Screen.Cursor := crHourGlass;
    dmJobsearch.qryresults.DisableControls;
    with dmJobsearch.qryresults do
    begin
      Close;
      SQL.Clear;
      SQL.Add(
        'DECLARE @SEARCH VARCHAR(200) = '+QuotedStr(edtSearchAll.Text)+' '+
        ' '+
        'SET @SEARCH = ''%''+@SEARCH+''%'' '+
        ' '+
        'SELECT '+
        '   PD.ID '+
        '  ,PD.JobNum '+
        '  ,PD.Part '+
        '  ,PD.Lot_Num '+
        '  ,PD.Sales_Class '+
        '  ,PD.Buyer '+
        '  ,PD.Owner '+
        '  ,PD.Job_Name '+
        '  ,PD.Contractor '+
        '  ,CTL.Street_Num '+
        '  ,CTL.Street_Name '+
        '  ,PD.Job_Location '+
        '  ,PD.sales_initial '+
        '  ,(SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END '+
        '  FROM LinkedJobs  WHERE LinkID IN (SELECT LinkID FROM LinkedJobs WHERE JobID = PD.ID)) AS LinkedCount '+
        'FROM PCJobData PD '+
        '  INNER JOIN customteamlog as CTL on PD.ID = CTL.jobnum '+
        'WHERE PD.JobNum LIKE @SEARCH '+
        '  OR COALESCE(PD.Sales_Initial,'''') LIKE @SEARCH '+
        '  OR COALESCE(PD.Contractor,'''') LIKE @SEARCH '+
        '  OR COALESCE(PD.Job_Name,'''') LIKE @SEARCH '+
        '  OR COALESCE(PD.Buyer,'''') LIKE @SEARCH '+
        '  OR COALESCE(PD.Owner,'''') LIKE @SEARCH '+
        '  OR COALESCE(CTL.Street_Num,'''') LIKE @SEARCH '+
        '  OR COALESCE(CTL.Street_Name,'''') LIKE @SEARCH '+
        '  OR COALESCE(PD.Job_Location,'''') LIKE @SEARCH ');
      Open;
    end;
  end;
  dmJobsearch.qryresults.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobSearch.edtStreetNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then GetMatchingJobs;
end;

procedure TfrmJobSearch.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  cdsLinkResults.Close;
  inherited;
end;

procedure TfrmJobSearch.FormCreate(Sender: TObject);
begin
  Formrev := '1.0e';
  inherited;
end;

procedure TfrmJobSearch.FormShow(Sender: TObject);
begin
  inherited;

  pcSearch.ActivePageIndex := 0;

  frmJobSearch.Caption := 'Job Search';

  with dmJobsearch.qrySearch do begin
    Open;
    Edit;
    ClearFields;
  end;

  dmJobsearch.qryResults.Close;

  cbSalesInitial.Properties.Items.Clear;
  with dmJobSearch do
  begin
    qrySalesInitial.Open;
    while not qrySalesInitial.eof do
    begin
      cbSalesInitial.Properties.Items.Append(qrySalesInitial.FieldByName('SalesRep').AsString);
      qrySalesInitial.Next;
    end;
  end;

  cbJobLocation.Properties.Items.Clear;
  with dmJobSearch do
  begin
    qryJobLocation.Open;
    while not qryJobLocation.eof do
    begin
      cbJobLocation.Properties.Items.Append(qryJobLocation.FieldByName('City').AsString);
      qryJobLocation.Next;
    end;
  end;

  with dmJobSearch do
  begin
    qryContractor.Open;
  end;

  edJob_Num.SetFocus;
end;

procedure TfrmJobSearch.GetMatchingJobs;
begin
  cdsLinkResults.Close;
  qryLinkResults.Parameters.ParamByName('StreetNumber').Value := Trim(edtStreetNumber.Text);
  qryLinkResults.Parameters.ParamByName('StreetName').Value := Trim(edtStreetName.Text);
  qryLinkResults.Parameters.ParamByName('JobLocation').Value := Trim(edtJobLocation.Text);
  qryLinkResults.Parameters.ParamByName('JobNum').Value := StrToIntDef(Trim(edtJobNumber.Text),0);
  qryLinkResults.Parameters.ParamByName('LinkID').Value := FLinkID;
  cdsLinkResults.Open;
  btnLink.Enabled := cdsLinkResults.RecordCount > 0;
end;

procedure TfrmJobSearch.pcSearchChange(Sender: TObject);
begin
  inherited;
  btnSearch.Enabled := pcSearch.ActivePageIndex = 0;
  btnClear.Enabled := pcSearch.ActivePageIndex = 0;
  btnJobPictures.Enabled := pcSearch.ActivePageIndex = 0;
  if pcSearch.ActivePageIndex = 0 then
  begin
    btnCollapase.GridLink := grdSearchResults;
    btnExpand.GridLink := grdSearchResults;
    btnPrint.dxPrinter := dxComponentPrinter1;
    btnPrintPreview.dxPrinter := dxComponentPrinter1;
    btnPageSetup.dxPrinter := dxComponentPrinter1;
    edJob_Num.SetFocus;
  end
  else
  begin
    btnCollapase.GridLink := grdLinkResults;
    btnExpand.GridLink := grdLinkResults;
    btnPrint.dxPrinter := dxComponentPrinter2;
    btnPrintPreview.dxPrinter := dxComponentPrinter2;
    btnPageSetup.dxPrinter := dxComponentPrinter2;
    edtJobNumber.SetFocus;
  end;
end;

procedure TfrmJobSearch.tvLinkResultsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvLinkResultsLinked then AAllow := True;
end;

procedure TfrmJobSearch.tvLinkResultsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  LinkedColumn: TcxCustomGridTableItem;
begin
  inherited;
  LinkedColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Linked');

  if (LinkedColumn <> nil) and
     (UpperCase(VarToStr(ARecord.Values[LinkedColumn.Index])) = '1') then
    aStyle := dmJobSearch.styLinked;
end;

procedure TfrmJobSearch.tvSearchResultsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmJobSearch.tvSearchResultsCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  btnOutsideServices.Enabled := True;
  btnErrors.Enabled := True;
end;

procedure TfrmJobSearch.tvSearchResultsCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmLinkedJobs: TfrmLinkedJobs;
  frmJobInfo: TfrmJobInfo;
  iRecordID : Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'LinkedCount' then
    begin
      try
        frmLinkedJobs := TfrmLinkedJobs.Create(self);
        iRecordID := tvSearchResults.Controller.SelectedRecords[0].RecordIndex;
        frmLinkedJobs.JobID := tvSearchResults.DataController.GetValue(iRecordID, tvSearchResultsctjobid.Index);
        frmLinkedJobs.ShowModal;
      finally
        frmLinkedJobs.Release;
      end;
    end
    else
    begin
      try
        frmJobInfo := TfrmJobInfo.Create(self);
        iRecordID := tvSearchResults.Controller.SelectedRecords[0].RecordIndex;
        frmJobInfo.JobID := tvSearchResults.DataController.GetValue(iRecordID, tvSearchResultsctjobid.Index);
        frmJobInfo.ShowModal;
      finally
        frmJobInfo.Release;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobSearch.tvSearchResultsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmJobSearch.tvSearchResultsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobSearch.tvSearchResultsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;

  if (AItem = tvSearchResultsJobFolderLink) then AAllow := True;

  if bAdmin = True then
  begin
    if ((AItem = tvSearchResultsPart) or
         (AItem = tvSearchResultsSales_Class)) then
      AAllow := True
  end;
end;

procedure TfrmJobSearch.tvSearchResultsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_Down) or (key = VK_Up) then
    Abort;
end;

function TfrmJobSearch.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

function TfrmJobSearch.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

end.

