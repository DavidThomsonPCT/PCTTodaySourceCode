unit ufrmMISC;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, PCTPrintPreview,
  PCTPrint, cxCalendar, cxCurrencyEdit, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTResetGrid, PCTRefreshButton,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxMemo, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxHyperLinkEdit,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSImgLnk, dxScrollbarAnnotations, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmMisc = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    cxGrid1: TcxGrid;
    gvWorkorders: TcxGridDBTableView;
    gvWorkordersjobnum: TcxGridDBColumn;
    gvWorkorderspart: TcxGridDBColumn;
    gvWorkordersContractor: TcxGridDBColumn;
    gvWorkorderswonum: TcxGridDBColumn;
    gvWorkorderswoclass: TcxGridDBColumn;
    gvWorkorderswoRegion: TcxGridDBColumn;
    gvWorkorderswocomments: TcxGridDBColumn;
    gvWorkorderswoapptdate: TcxGridDBColumn;
    gvWorkorderswoFinalizedDate: TcxGridDBColumn;
    gvWorkorderswoFinalizedAmount: TcxGridDBColumn;
    gvWorkorderswoInvoiceDate: TcxGridDBColumn;
    gvWorkorderswoPaymentReceived: TcxGridDBColumn;
    gvWorkorderswoLinktoPDF: TcxGridDBColumn;
    gvWorkordersStage_5_Complete_DT: TcxGridDBColumn;
    Level1: TcxGridLevel;
    gvWorkordersOwner: TcxGridDBColumn;
    gvWorkorderspd_pctPM: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton9: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    gvWorkordersJob_Name: TcxGridDBColumn;
    gvWorkordersInvoiceNumber: TcxGridDBColumn;
    gvWorkordersPCTPO: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    gvWorkordersBuilderCost: TcxGridDBColumn;
    gvWorkorderspd_LinkToPDF: TcxGridDBColumn;
    gvWorkorderspd_MISC_Comments: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvWorkordersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvWorkorderswoLinktoPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvWorkordersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvWorkorderswoPaymentReceivedGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvWorkorderspd_LinkToPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMisc: TfrmMisc;

implementation
uses udmProdSchedule, ufrmProdSchedule, uGridOperations;

{$R *.dfm}

procedure TfrmMisc.FormCreate(Sender: TObject);
begin
  FormRev := '1.1g';
  inherited;

end;

procedure TfrmMisc.FormShow(Sender: TObject);
var
  fci : TcxFilterCriteriaItemList;
  sJobNum, sJobNumFull, sFilePath, sWoNum : String;
begin
  inherited;
  Toolbar1.SetFocus;

    //UPDATE LINK TO PO
    with dmProdSchedule.ADOCommand1 do begin
      CommandText := 'UPDATE PCJobData SET pd_LinkToBuilderPO = NULL ';
      Execute;
    end;

    with dmProdSchedule.qrySearch do begin
      Close;
      Sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Workorder_View ');
      sql.add('WHERE Sales_Initial like ''PD'' AND woFinalizedDate is not null AND woCancel is null AND (JobNum <> ''999'') AND (JobNum <> ''1000'') ');
      Open;
      First;
      while not eof do begin
      sWoNum := FieldValues['wonum'];
      sJobNum := FieldValues['JobNum'];
//      sWoNum := '46295';
//      sJobNum := '19020';

//      sPart   := FieldValues['Part'];

//  if sPart <> '' then
//    sJobNumFull := sJobNum + '-' + sPart
//    else
//    sJobNumFull := sJobNum;

  sFilePath := '\\PCT-FS1\fs01$\Departments\Sales\Production\Misc Charges\'+sWoNum+'.pdf';
  if FileExists(sFilePath) then begin
//      if sPart <> '' then
//        sJobNumFull:= 'P:\Production\Purchase Orders\' + sJobNum + '-' + sPart + '.pdf'
//        else
        sJobNumFull:= '\\PCT-FS1\fs01$\Departments\Sales\Production\Misc Charges\' + sWoNum + '.pdf';
      with dmProdSchedule.ADOCommand1 do begin
        CommandText := 'UPDATE Workorder SET pd_LinkToBuilderPO = '''+sJobNumFull+''' WHERE (wonum = '''+sWoNum+''') ';
        Execute;
        end;
        end;
        Next;
      end;
     end;

  with dmProdSchedule.qryMISC do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Workorder_View ');
      sql.add('WHERE Sales_Initial like ''PD'' AND woFinalizedDate is not null AND woCancel is null AND (JobNum <> ''999'') AND (JobNum <> ''1000'') ');
      Open;
  end;

    with gvWorkorders.DataController.Filter do begin
        Clear;
        Root.BoolOperatorKind := fboAND;
        fci := Root.AddItemList(fboOR);
        fci.AddItem(gvWorkorderswoPaymentReceived, foEqual, NULL, 'Blank');
        fci.AddItem(gvWorkorderswoPaymentReceived, foEqual, '1/1/1900', '1/1/1900');
        Active := True;

    end;
    SaveGridToRegistry(gvWorkorders);

end;

procedure TfrmMisc.gvWorkordersCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMisc.gvWorkordersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((AItem = gvWorkorderswoLinktoPDF) OR (AItem = gvWorkordersPCTPO) OR (AItem = gvWorkorderspd_MISC_Comments) OR (AItem = gvWorkorderspd_LinkToPDF) OR (AItem = gvWorkordersBuilderCost)) then AAllow := True else AAllow := False;
end;

procedure TfrmMisc.gvWorkorderspd_LinkToPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmMisc.gvWorkorderswoLinktoPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmMisc.gvWorkorderswoPaymentReceivedGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '1/1/1900' then AText := '';
end;

end.
