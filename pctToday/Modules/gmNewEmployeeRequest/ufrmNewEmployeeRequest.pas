unit ufrmNewEmployeeRequest;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxContainer, cxLabel, dxGDIPlusClasses, cxImage,
  cxGeometry, dxFramedControl, dxPanel, cxEditRepositoryItems,
  dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmNewEmployeeRequest = class(TPCTSecureForm)
    dsNewRequests: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    qryNewRequests: TFDQuery;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    tvRequests: TcxGridDBTableView;
    lvRequests: TcxGridLevel;
    grdRequests: TcxGrid;
    tvRequestsEmployeeID: TcxGridDBColumn;
    tvRequestsManagerID: TcxGridDBColumn;
    tvRequestsFirstName: TcxGridDBColumn;
    tvRequestsLastName: TcxGridDBColumn;
    tvRequestsJobTitle: TcxGridDBColumn;
    tvRequestsTargetStartDate: TcxGridDBColumn;
    tvRequestsDepartmentID: TcxGridDBColumn;
    tvRequestsLocationID: TcxGridDBColumn;
    tvRequestsSeating: TcxGridDBColumn;
    tvRequestsDeskPhone: TcxGridDBColumn;
    tvRequestsCellPhone: TcxGridDBColumn;
    tvRequestsWebCamHeadSet: TcxGridDBColumn;
    tvRequestsStandardDesktop: TcxGridDBColumn;
    tvRequestsLaptop: TcxGridDBColumn;
    tvRequestsStandardApplication: TcxGridDBColumn;
    tvRequestsAdobePDFCreator: TcxGridDBColumn;
    tvRequestsCabVision: TcxGridDBColumn;
    tvRequestsAcceliCAD: TcxGridDBColumn;
    tvRequestsDropBox: TcxGridDBColumn;
    tvRequestspctTodayMimicID: TcxGridDBColumn;
    tvRequestsFolderMimicID: TcxGridDBColumn;
    tvRequestsSoftwareNotes: TcxGridDBColumn;
    tvRequestsNotes: TcxGridDBColumn;
    tvRequestsStage: TcxGridDBColumn;
    tvRequestsManager: TcxGridDBColumn;
    tvRequestsDepartment: TcxGridDBColumn;
    tvRequestsOffice: TcxGridDBColumn;
    tvRequestsMimicPctToday: TcxGridDBColumn;
    tvRequestsMimicFolderAccess: TcxGridDBColumn;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1ImageComboBoxItem1: TcxEditRepositoryImageComboBoxItem;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvRequestsFullName: TcxGridDBColumn;
    tvRequestsCreatedDate: TcxGridDBColumn;
    tvRequestsCreatedBy: TcxGridDBColumn;
    tvRequestsSubmittedtoManagerDate: TcxGridDBColumn;
    tvRequestsSubmittedtoManagerBy: TcxGridDBColumn;
    tvRequestsSubmittedtoITDate: TcxGridDBColumn;
    tvRequestsSubmittedtoITBy: TcxGridDBColumn;
    tvRequestsCompleteDate: TcxGridDBColumn;
    tvRequestsCompleteBy: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvRequestsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRequestsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRequestsDblClick(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmNewEmployeeRequest: TfrmNewEmployeeRequest;

implementation

uses udmNewEmployeeRequest, uGasBinder, uGridOperations, ufrmNewEmployeeRequestDEF;

{$R *.dfm}

procedure TfrmNewEmployeeRequest.FormCreate(Sender: TObject);
begin
  FormRev := '0.0d';
  inherited;
end;

procedure TfrmNewEmployeeRequest.FormShow(Sender: TObject);
begin
  inherited;

//  tvRequests.DataController.Filter.BeginUpdate;
//  try
//    tvRequests.DataController.Filter.Root.Clear;
//    tvRequests.DataController.Filter.Root.AddItem(tvRequestsSubmittedtoITDate, foEqual, NULL,'Pending');
//  finally
//    tvRequests.DataController.Filter.Active := True;
//    tvRequests.DataController.Filter.EndUpdate;
//  end;

  SaveGridToRegistry(tvRequests);
  qryNewRequests.Close;
  qryNewRequests.ParamByName('UserID').AsString := FUserID;
  qryNewRequests.Open();

  btnExpandAll.Click;
end;

procedure TfrmNewEmployeeRequest.tvRequestsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmNewEmployeeRequest.tvRequestsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmNewEmployeeRequestDEF: TfrmNewEmployeeRequestDEF;
  sEmployeeID: String;
begin
  inherited;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvRequests.Controller.SelectedRecords[0].RecordIndex;
      sEmployeeID := VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsEmployeeID.Index));
      frmNewEmployeeRequestDEF := TfrmNewEmployeeRequestDEF.Create(Self);
      try
        frmNewEmployeeRequestDEF.UserID := gasBinder.UserID;
        frmNewEmployeeRequestDEF.EmployeeID := StrToIntDef(sEmployeeID,0);
        frmNewEmployeeRequestDEF.ShowModal;
      finally
        frmNewEmployeeRequestDEF.Release;
        qryNewRequests.Close;
        qryNewRequests.Open();
      end;
    end;
  end;
end;

procedure TfrmNewEmployeeRequest.tvRequestsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


