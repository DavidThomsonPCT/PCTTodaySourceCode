unit ufrmCustomAppsMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ToolWin, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, DateUtils, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxVariants, cxCalendar, cxCurrencyEdit, cxPC,
  cxDBLookupComboBox, cxGridChartView, cxGridDBChartView, cxGridCardView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxCheckBox, cxContainer,
  cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxDBEditorLnks,
  dxPSTextLnk, dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmCustomAppsMain = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvCustomApps: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvCustomAppsCAID: TcxGridDBColumn;
    gvCustomAppsJobNum: TcxGridDBColumn;
    gvCustomAppsPart: TcxGridDBColumn;
    gvCustomAppsDescription: TcxGridDBColumn;
    gvCustomAppsPrice: TcxGridDBColumn;
    gvCustomAppsPriceNotes: TcxGridDBColumn;
    gvCustomAppsLoggedInBy: TcxGridDBColumn;
    gvCustomAppsLoggedInDate: TcxGridDBColumn;
    gvCustomAppspcJobID: TcxGridDBColumn;
    gvCustomAppsContractor: TcxGridDBColumn;
    gvCustomAppsJob_Name: TcxGridDBColumn;
    gvCustomAppsJob_Location: TcxGridDBColumn;
    gvCustomAppsApproved_Sales: TcxGridDBColumn;
    gvCustomAppsSales_Amount: TcxGridDBColumn;
    gvCustomAppsLF_SIZE: TcxGridDBColumn;
    gvCustomAppsFinalized_Sales: TcxGridDBColumn;
    gvCustomAppsFinalized_Sales_Amount: TcxGridDBColumn;
    gvCustomAppsLF_Size_Final: TcxGridDBColumn;
    gvCustomAppsLFbid: TcxGridDBColumn;
    gvCustomAppsbidsubmitted: TcxGridDBColumn;
    gvCustomAppsbidamount: TcxGridDBColumn;
    gvCustomAppsSales_Initial: TcxGridDBColumn;
    gvCustomAppsPlanned_Shipped_Date: TcxGridDBColumn;
    gvCustomAppsPlanned_Install_Date: TcxGridDBColumn;
    gvCustomAppsbidresultdate: TcxGridDBColumn;
    gvCustomAppsLost_Sales_Date: TcxGridDBColumn;
    cxTabControl1: TcxTabControl;
    gvCustomAppsTarget_Finalized_DT: TcxGridDBColumn;
    gvCustomAppsShipped: TcxGridDBColumn;
    gvCustomAppsGreen_Folder_Completed: TcxGridDBColumn;
    gvCustomAppsMainCatName: TcxGridDBColumn;
    gvCustomAppsSubCatName: TcxGridDBColumn;
    gvCustomAppsComments: TcxGridDBColumn;
    gvCustomAppsStatusDate: TcxGridDBColumn;
    gvCustomAppsStatusReason: TcxGridDBColumn;
    gvCustomAppsStage: TcxGridDBColumn;
    gvCustomAppsPricedDate: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    CustomAppsReport1: TMenuItem;
    btnNewAdd: TToolButton;
    gvCustomAppsAPApplianceType: TcxGridDBColumn;
    gvCustomAppsAPApplianceMfg: TcxGridDBColumn;
    gvCustomAppsAPApplianceModel: TcxGridDBColumn;
    gvCustomAppFinish: TcxGridDBBandedTableView;
    gvCustomAppFinishJobNum: TcxGridDBBandedColumn;
    gvCustomAppFinishPart: TcxGridDBBandedColumn;
    gvCustomAppFinishJob_Name: TcxGridDBBandedColumn;
    gvCustomAppFinishSales_Initial: TcxGridDBBandedColumn;
    gvCustomAppFinishID: TcxGridDBBandedColumn;
    gvCustomAppFinishCAID: TcxGridDBBandedColumn;
    gvCustomAppFinishMaterial: TcxGridDBBandedColumn;
    gvCustomAppFinishDoorStyle: TcxGridDBBandedColumn;
    gvCustomAppFinishQuantity: TcxGridDBBandedColumn;
    gvCustomAppFinishMainCat: TcxGridDBBandedColumn;
    gvCustomAppFinishSubCat: TcxGridDBBandedColumn;
    gvCustomAppFinishFinish_Color: TcxGridDBBandedColumn;
    gvCustomAppFinishGlaze_Color: TcxGridDBBandedColumn;
    gvCustomAppFinishConstruction: TcxGridDBBandedColumn;
    gvCustomAppFinishGlaze_Accented: TcxGridDBBandedColumn;
    gvCustomAppFinishGlaze_Full: TcxGridDBBandedColumn;
    gvCustomAppFinishDistress_WormHole: TcxGridDBBandedColumn;
    gvCustomAppFinishDistress_Gouge: TcxGridDBBandedColumn;
    gvCustomAppFinishDistress_Dent: TcxGridDBBandedColumn;
    gvCustomAppFinishDistress_Rub: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_PrelimSample: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_PrelimSampleApproved: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_DoorOrdered: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_DoorReceived: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_GivenToMfg: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_NeedBy: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_StartedOn: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_DeliverToOffice: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_SentToCustomer: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_ApprovedByCustomer: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_CustomColor: TcxGridDBBandedColumn;
    gvCustomAppFinish2: TcxGridDBBandedTableView;
    gvCustomAppFinish2JobNum: TcxGridDBBandedColumn;
    gvCustomAppFinish2Part: TcxGridDBBandedColumn;
    gvCustomAppFinish2Job_Name: TcxGridDBBandedColumn;
    gvCustomAppFinish2Sales_Initial: TcxGridDBBandedColumn;
    gvCustomAppFinish2ID: TcxGridDBBandedColumn;
    gvCustomAppFinish2CAID: TcxGridDBBandedColumn;
    gvCustomAppFinish2Material: TcxGridDBBandedColumn;
    gvCustomAppFinish2DoorStyle: TcxGridDBBandedColumn;
    gvCustomAppFinish2Quantity: TcxGridDBBandedColumn;
    gvCustomAppFinish2MainCat: TcxGridDBBandedColumn;
    gvCustomAppFinish2SubCat: TcxGridDBBandedColumn;
    gvCustomAppFinish2Finish_Color: TcxGridDBBandedColumn;
    gvCustomAppFinish2Supplier: TcxGridDBBandedColumn;
    gvCustomAppFinish2Construction: TcxGridDBBandedColumn;
    gvCustomAppFinish2Ext_RequestDate: TcxGridDBBandedColumn;
    gvCustomAppFinish2Ext_ExistingColor: TcxGridDBBandedColumn;
    gvCustomAppFinish2Ext_EmailSent: TcxGridDBBandedColumn;
    gvCustomAppFinish2Ext_SampleReceived: TcxGridDBBandedColumn;
    gvCustomAppFinish2Ext_ColorChecked: TcxGridDBBandedColumn;
    gvCustomAppFinish2Ext_SamplesToSales: TcxGridDBBandedColumn;
    gvCustomAppFinish2Ext_SentToCustomer: TcxGridDBBandedColumn;
    gvCustomAppFinish2Ext_ApprovedByCustomer: TcxGridDBBandedColumn;
    gvCustomAppFinish2Int_CustomColor: TcxGridDBBandedColumn;
    gvCustomAppFinish2Approx_LF: TcxGridDBBandedColumn;
    gvCustomAppFinishApprox_LF: TcxGridDBBandedColumn;
    dxComponentPrinter1Link2: TdxGridReportLink;
    gvCustomAppFinish2Ext_CancelledByCustomer: TcxGridDBBandedColumn;
    gvCustomAppFinishInt_CancelledByCustomer: TcxGridDBBandedColumn;
    gvCustomAppFinishPrice: TcxGridDBBandedColumn;
    gvCustomAppFinishPriceNotes: TcxGridDBBandedColumn;
    gvCustomAppFinish2Price: TcxGridDBBandedColumn;
    gvCustomAppFinish2PriceNotes: TcxGridDBBandedColumn;
    gvCustomAppFinishLoggedInBy: TcxGridDBBandedColumn;
    gvCustomAppFinishLoggedInDate: TcxGridDBBandedColumn;
    gvCustomAppFinish2LoggedInBy: TcxGridDBBandedColumn;
    gvCustomAppFinish2LoggedInDate: TcxGridDBBandedColumn;
    ToolButton5: TToolButton;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    ToolButton6: TToolButton;
    popColorCell: TPopupMenu;
    ColorCellRed: TMenuItem;
    ColorCellYellow: TMenuItem;
    ClearHighlights1: TMenuItem;
    gvCustomAppFinishHighlight_Red: TcxGridDBBandedColumn;
    gvCustomAppFinishHighlight_Yellow: TcxGridDBBandedColumn;
    gvCustomAppFinishStage: TcxGridDBBandedColumn;
    btnLoadAll: TToolButton;
    gvCustomAppFinish2Stage: TcxGridDBBandedColumn;
    ToolButton7: TToolButton;
    gvCustomAppsRoomName: TcxGridDBColumn;
    gvCustomAppsRoomNum: TcxGridDBColumn;
    gvCustomAppsEst_Bid_Hours: TcxGridDBColumn;
    gvCustomAppsEst_Final_Hours: TcxGridDBColumn;
    gvCustomAppsEst_Eng_Hours: TcxGridDBColumn;
    gvCustomAppsEst_Shop_Hours: TcxGridDBColumn;
    ToolButton8: TToolButton;
    gvCustomAppsSort: TcxGridDBColumn;
    gvCustomAppFinishSort: TcxGridDBBandedColumn;
    gvCustomAppFinish2Sort: TcxGridDBBandedColumn;
    gvCustomAppsCustomAppLink: TcxGridDBColumn;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    gvCustomAppsPendingInfo: TcxGridDBColumn;
    gvCustomAppsReceivedDate: TcxGridDBColumn;
    gvCustomAppsReturnedToSales: TcxGridDBColumn;
    gvCustomAppsReturnedReason: TcxGridDBColumn;
    gvCustomAppsReceivedFromSales: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    Panel1: TPanel;
    edSearchBox: TcxTextEdit;
    procedure gvCustomAppsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvCustomAppsDblClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure btnReportClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure PCTResetGrid1Click(Sender: TObject);
    function  strIsWholeNumber(strNum: String): Boolean;
    procedure gvCustomAppsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnSearchClick(Sender: TObject);
    procedure CustomAppsReport1Click(Sender: TObject);
    procedure btnNewAddClick(Sender: TObject);
    procedure gvCustomAppFinishEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCustomAppFinish2Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExportClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure ColorCellRedClick(Sender: TObject);
    procedure ColorCellYellowClick(Sender: TObject);
    procedure ClearHighlights1Click(Sender: TObject);
    procedure btnLoadAllClick(Sender: TObject);
    procedure ToolButton8Click(Sender: TObject);
    procedure edSearchBoxEnter(Sender: TObject);
    procedure gvCustomAppsCustomAppLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvCustomAppsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ToolButton10Click(Sender: TObject);
    procedure gvCustomAppFinishInt_NeedByStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    iTopRecord: Integer;
  public
    { Public declarations }
    sJobNum, sPart, sCAID, sJobID, sAction, sJobno,sPartno, sMainCategory, sSearchBox : String;
    sBidDate, sBidAmount, sBidLF, sSalesDate, sSalesAmount, sSalesLF, sFinalizedDate, sFinalizedAmount, sFinalLF, sContractor, sSalesRep, sJobName, sJobLocation, sCaller : String;
  end;

var
  frmCustomAppsMain: TfrmCustomAppsMain;

const
  cGroupByWeek = 1;  // group by week

implementation
uses
  udmCustomApps, ufrmSearchResults, ufrmCustomAppsReport, ufrmAbout,
  uVersioning, pctuserClass, ufrmSearchCustomApps, uGridOperations,
  ufrmSearchResultsForm, ufrmCustomAppsDataEntryForm, udmCustomAppsForm,
  cxGridExportLink, ufrmDoorOrderingFinish, udmDoorOrderReport,
  ufrmDoorOrderingDEF, ugasBinder;

{$R *.dfm}

procedure TfrmCustomAppsMain.btnReportClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmCustomAppsReport, frmCustomAppsReport);
  frmCustomAppsReport.ShowModal;
end;

function TfrmCustomAppsMain.strIsWholeNumber(strNum: String): Boolean;
var iPosStr, iPosNum: Integer;
    iNUMBERS: string;
  function IsNumber( cNumToCheck: char): Boolean;
  begin
    if Pos(cNumToCheck, iNUMBERS) > 0  then
      Result := True
    else
      Result := False;
  end;
begin
  if strNum = '#0' then exit;   // if null then quit

  iNUMBERS := '0123456789';
  Result := True;

  for iPosStr := 1 to System.Length(strNum) do
  begin
    if NOT IsNumber(strNum[iPosStr]) then
    begin
      result := False;
      exit;
    end;
  end;
end;

procedure TfrmCustomAppsMain.ToolButton10Click(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

  iRecordID   := gvCustomApps.Controller.SelectedRecords[0].RecordIndex;
  sJobID      := gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppspcJobID.Index);

  //SHOW ORIGINAL FORM
  try
    if frmDoorOrderingFinish  = nil then Application.CreateForm(TfrmDoorOrderingFinish, frmDoorOrderingFinish);
    if dmDoorOrderReport      = nil then Application.CreateForm(TdmDoorOrderReport, dmDoorOrderReport);

    with frmDoorOrderingFinish do
    begin
      frmDoorOrderingFinish.sJobID   := self.sJobID;
      frmDoorOrderingFinish.ShowModal;
      end;
    finally
    FreeAndNil(frmDoorOrderingFinish);
  end;
end;

procedure TfrmCustomAppsMain.ToolButton8Click(Sender: TObject);
var fci : TcxFilterCriteriaItemList;
begin
  inherited;
  Screen.Cursor := crHourglass;
  sSearchBox := edSearchBox.Text;
  sSearchBox := '%' + sSearchBox+ '%';
  with gvCustomApps.DataController.Filter do
  begin
    Clear;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(gvCustomAppsDescription, foLike, sSearchBox, sSearchBox);
    gvCustomApps.DataController.Filter.Root.BoolOperatorKind := fboAND;
    fci.AddItem(gvCustomAppsComments, foLike, sSearchBox, sSearchBox);

    Active := True;
  end;
  edSearchBox.Clear;
  Screen.Cursor := crArrow;
end;

procedure TfrmCustomAppsMain.btnLoadAllClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSqlWait;

    if btnLoadAll.Tag = 0 then
    begin
      btnLoadAll.Tag := 1;
      btnLoadAll.Down := True;
      btnLoadAll.Hint := 'Load Active Records';
      if cxTabControl1.TabIndex = 6 then
      begin
        with dmCustomApps.qryFinish do
        begin
         Close;
         sql.Clear;
         sql.add('SELECT * ');
         sql.add('FROM CustomAppsView_Finish WHERE SubCat LIKE ''Custom'' OR SubCat LIKE ''Standard'' ');
         Open;
       end;
      end
      else if cxTabControl1.TabIndex = 7 then
      begin
        with dmCustomApps.qryFinish do
        begin
         Close;
         sql.Clear;
         sql.add('SELECT * ');
         sql.add('FROM CustomAppsView_Finish WHERE SubCat LIKE ''Fan Deck'' ');
         Open;
       end;
      end;
    end
    else begin
      btnLoadAll.Tag := 0;
      btnLoadAll.Down := False;
      btnLoadAll.Hint := 'Load All Records';
      cxTabControl1Change(Self);  // reload data normally
    end;
    Screen.Cursor := crArrow;
end;

procedure TfrmCustomAppsMain.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomAppsMain.btnNewAddClick(Sender: TObject);
begin
  inherited;

  frmSearchCustomApps := TfrmSearchCustomApps.Create(Self);
  with frmSearchCustomApps do
  begin
    lblText.Caption := 'Enter job number to find:';
    ShowModal;

    if dmCustomApps.vSearchValue = 'CANCEL' then
    begin
      FreeAndNil(frmSearchCustomApps);
      exit;
    end;

    // check for part
    if Pos('-', dmCustomApps.vSearchValue) <> 0 then
    begin
      sJobno  := Copy(dmCustomApps.vSearchValue, 0, Pos('-', dmCustomApps.vSearchValue)-1);
      sPartno := Copy(dmCustomApps.vSearchValue, Pos('-', dmCustomApps.vSearchValue)+1, Length(dmCustomApps.vSearchValue));
    end
    else sJobno := dmCustomApps.vSearchValue;
    if strIsWholeNumber(sJobno) then
      with dmCustomApps.qrySearchTable do
      begin
        Close;
        sql.Clear;
          sql.add('select * from CustomAppsView where jobnum = '''+sJobno+''' AND Part LIKE ''%'''''+sPartno+'''''%''') ;
        Open;
        // if job exists in custom apps table then get info
        if RecordCount > 0 then
        begin
          frmSearchResults := TfrmSearchResults.Create(Self);
          with frmSearchResults do begin
            frmSearchResults.sCaller := 'Custom App';
            frmSearchResults.sJobnum       := sJobno;
            if not VarIsNull(FieldValues['Part']) then
              frmSearchResults.sPart       := FieldValues['Part'];
            if NOT VarIsNull(FieldValues['Sales_Initial']) then
              frmSearchResults.sSalesRep   := FieldValues['Sales_Initial'];
            if NOT VarIsNull(FieldValues['Contractor']) then
              frmSearchResults.sContractor := FieldValues['Contractor'];
            if NOT VarIsNull(FieldValues['job_location']) then
              frmSearchResults.sJobLocation := FieldValues['job_location'];
            if NOT VarIsNull(FieldValues['job_name']) then
              frmSearchResults.sJobName := FieldValues['job_name'];
            if NOT VarIsNull(FieldValues['CAID']) then
              frmSearchResults.sCAID     := FieldValues['CAID'];
            if NOT VarIsNull(FieldValues['pcJobID']) then
              frmSearchResults.spcJobID := FieldValues['pcJobID'];


            if (sSalesRep = '') OR (sContractor = '') then
            begin
              sql.Clear;
              sql.add('select ID, jobnum, contractor, sales_initial from pcjobdata');
              if sPartno = '' then
                sql.add('where jobnum = ''' + sJobno + '''')
              else
                sql.add('where jobnum = ''' + sJobno + ''' AND part='''+ sPartno +'''');
              Open;
              if Recordcount > 0 then
              begin
                sSalesRep   := FieldValues['Sales_Initial'];
                sContractor := FieldValues['Contractor'];
                spcJobID    := FieldValues['ID'];
              end;
            end;

            ShowModal;
          end;
            FreeAndNil(frmSearchResults);
          end
        // else job doesn't exist in custom apps table
        // check pcjobdata
        else
        begin
          sql.Clear;
          sql.add('select ID, jobnum, contractor, sales_initial, job_name, job_location, Finalized_Sales from pcjobdata');
          sql.add('where jobnum = ' + sJobno + ''); //frmSearchTable.vSearchValue + '''');
          Open;
          // if job found
          if RecordCount > 0 then
          begin
            frmSearchResults := TfrmSearchResults.Create(Self);
            with frmSearchResults do
            begin
              frmSearchResults.sCaller     := 'Custom App';
              frmSearchResults.sJobnum     := Self.sJobno;
              frmSearchResults.sPart       := Self.sPartno;
              if NOT VarIsNull(FieldValues['Sales_Initial']) then
                sSalesRep   := FieldValues['Sales_Initial'];
              if NOT VarIsNull(FieldValues['Contractor']) then
                sContractor := FieldValues['Contractor'];
              if NOT VarIsNull(FieldValues['job_location']) then
                sJobLocation := FieldValues['job_location'];
              if NOT VarIsNull(FieldValues['job_name']) then
                sJobName := FieldValues['job_name'];
              if NOT VarIsNull(FieldValues['ID']) then
                spcJobID := FieldValues['ID'];
              ShowModal;
            end;
            FreeAndNil(frmSearchResults);
          end
//           if job not found
          else
//            MessageDlg('Job number not found.'+#13+#10+'    Confirm that you have the right Job # and it is not finalized.', mtError, [mbOK], 0);
            MessageDlg('Job# '+sJobno+' not found.'+#13+#10+'Confirm that you have the right Job# and it is not finalized.', mtError, [mbOK], 0);
        end;  // else check pcjobdata
      end;  // with dmErrors.qrySearch do

    FreeAndNil(frmSearchCustomApps);
    PCTRefreshButton1.Click;
  end;
end;

procedure TfrmCustomAppsMain.btnSearchClick(Sender: TObject);
begin
  inherited;
  frmSearchCustomApps := TfrmSearchCustomApps.Create(Self);
  with frmSearchCustomApps do begin
    lblText.Caption := 'Enter job number to find:';
    ShowModal;

    if dmCustomApps.vSearchValue = 'CANCEL' then
    begin
      FreeAndNil(frmSearchCustomApps);
      exit;
    end;

    // check for part
    if Pos('-', dmCustomApps.vSearchValue) <> 0 then
    begin
      sJobno  := Copy(dmCustomApps.vSearchValue, 0, Pos('-', dmCustomApps.vSearchValue)-1);
      sPartno := Copy(dmCustomApps.vSearchValue, Pos('-', dmCustomApps.vSearchValue)+1, Length(dmCustomApps.vSearchValue));
    end
    else sJobno := dmCustomApps.vSearchValue;

    if strIsWholeNumber(sJobno) then
      with dmCustomApps.qrySearchTable do
      begin
        sql.Clear;
          sql.add('select * from CustomAppsView where jobnum = '''+sJobno+''' AND Part LIKE '''+sPartno+''' ') ;
        Open;

        // if job exists in custom apps table then get info
        if RecordCount > 0 then
        begin
          frmSearchResults := TfrmSearchResults.Create(Self);
          with frmSearchResults do
          begin
            frmSearchResults.sJobnum       := sJobno;
            if not VarIsNull(FieldValues['Part']) then
              frmSearchResults.sPart       := FieldValues['Part'];
            if NOT VarIsNull(FieldValues['Sales_Initial']) then
              frmSearchResults.sSalesRep   := FieldValues['Sales_Initial'];
            if NOT VarIsNull(FieldValues['Contractor']) then
              frmSearchResults.sContractor := FieldValues['Contractor'];
            if NOT VarIsNull(FieldValues['job_location']) then
              frmSearchResults.sJobLocation := FieldValues['job_location'];
            if NOT VarIsNull(FieldValues['job_name']) then
              frmSearchResults.sJobName := FieldValues['job_name'];
            if NOT VarIsNull(FieldValues['CAID']) then
              frmSearchResults.sCAID     := FieldValues['CAID'];
            if NOT VarIsNull(FieldValues['pcJobID']) then
              frmSearchResults.spcJobID := FieldValues['pcJobID'];

            if (sSalesRep = '') OR (sContractor = '') then
            begin
              sql.Clear;
              sql.add('select ID, jobnum, contractor, sales_initial from pcjobdata');
              if sPartno = '' then
                sql.add('where jobnum = ''' + sJobno + '''')
              else
                sql.add('where jobnum = ''' + sJobno + ''' AND part='''+ sPartno +'''');
              Open;
              if Recordcount > 0 then
              begin
                sSalesRep   := FieldValues['Sales_Initial'];
                sContractor := FieldValues['Contractor'];
                spcJobID    := FieldValues['ID'];
              end;
            end;

            ShowModal;
          end;
          FreeAndNil(frmSearchResults);
          end
        // else job doesn't exist in Errors table
        // check pcjobdata
        else
        begin
          sql.Clear;
          sql.add('select ID, jobnum, contractor, sales_initial, job_name, job_location from pcjobdata');
          sql.add('where jobnum = ''' + sJobno + ''''); //frmSearchTable.vSearchValue + '''');
          Open;
          // if job found
          if RecordCount > 0 then
          begin
            frmSearchResults := TfrmSearchResults.Create(Self);
            with frmSearchResults do begin
              sJobnum     := sJobno;
              sPart       := sPartno;
              if NOT VarIsNull(FieldValues['Sales_Initial']) then
                sSalesRep   := FieldValues['Sales_Initial'];
              if NOT VarIsNull(FieldValues['Contractor']) then
                sContractor := FieldValues['Contractor'];
              if NOT VarIsNull(FieldValues['job_location']) then
                sJobLocation := FieldValues['job_location'];
              if NOT VarIsNull(FieldValues['job_name']) then
                sJobName := FieldValues['job_name'];
              if NOT VarIsNull(FieldValues['ID']) then
                spcJobID := FieldValues['ID'];
              ShowModal;
            end;
            FreeAndNil(frmSearchResults);
          end
          // if job not found
          else
            MessageDlg('Job number not found.'+#13+#10+'    Please try again.', mtError, [mbOK], 0);
        end;  // else check pcjobdata
      end;  // with dmErrors.qrySearch do

  FreeAndNil(frmSearchCustomApps);
  PCTRefreshButton1.Click;
end;
end;

procedure TfrmCustomAppsMain.ClearHighlights1Click(Sender: TObject);
var iRecordID : Integer; sql1 : String;
begin
  inherited;
  iRecordID  := gvCustomAppFinish.Controller.SelectedRecords[0].RecordIndex;
  sCAID       := gvCustomAppFinish.DataController.GetValue(iRecordID, gvCustomAppFinishCAID.Index);

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sql1 := 'UPDATE CustomApp_Finish SET Highlight_Red = 0, Highlight_Yellow = 0 WHERE CAID = '''+sCAID+''' ';
  dmCustomApps.ADOCommand1.CommandText := sql1;
  dmCustomApps.ADOCommand1.Execute;

  with gvCustomAppFinish.DataController.DataSet do
  begin
    Close;
    Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmCustomAppsMain.ColorCellRedClick(Sender: TObject);
var iRecordID : Integer; sql1 : String;
begin
  inherited;
  iRecordID  := gvCustomAppFinish.Controller.SelectedRecords[0].RecordIndex;
  sCAID       := gvCustomAppFinish.DataController.GetValue(iRecordID, gvCustomAppFinishCAID.Index);

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sql1 := 'UPDATE CustomApp_Finish SET Highlight_Red = 1, Highlight_Yellow = 0 WHERE CAID = '''+sCAID+''' ';
  dmCustomApps.ADOCommand1.CommandText := sql1;
  dmCustomApps.ADOCommand1.Execute;

  with gvCustomAppFinish.DataController.DataSet do
  begin
    Close;
    Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmCustomAppsMain.ColorCellYellowClick(Sender: TObject);
var iRecordID : Integer; sql1 : String;
begin
  inherited;
  iRecordID  := gvCustomAppFinish.Controller.SelectedRecords[0].RecordIndex;
  sCAID       := gvCustomAppFinish.DataController.GetValue(iRecordID, gvCustomAppFinishCAID.Index);

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sql1 := 'UPDATE CustomApp_Finish SET Highlight_Red = 0, Highlight_Yellow = 1 WHERE CAID = '''+sCAID+''' ';
  dmCustomApps.ADOCommand1.CommandText := sql1;
  dmCustomApps.ADOCommand1.Execute;

  with gvCustomAppFinish.DataController.DataSet do
  begin
    Close;
    Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmCustomAppsMain.CustomAppsReport1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmCustomAppsReport, frmCustomAppsReport);
  frmCustomAppsReport.ShowModal;
end;

procedure TfrmCustomAppsMain.cxTabControl1Change(Sender: TObject);
var
  sSql1, sSql2, sSql3, sSql4, sSql5, sSql6, sSql7 : String;
  StartTime: TDateTime;
begin
  inherited;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');

  Screen.Cursor := crSQLWait;
  btnLoadAll.Visible := False;

  //run update queries to determine stages
  sSql1 := ' UPDATE Customapps SET Stage = ''1 - Customer Request'' WHERE (Stage1Complete IS NULL) AND (Stage2Complete IS NULL) AND';
  sSql1 := sSql1 + ' (Stage3Complete IS NULL) AND (Stage4Complete IS NULL) AND (Stage5Complete IS NULL) AND (Stage <> ''1 - Customer Request'') ';
  dmCustomApps.ADOCommand1.CommandText := sSql1;
  dmCustomApps.ADOCommand1.Execute;

  sSql2 := ' UPDATE Customapps SET Stage = ''2 - Processing'' WHERE (Stage1Complete IS NOT NULL) AND (Stage2Complete IS NULL) AND';
  sSql2 := sSql2 + '(Stage3Complete IS NULL) AND (Stage4Complete IS NULL) AND (Stage5Complete IS NULL) AND (Stage <> ''2 - Processing'')  ';
  dmCustomApps.ADOCommand2.CommandText := sSql2;
  dmCustomApps.ADOCommand2.Execute;

  sSql7 := ' UPDATE Customapps SET Stage = ''2 - Pending Sales'' WHERE (ReturnedToSales IS NOT NULL) AND (ReceivedFromSales IS NULL)  AND (Stage <> ''2 - Pending Sales'')  ';
  dmCustomAppsForm.ADOCommand1.CommandText := sSql7;
  dmCustomAppsForm.ADOCommand1.Execute;

  sSql3 := ' UPDATE Customapps SET Stage = ''3 - Manufacturing'' WHERE (Stage2Complete IS NOT NULL) AND (Stage3Complete IS NULL) AND';
  sSql3 := sSql3 + '(Stage4Complete IS NULL) AND (Stage5Complete IS NULL) AND (Stage  <> ''3 - Manufacturing'') ';
  dmCustomApps.ADOCommand3.CommandText := sSql3;
  dmCustomApps.ADOCommand3.Execute;

  sSql4 := ' UPDATE CustomAppsView SET Stage3CompleteBy = ''SYSTEM'', Stage3Complete = Mfg_Complete, Stage = ''4 - Delivery & Install'' WHERE (Mfg_Complete IS NOT NULL) AND';
  sSql4 := sSql4 + ' (Stage4Complete IS NULL) AND (Stage5Complete IS NULL) AND (Stage  <> ''4 - Delivery & Install'') ';
  dmCustomApps.ADOCommand4.CommandText := sSql4;
  dmCustomApps.ADOCommand4.Execute;

  sSql5 := ' UPDATE CustomAppsView SET Stage4CompleteBy = ''SYSTEM'', Stage4Complete = Shipped, Stage = ''5 - Final Documentation''WHERE (Shipped IS NOT NULL) AND (Stage5Complete IS NULL) ' ;
  sSql5 := sSql5 + ' AND (Stage <> ''SYSTEM'') ';
  dmCustomApps.ADOCommand5.CommandText := sSql5;
  dmCustomApps.ADOCommand5.Execute;

  sSql6 := ' UPDATE CustomAppsView SET Stage = ''6 - Closed Out'' WHERE (StatusReason = ''Closed'') OR (StatusReason = ''Cancelled Request'') OR (StatusReason = ''Did Not Finalize With Job'') ';
  sSql6 := sSql6 + ' OR (StatusReason = ''Did Not Sell With Job'') OR (StatusReason = ''Job Never Went Through'')';                  //  ADDED 1/20/2016       //  ADDED 1/20/2016
  dmCustomAppsForm.ADOCommand1.CommandText := sSql6;
  dmCustomAppsForm.ADOCommand1.Execute;

  {$region 'TabIndex 0 - In Process View'}
  if cxTabControl1.TabIndex = 0 then
  begin
    Level1.GridView := gvCustomApps;
    dxComponentPrinter1.CurrentLink := dxComponentPrinter1Link1;
    gvCustomAppsTarget_Finalized_DT.Visible := False;
    gvCustomAppsbidresultdate.Visible := False;
    gvCustomAppslost_Sales_Date.Visible := False;
    gvCustomAppsShipped.Visible := False;
    gvCustomAppsGreen_Folder_Completed.Visible := False;
    gvCustomAppsLoggedInBy.Visible := True;
    gvCustomAppsLoggedInDate.Visible := True;
    gvCustomAppsStage.GroupIndex := 0;
    gvCustomAppsTarget_Finalized_DT.GroupIndex := -1;
    gvCustomAppsSales_Initial.GroupIndex := -1;
    gvCustomAppsJobNum.GroupIndex := -1;
    gvCustomAppsPlanned_Shipped_Date.GroupIndex := -1;
    cxTabControl1.Hint := 'All Custom Application Records.';

//    dmCustomApps.qryGrid.Disablecontrols;
    dmCustomApps.qryGrid.Close;
    dmCustomApps.qryGrid.SQL.Clear;
    dmCustomApps.qryGrid.SQL.add('SELECT * FROM CustomAppsView ');
    dmCustomApps.qryGrid.Open;
//    dmCustomApps.qryGrid.Enablecontrols;

    PCTCollapseAll1.Click;
    gvCustomApps.Controller.TopRowIndex     := iTopRecord;
    with gvCustomApps.DataController.Filter do
    begin
      Clear;
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Cancelled Request', 'Cancelled Request');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Sell With Job', 'Did not Sell with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Finalize With Job', 'Did not Finalize with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Sample Request Complete', 'Sample Request Complete');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Closed', 'Closed');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsbidresultdate,foEqual, NULL, 'Blank');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppslost_sales_date,foEqual, NULL, 'Blank');
      Active := True;
    end;
    SaveGridToRegistry(gvCustomApps);
  end
  else
  {$endregion}

  {$region 'TabIndex 1 - Waiting to Price'}
  if cxTabControl1.TabIndex = 1 then
  begin
    Level1.GridView := gvCustomApps;
    dxComponentPrinter1.CurrentLink := dxComponentPrinter1Link1;
    gvCustomAppsTarget_Finalized_DT.Visible := False;
    gvCustomAppsbidresultdate.Visible := False;
    gvCustomAppslost_Sales_Date.Visible := False;
    gvCustomAppsShipped.Visible := False;
    gvCustomAppsGreen_Folder_Completed.Visible := False;
    gvCustomAppsStage.Visible := False;
    gvCustomAppsStage.GroupIndex := -1;
    gvCustomAppsTarget_Finalized_DT.GroupIndex := -1;
    gvCustomAppsSales_Initial.GroupIndex := -1;
    gvCustomAppsJobNum.GroupIndex := -1;
    gvCustomAppsPlanned_Shipped_Date.GroupIndex := -1;
    gvCustomAppsStage.GroupIndex := -1;
    cxTabControl1.Hint := 'Custom Applications that have been requested and are waiting to be Priced.';

    with dmCustomApps.qryGrid do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * FROM CustomAppsView ');
      Sql.Add('WHERE Stage = ''1 - Customer Request'' AND bidresultdate is NULL and lost_sales_date is NULL');
      Open;
    end;
    PCTCollapseAll1.Click;
    gvCustomApps.Controller.TopRowIndex     := iTopRecord;

    with gvCustomApps.DataController.Filter do
    begin
      Clear;
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Cancelled Request', 'Cancelled Request');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Sell With Job', 'Did not Sell with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Finalize With Job', 'Did not Finalize with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Closed', 'Closed');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Sample Request Complete', 'Sample Request Complete');
      Active := True;
    end;
    SaveGridToRegistry(gvCustomApps);
  end
  else
  {$endregion}

  {$region 'TabIndex 2 - Waiting to Finalize'}
  if cxTabControl1.TabIndex = 2 then
  begin
    Level1.GridView := gvCustomApps;
    dxComponentPrinter1.CurrentLink := dxComponentPrinter1Link1;
    gvCustomAppsTarget_Finalized_DT.Visible := True;
    gvCustomAppsbidresultdate.Visible := False;
    gvCustomAppslost_Sales_Date.Visible := False;
    gvCustomAppsShipped.Visible := False;
    gvCustomAppsGreen_Folder_Completed.Visible := True;
    gvCustomAppsbidsubmitted.Visible := False;
    gvCustomAppsApproved_Sales.Visible := False;
    gvCustomAppsTarget_Finalized_DT.Tag := 1; //cGroupbyWeek; // set group column
    gvCustomAppsTarget_Finalized_DT.GroupIndex := 0;     // set group index
    gvCustomAppsSales_Initial.GroupIndex := 1;
    gvCustomAppsJobNum.GroupIndex := 2;
    gvCustomAppsPlanned_Shipped_Date.GroupIndex := -1;
    gvCustomAppsStage.GroupIndex := -1;
    TcxGridDBTableView(Level1.GridView).ViewData.Collapse(True);
    cxTabControl1.Hint := 'Custom Applications that have a Priced Date and have a Job Sold Date.';

    with dmCustomApps.qryGrid do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * FROM CustomAppsView ');
      Sql.Add('WHERE Stage = ''2 - Processing'' AND bidresultdate is NULL and lost_sales_date is NULL');
      Open;
    end;
    PCTCollapseAll1.Click;
    gvCustomApps.Controller.TopRowIndex := iTopRecord;

    with gvCustomApps.DataController.Filter do
    begin
      Clear;
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Cancelled Request', 'Cancelled Request');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Sell With Job', 'Did not Sell with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Finalize With Job', 'Did not Finalize with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Sample Request Complete', 'Sample Request Complete');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Closed', 'Closed');
      Active := True;
    end;
    SaveGridToRegistry(gvCustomApps);
  end
  else
  {$endregion}

  {$region 'TabIndex 3 - Waiting to Manufacture'}
  if cxTabControl1.TabIndex = 3 then
  begin
    Level1.GridView := gvCustomApps;
    dxComponentPrinter1.CurrentLink := dxComponentPrinter1Link1;
    gvCustomAppsTarget_Finalized_DT.Visible := False;
    gvCustomAppsbidresultdate.Visible := False;
    gvCustomAppslost_Sales_Date.Visible := False;
    gvCustomAppsShipped.Visible := False;
    gvCustomAppsGreen_Folder_Completed.Visible := False;
    gvCustomAppsTarget_Finalized_DT.GroupIndex := -1;
    gvCustomAppsSales_Initial.GroupIndex := -1;
    gvCustomAppsJobNum.GroupIndex := -1;
    gvCustomAppsPlanned_Shipped_Date.GroupIndex := -1;
    gvCustomAppsStage.GroupIndex := -1;
    cxTabControl1.Hint := 'Custom Applications that have been Priced and Finalized.';

    with dmCustomApps.qryGrid do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * FROM CustomAppsView ');
      Sql.Add('WHERE Stage = ''3 - Manufacturing'' AND bidresultdate is NULL and lost_sales_date is NULL');
      Open;
    end;
    PCTCollapseAll1.Click;
    gvCustomApps.Controller.TopRowIndex     := iTopRecord;

    with gvCustomApps.DataController.Filter do
    begin
      Clear;
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Cancelled Request', 'Cancelled Request');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Sell With Job', 'Did not Sell with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Finalize With Job', 'Did not Finalize with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Closed', 'Closed');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Sample Request Complete', 'Sample Request Complete');
      Active := True;
    end;
    SaveGridToRegistry(gvCustomApps);
  end
  else
  {$endregion}

  {$region 'TabIndex 4 - Waiting to ship/Install'}
  if cxTabControl1.TabIndex = 4 then
  begin
    Level1.GridView := gvCustomApps;
    dxComponentPrinter1.CurrentLink := dxComponentPrinter1Link1;
    gvCustomAppsTarget_Finalized_DT.Visible := False;
    gvCustomAppsbidresultdate.Visible := False;
    gvCustomAppslost_Sales_Date.Visible := False;
    gvCustomAppsShipped.Visible := False;
    gvCustomAppsGreen_Folder_Completed.Visible := False;
    gvCustomAppsTarget_Finalized_DT.GroupIndex := -1;
    gvCustomAppsSales_Initial.GroupIndex := -1;
    gvCustomAppsJobNum.GroupIndex := -1;
    gvCustomAppsPlanned_Shipped_Date.Tag := 1;
    gvCustomAppsPlanned_Shipped_Date.GroupIndex := 0;
    gvCustomAppsStage.GroupIndex := -1;
    cxTabControl1.Hint := 'Custom Applications that have been finalized and are waiting to ship/install.';
    with dmCustomApps.qryGrid do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * FROM CustomAppsView ');
      Sql.Add('WHERE Stage = ''4 - Delivery & Install'' AND bidresultdate is NULL and lost_sales_date is NULL');
      Open;
    end;
    PCTCollapseAll1.Click;
    gvCustomApps.Controller.TopRowIndex     := iTopRecord;

    with gvCustomApps.DataController.Filter do
    begin
      Clear;
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Cancelled Request', 'Cancelled Request');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Sell With Job', 'Did not Sell with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Finalize With Job', 'Did not Finalize with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Sample Request Complete', 'Sample Request Complete');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Closed', 'Closed');
      Active := True;
    end;
    SaveGridToRegistry(gvCustomApps);
  end
  else
  {$endregion}

  {$region 'TabIndex 5 - Completed Custom Apps'}
  if cxTabControl1.TabIndex = 5 then
  begin
    Level1.GridView := gvCustomApps;
    dxComponentPrinter1.CurrentLink := dxComponentPrinter1Link1;
    gvCustomAppsTarget_Finalized_DT.Visible := False;
    gvCustomAppsbidresultdate.Visible := False;
    gvCustomAppslost_Sales_Date.Visible := False;
    gvCustomAppsShipped.Visible := False;
    gvCustomAppsGreen_Folder_Completed.Visible := False;
    gvCustomAppsTarget_Finalized_DT.GroupIndex := -1;
    gvCustomAppsSales_Initial.GroupIndex := -1;
    gvCustomAppsJobNum.GroupIndex := -1;
    gvCustomAppsPlanned_Shipped_Date.GroupIndex := -1;
    gvCustomAppsStage.GroupIndex := -1;
    cxTabControl1.Hint := 'Custom Applications that have been shipped/installed.';

    with dmCustomApps.qryGrid do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * FROM CustomAppsView ');
      Sql.Add('WHERE Stage = ''5 - Final Documentation'' AND bidresultdate is NULL and lost_sales_date is NULL');
      Open;
    end;
    PCTCollapseAll1.Click;
    gvCustomApps.Controller.TopRowIndex     := iTopRecord;

    with gvCustomApps.DataController.Filter do
    begin
      Clear;
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Cancelled Request', 'Cancelled Request');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Sell With Job', 'Did not Sell with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Did Not Finalize With Job', 'Did not Finalize with Job');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Closed', 'Closed');
      gvCustomApps.DataController.Filter.AddItem(Root,gvCustomAppsStatusReason,foNotEqual, 'Sample Request Complete', 'Sample Request Complete');
      Active := True;
    end;
    SaveGridToRegistry(gvCustomApps);
  end
  else
  {$endregion}

  {$region 'TabIndex 6 - Internal Finish'}
  if cxTabControl1.TabIndex = 6 then
  begin
    btnLoadAll.Visible := True;

    sSql2 := ' UPDATE CustomApp_Finish SET Stage = ''2 - Given to Manufacturing'' WHERE Int_GivenToMfg IS NOT NULL AND SubCat IN(''Custom'',''Standard'') ';
    dmCustomApps.ADOCommand2.CommandText := sSql2;
    dmCustomApps.ADOCommand2.Execute;

    sSql2 := ' UPDATE CustomApp_Finish SET Stage = ''3 - Delivered to Office'' WHERE Int_DeliverToOffice IS NOT NULL AND SubCat IN(''Custom'',''Standard'')';
    dmCustomApps.ADOCommand2.CommandText := sSql2;
    dmCustomApps.ADOCommand2.Execute;

    sSql2 := ' UPDATE CustomApp_Finish SET Stage = ''4 - Approved - Completed'' WHERE Int_ApprovedByCustomer IS NOT NULL AND SubCat IN(''Custom'',''Standard'') ';
    dmCustomApps.ADOCommand2.CommandText := sSql2;
    dmCustomApps.ADOCommand2.Execute;

    sSql2 := ' UPDATE CustomApp_Finish SET Stage = ''5 - Request Cancelled'' WHERE Int_CancelledByCustomer IS NOT NULL AND SubCat IN(''Custom'',''Standard'') ';
    dmCustomApps.ADOCommand2.CommandText := sSql2;
    dmCustomApps.ADOCommand2.Execute;

    Level1.GridView := gvCustomAppFinish;
    dxComponentPrinter1.CurrentLink := dxComponentPrinter1Link2;

    with dmCustomApps.qryFinish do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM CustomAppsView_Finish WHERE SubCat IN(''Custom'',''Standard'') AND Stage NOT LIKE ''4%'' AND Stage NOT LIKE ''5%'' ');
      Open;
    end;
    PCTCollapseAll1.Click;
    SaveGridToRegistry(gvCustomAppFinish);
  end
  else
  {$endregion}

  {$region 'TabIndex 7 - External Finish'}
  if cxTabControl1.TabIndex = 7 then
  begin
    btnLoadAll.Visible := True;

    sSql2 := ' UPDATE CustomApp_Finish SET Stage = ''2 - Email Sent'' WHERE Ext_EmailSent IS NOT NULL AND SubCat LIKE ''Fan Deck''  ';
    dmCustomApps.ADOCommand2.CommandText := sSql2;
    dmCustomApps.ADOCommand2.Execute;

    sSql2 := ' UPDATE CustomApp_Finish SET Stage = ''3 - Sample Received'' WHERE Ext_SampleReceived IS NOT NULL AND SubCat LIKE ''Fan Deck'' ';
    dmCustomApps.ADOCommand2.CommandText := sSql2;
    dmCustomApps.ADOCommand2.Execute;

    sSql2 := ' UPDATE CustomApp_Finish SET Stage = ''4 - Approved - Completed'' WHERE Ext_ApprovedByCustomer IS NOT NULL AND SubCat LIKE ''Fan Deck''  ';
    dmCustomApps.ADOCommand2.CommandText := sSql2;
    dmCustomApps.ADOCommand2.Execute;

    sSql2 := ' UPDATE CustomApp_Finish SET Stage = ''5 - Request Cancelled'' WHERE Ext_CancelledByCustomer IS NOT NULL AND SubCat LIKE ''Fan Deck'' ';
    dmCustomApps.ADOCommand2.CommandText := sSql2;
    dmCustomApps.ADOCommand2.Execute;

    Level1.GridView := gvCustomAppFinish2;
    dxComponentPrinter1.CurrentLink := dxComponentPrinter1Link2;
    with dmCustomApps.qryFinish do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM CustomAppsView_Finish WHERE SubCat LIKE ''Fan Deck'' AND Stage NOT LIKE ''4%'' AND Stage NOT LIKE ''5%'' ');
      Open;
    end;
    PCTCollapseAll1.Click;
    SaveGridToRegistry(gvCustomAppFinish2);
  end;
  {$endregion}

  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(SecondsBetween(StartTime, Now)) + ' seconds');
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomAppsMain.edSearchBoxEnter(Sender: TObject);
begin
  inherited;
  edSearchBox.Clear;
end;

procedure TfrmCustomAppsMain.FormCreate(Sender: TObject);
begin
  FormRev := '1.6l';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
  iTopRecord := 0;
end;

procedure TfrmCustomAppsMain.FormShow(Sender: TObject);
begin
  inherited;
    dmCustomApps.qryStage.Open;
    cxTabControl1Change(self);
    gvCustomApps.Controller.TopRowIndex     := iTopRecord;
    gvCustomAppsComments.Visible := False;
    gvCustomAppsComments.Visible := True;
    SaveGridToRegistry(gvCustomApps);
    cxTabControl1.Tabs[6].Visible := False;
    cxTabControl1.Tabs[7].Visible := False;
end;

procedure TfrmCustomAppsMain.gvCustomAppFinish2Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ((AItem = gvCustomAppFinish2Ext_RequestDate)
    OR (AItem = gvCustomAppFinish2Ext_ExistingColor)
      OR (AItem = gvCustomAppFinish2Ext_EmailSent)
        OR (AItem = gvCustomAppFinish2Ext_SampleReceived)
          OR (AItem = gvCustomAppFinish2Ext_ColorChecked)
            OR (AItem = gvCustomAppFinish2Ext_SamplesToSales)
              OR (AItem = gvCustomAppFinish2Ext_SentToCustomer)
                OR (AItem = gvCustomAppFinish2Ext_ApprovedByCustomer)
                  OR (AItem = gvCustomAppFinish2Ext_CancelledByCustomer)) then AAllow := True;

  if (AItem = gvCustomAppFinish2Int_CustomColor) then AAllow := True;
end;

procedure TfrmCustomAppsMain.gvCustomAppFinishEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ((AItem = gvCustomAppFinishInt_PrelimSample)
    OR (AItem = gvCustomAppFinishInt_PrelimSampleApproved)
      OR (AItem = gvCustomAppFinishInt_DoorOrdered)
        OR (AItem = gvCustomAppFinishInt_DoorReceived)
          OR (AItem = gvCustomAppFinishInt_GivenToMfg)
            OR (AItem = gvCustomAppFinishInt_NeedBy)
              OR (AItem = gvCustomAppFinishInt_StartedOn)
                OR (AItem = gvCustomAppFinishInt_DeliverToOffice)
                  OR (AItem = gvCustomAppFinishInt_SentToCustomer)
                    OR (AItem = gvCustomAppFinishInt_ApprovedByCustomer)
                      OR (AItem = gvCustomAppFinishInt_CancelledByCustomer)) then AAllow := True;

  if (AItem = gvCustomAppFinishInt_CustomColor) then AAllow := True;
end;

procedure TfrmCustomAppsMain.gvCustomAppFinishInt_NeedByStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarNullToString(ARecord.Values[gvCustomAppFinishHighlight_Red.Index]) = 'True') then AStyle := dmCustomApps.cxStyle2;
  if (VarNullToString(ARecord.Values[gvCustomAppFinishHighlight_Yellow.Index]) = 'True') then AStyle := dmCustomApps.cxStyle3;
end;

function TfrmCustomAppsMain.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmCustomAppsMain.gvCustomAppsCustomAppLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmCustomAppsMain.gvCustomAppsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomAppsMain.gvCustomAppsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
  //group records with the same week
  if (gvCustomApps.Items[AItemIndex].Properties is TcxDateEditProperties)
    and (gvCustomApps.Items[AItemIndex].Tag = cGroupByWeek)
      and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate)
        and (gvCustomApps.Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  // default compare
  else
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmCustomAppsMain.gvCustomAppsDblClick(Sender: TObject);
var
  iRecordID, iJobID : Integer;
  sJobNum, sPart, sCAID, sJobID, sAction, sNextCAID : String;
  MainCategory: String;
begin
  inherited;
  iRecordID := gvCustomApps.Controller.SelectedRecords[0].RecordIndex;
  MainCategory := VarToStr(gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppsMainCatName.Index));
//  if Length(MainCategory) = 0 then
//  begin
//    MessageDlg('No Category for the selected record.', mtInformation, [mbOK], 0);
//  end
//  else
  begin
    try
      if frmCustomAppsDataEntryForm = nil then Application.CreateForm(TfrmCustomAppsDataEntryForm, frmCustomAppsDataEntryForm);
      with frmCustomAppsDataEntryForm do
      begin
        iRecordID := gvCustomApps.Controller.SelectedRecords[0].RecordIndex;
        spcJobID := gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppspcJobID.Index);
        sCAID := gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppsCAID.Index);
        sAction := 'EDIT';
        sMainCategory := VarToStr(gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppsMainCatName.Index));
        sCaller := 'Custom App';
        ShowModal;
      end;
    finally
      gvCustomApps.Controller.GoToNext(False);
      iRecordID := gvCustomApps.Controller.SelectedRecords[0].RecordIndex;
      sNextCAID := VarToStr(gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppsCAID.Index));
      FreeAndNil(frmCustomAppsDataEntryForm);
//      PCTRefreshButton1.Click;
      gvCustomApps.DataController.Search.Locate(gvCustomAppsCAID.Index, sNextCAID);
    end;
  end;
end;

procedure TfrmCustomAppsMain.gvCustomAppsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = gvCustomAppsCustomAppLink then AAllow := True else AAllow := False;
end;

// show about box
procedure TfrmCustomAppsMain.mitmAboutClick(Sender: TObject);
begin
  gasBinder.AboutText := 'This is a Grid to house Custom Application Records.';
  inherited;
end;

procedure TfrmCustomAppsMain.PCTResetGrid1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

end.
