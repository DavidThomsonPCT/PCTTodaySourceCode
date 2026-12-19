unit ufrmCustomerMeetingCopy;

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
  System.Types, dxUIAClasses, cxContainer, cxLabel, frxClass, frCoreClasses,
  frxDBSet, System.UITypes;

type
  TfrmCustomerMeetingCopy = class(TPCTSecureForm)
    tvCopy: TcxGridDBTableView;
    lvCopy: TcxGridLevel;
    grdCopy: TcxGrid;
    dsOptions: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryOptions: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxLabel1: TcxLabel;
    edtJobNum: TEdit;
    tvCopyID: TcxGridDBColumn;
    tvCopyProjectID: TcxGridDBColumn;
    tvCopyProjectOptionsID: TcxGridDBColumn;
    tvCopyMainCategory: TcxGridDBColumn;
    tvCopyOptionCode: TcxGridDBColumn;
    tvCopyDescription: TcxGridDBColumn;
    tvCopyRetailPrice: TcxGridDBColumn;
    tvCopyProjectRoom: TcxGridDBColumn;
    frxDBSelected: TfrxDBDataset;
    frxSelectionsSelected: TfrxReport;
    qryGetJobID: TFDQuery;
    qryJobInfo: TFDQuery;
    frxDBJobInfo: TfrxDBDataset;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCopyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCopyCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FJobID: integer;
    procedure GetData(Const aJobID: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmCustomerMeetingCopy: TfrmCustomerMeetingCopy;

implementation

uses uGasBinder, uGridOperations, udmCustomerMeetingCopy;

{$R *.dfm}

procedure TfrmCustomerMeetingCopy.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdCopy, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomerMeetingCopy.edtJobNumKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if key = VK_RETURN then
  begin
    qryGetJobID.Close;
    qryGetJobID.ParamByName('JobNum').AsString := edtJobNum.Text;
    qryGetJobID.Open();
    if qryGetJobID.RecordCount = 1 then
      FJobID := qryGetJobID.FieldByName('ID').AsInteger
    else
      MessageDlg('Nope.', mtWarning, [mbOK], 0);

    qryGetJobID.Close;
    GetData(FJobID);
  end;
end;

procedure TfrmCustomerMeetingCopy.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmCustomerMeetingCopy.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvCopy);
  ToolBar1.SetFocus;
end;

procedure TfrmCustomerMeetingCopy.GetData(const aJobID: integer);
begin
  qryOptions.Close;
  qryOptions.ParamByName('JobID').Asinteger := aJobID;
  qryOptions.Open();
end;

procedure TfrmCustomerMeetingCopy.tvCopyCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerMeetingCopy.tvCopyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


