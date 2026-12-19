unit ufrmContacts;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,
  cxImageList, cxVariants, System.DateUtils, cxDateUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.Types, cxGridExportLink, JvCreateProcess, dxUIAClasses;

type
  TfrmContactsV2 = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    imgLstSortGlyphs: TcxImageList;
    JvCreateProcess: TJvCreateProcess;
    qryContacts: TFDQuery;
    dsContacts: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    grdContacts: TcxGrid;
    tvContacts: TcxGridDBTableView;
    tvContactsID: TcxGridDBColumn;
    tvContactsJobNum: TcxGridDBColumn;
    tvContactsPart: TcxGridDBColumn;
    tvContactsRole_Buyer: TcxGridDBColumn;
    tvContactsRole_Contractor: TcxGridDBColumn;
    tvContactsRole_CustomerService: TcxGridDBColumn;
    tvContactsRole_Designer: TcxGridDBColumn;
    tvContactsRole_JobSuper: TcxGridDBColumn;
    tvContactsRole_Owner: TcxGridDBColumn;
    tvContactsRole_Owner_2: TcxGridDBColumn;
    tvContactsBillingContactID: TcxGridDBColumn;
    tvContactsRole_Other: TcxGridDBColumn;
    lvContacts: TcxGridLevel;
    tvContactsContractorID: TcxGridDBColumn;
    tvContactsArchitectID: TcxGridDBColumn;
    tvContactsDesignerID: TcxGridDBColumn;
    tvContactsProjectID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvContactsDblClick(Sender: TObject);
    procedure tvContactsV2Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContactsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmContactsV2: TfrmContactsV2;

implementation

uses uGasBinder, udmContacts, ufrmAssignRole;

{$R *.dfm}

procedure TfrmContactsV2.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmContactsV2.FormShow(Sender: TObject);
begin
  inherited;
  GetData;
end;

procedure TfrmContactsV2.GetData;
begin
  qryContacts.Close;
  qryContacts.Open();
end;

procedure TfrmContactsV2.tvContactsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContactsV2.tvContactsDblClick(Sender: TObject);
var
  iRecordID, iJobID: integer;
  frmAssignRole: TfrmAssignRole;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
      iJobID := StrToIntDef(VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index)),0);

      frmAssignRole := TfrmAssignRole.Create(Self);
      try
        frmAssignRole.JobID := iJobID;
        frmAssignRole.UserID := gasBinder.UserID;
        frmAssignRole.ShowModal;
      finally
        frmAssignRole.Release;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmContactsV2.tvContactsV2Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

