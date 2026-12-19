unit ufrmMoveSelectionHoldJobs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, Data.Win.ADODB, cxClasses,
  cxGridLevel, cxGrid, cxGridDBTableView, cxCheckBox, cxImageComboBox;

type
  TfrmMoveSelectionHoldJobs = class(TForm)
    lvMoveDates: TcxGridLevel;
    grdMoveDates: TcxGrid;
    qryMoveDates: TADODataSet;
    dsMoveDates: TDataSource;
    btvMoveDates: TcxGridDBBandedTableView;
    btvMoveDatesID: TcxGridDBBandedColumn;
    btvMoveDatesJobNum: TcxGridDBBandedColumn;
    btvMoveDatesPart: TcxGridDBBandedColumn;
    btvMoveDatespd_POApproval: TcxGridDBBandedColumn;
    btvMoveDatesSelectionHoldWeeks: TcxGridDBBandedColumn;
    btvMoveDatesMfg_Start: TcxGridDBBandedColumn;
    btvMoveDatesCommitted_Delivery_Date: TcxGridDBBandedColumn;
    btvMoveDatesPlanned_Install_Date: TcxGridDBBandedColumn;
    btvMoveDatesComments: TcxGridDBBandedColumn;
    btvMoveDatesNewCommittedDeliveryDate: TcxGridDBBandedColumn;
    btvMoveDatesNewMfgStart: TcxGridDBBandedColumn;
    btvMoveDatesNewPlannedDAte: TcxGridDBBandedColumn;
    btvMoveDatesProjectName: TcxGridDBBandedColumn;
    btvMoveDatesJobName: TcxGridDBBandedColumn;
    lvConstructionStatus: TcxGridLevel;
    qrySiteReady: TADODataSet;
    dsSiteReady: TDataSource;
    tvConstructionStatus: TcxGridDBTableView;
    tvConstructionStatusID: TcxGridDBColumn;
    tvConstructionStatusJobNum: TcxGridDBColumn;
    tvConstructionStatusPart: TcxGridDBColumn;
    tvConstructionStatuspd_ConstructionStatus: TcxGridDBColumn;
    tvConstructionStatusSite_Ready_Date: TcxGridDBColumn;
    tvConstructionStatusProjectID: TcxGridDBColumn;
    tvConstructionStatusProjectName: TcxGridDBColumn;
    tvConstructionStatusFramingHoldWeeks: TcxGridDBColumn;
    tvConstructionStatusSheetRockHoldWeeks: TcxGridDBColumn;
    tvConstructionStatusNewSiteReadyDate: TcxGridDBColumn;
    tvConstructionStatusComments: TcxGridDBColumn;
    tvConstructionStatusJob_Name: TcxGridDBColumn;
    tvConstructionStatusContractor: TcxGridDBColumn;
    btvMoveDatesContractor: TcxGridDBBandedColumn;
    btvMoveDatesIgnoreSelectionHold: TcxGridDBBandedColumn;
    procedure FormShow(Sender: TObject);
    procedure btvMoveDatesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btvMoveDatesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMoveSelectionHoldJobs: TfrmMoveSelectionHoldJobs;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmMoveSelectionHoldJobs.btvMoveDatesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMoveSelectionHoldJobs.btvMoveDatesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmMoveSelectionHoldJobs.FormShow(Sender: TObject);
begin
  qryMoveDates.Close;
  qryMoveDates.Open;

  qrySiteReady.Close;
  qrySiteReady.Open;
end;

end.
