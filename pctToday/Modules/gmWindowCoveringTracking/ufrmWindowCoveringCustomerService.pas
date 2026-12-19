unit ufrmWindowCoveringCustomerService;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Data.Win.ADODB, cxTextEdit,
  cxCurrencyEdit, cxCalendar, cxContainer, Vcl.StdCtrls, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxHyperLinkEdit, cxMemo,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks, dxPSPrVwAdv,
  dxPSPrVwRibbon;

type
  TfrmWindowCoveringCustomerService = class(TForm)
    pnlToolBar: TPanel;
    tvCS: TcxGridDBTableView;
    lvCS: TcxGridLevel;
    grdCS: TcxGrid;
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
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryWindowCoveringCS: TADODataSet;
    dsWindowCoveringCS: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnAddCS: TButton;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    tvCSID: TcxGridDBColumn;
    tvCSWindowID: TcxGridDBColumn;
    tvCSLoginBy: TcxGridDBColumn;
    tvCSLoginDate: TcxGridDBColumn;
    tvCSDescription: TcxGridDBColumn;
    tvCSFollowUpDate: TcxGridDBColumn;
    tvCSComments: TcxGridDBColumn;
    tvCSClosedBy: TcxGridDBColumn;
    tvCSClosedDate: TcxGridDBColumn;
    tvCSAssignedTo: TcxGridDBColumn;
    tvCSFollowUpNotes: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvCSCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvCSDblClick(Sender: TObject);
    procedure btnAddCSClick(Sender: TObject);
    procedure tvCSEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
    FJobID: Integer;
    FWindowID: integer;
    procedure GetJobInfo(const aJobID: integer);
    procedure SetUserID(const Value: String);
    procedure SetJobID(const Value: Integer);
    procedure SetWindowID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property WindowID: integer read FWindowID write SetWindowID;
  end;

var
  frmWindowCoveringCustomerService: TfrmWindowCoveringCustomerService;

implementation

{$R *.dfm}

uses udmWindowCoveringTracking, uGridOperations, ufrmWindowCoveringCustomerServiceDEF;

procedure TfrmWindowCoveringCustomerService.btnAddCSClick(Sender: TObject);
var
  frmWindowCoveringCustomerServiceDEF: TfrmWindowCoveringCustomerServiceDEF;
begin
  Screen.Cursor := crSQLWait;
  frmWindowCoveringCustomerServiceDEF := TfrmWindowCoveringCustomerServiceDEF.Create(Self);
  try
    frmWindowCoveringCustomerServiceDEF.CSID := -1;
    frmWindowCoveringCustomerServiceDEF.WindowID := FWindowID;
    frmWindowCoveringCustomerServiceDEF.UserID := FUserID;
    frmWindowCoveringCustomerServiceDEF.JobID := FJobID;
    frmWindowCoveringCustomerServiceDEF.ShowModal;
  finally
    frmWindowCoveringCustomerServiceDEF.Release;
    qryWindowCoveringCS.Close;
    qryWindowCoveringCS.Parameters.ParamByName('JobID').Value := FJobID;
    qryWindowCoveringCS.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWindowCoveringCustomerService.FormShow(Sender: TObject);
begin
  GetJobInfo(FJobID);

  qryWindowCoveringCS.Close;
  qryWindowCoveringCS.Parameters.ParamByName('JobID').Value := FJobID;
  qryWindowCoveringCS.Open;

  tvCS.DataController.Filter.BeginUpdate;
  try
    tvCS.DataController.Filter.Root.Clear;
    tvCS.DataController.Filter.Root.AddItem
          (tvCSClosedDate, foEqual, NULL ,'Not Closed');
  finally
    tvCS.DataController.Filter.Active := True;
    tvCS.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvCS);
end;

procedure TfrmWindowCoveringCustomerService.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmWindowCoveringCustomerService.SetWindowID(const Value: integer);
begin
  FWindowID := Value;
end;

procedure TfrmWindowCoveringCustomerService.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmWindowCoveringCustomerService.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmWindowCoveringCustomerService.tvCSCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWindowCoveringCustomerService.tvCSDblClick(Sender: TObject);
var
  Site: TcxGridSite;
  p: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, FCSID : integer;
  frmWindowCoveringCustomerServiceDEF: TfrmWindowCoveringCustomerServiceDEF;
begin
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  p := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(p);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvCS.Controller.SelectedRecords[0].RecordIndex;
      FCSID := tvCS.DataController.GetValue(iRecordID, tvCSID.Index);
      frmWindowCoveringCustomerServiceDEF := TfrmWindowCoveringCustomerServiceDEF.Create(Self);
      try
        frmWindowCoveringCustomerServiceDEF.CSID := FCSID;
        frmWindowCoveringCustomerServiceDEF.WindowID := FWindowID;
        frmWindowCoveringCustomerServiceDEF.UserID := FUserID;
        frmWindowCoveringCustomerServiceDEF.JobID := FJobID;
        frmWindowCoveringCustomerServiceDEF.ShowModal;
      finally
        frmWindowCoveringCustomerServiceDEF.Release;
        qryWindowCoveringCS.Close;
        qryWindowCoveringCS.Parameters.ParamByName('JobID').Value := FJobID;
        qryWindowCoveringCS.Open;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWindowCoveringCustomerService.tvCSEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
