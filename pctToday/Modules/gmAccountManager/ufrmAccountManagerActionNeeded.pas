unit ufrmAccountManagerActionNeeded;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxCurrencyEdit, cxTextEdit,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxCalendar;

type
  TfrmAccountManagerActionNeeded = class(TForm)
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvDups: TcxGridDBTableView;
    lvDups: TcxGridLevel;
    grdDups: TcxGrid;
    qryDups: TFDQuery;
    dsDups: TDataSource;
    tvDupsJobID: TcxGridDBColumn;
    tvDupsJobNum: TcxGridDBColumn;
    tvDupsPart: TcxGridDBColumn;
    tvDupsContractor: TcxGridDBColumn;
    tvDupsJob_Name: TcxGridDBColumn;
    tvDupsStreetAddress: TcxGridDBColumn;
    tvDupsJob_Location: TcxGridDBColumn;
    tvDupsAcctManager: TcxGridDBColumn;
    tvDupsPossibleMatches: TcxGridDBColumn;
    tvDupsCabinetJobStage: TcxGridDBColumn;
    grdPermits: TcxGrid;
    tvPermits: TcxGridDBTableView;
    lvPermits: TcxGridLevel;
    qryPermits: TFDQuery;
    dsPermits: TDataSource;
    tvPermitsReportDate: TcxGridDBColumn;
    tvPermitsPermitStatus: TcxGridDBColumn;
    tvPermitsWorkValuation: TcxGridDBColumn;
    tvPermitsStreetAddress: TcxGridDBColumn;
    tvPermitsSiteCity: TcxGridDBColumn;
    tvPermitsCustomer: TcxGridDBColumn;
    tvPermitsUserID: TcxGridDBColumn;
    tvPermitsRank: TcxGridDBColumn;
    tvPermitsID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvDupsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvDupsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FStartDate: TDateTime;
    FEndDate: TDateTime;
    { Private declarations }
  public
    { Public declarations }
    property StartDate: TDateTime read FStartDate write FStartDate;
    property EndDate: TDateTime read FEndDate write FEndDate;
  end;

var
  frmAccountManagerActionNeeded: TfrmAccountManagerActionNeeded;

implementation

{$R *.dfm}

uses udmAccountManager;

procedure TfrmAccountManagerActionNeeded.FormShow(Sender: TObject);
begin
  qryDups.Close;
  qryDups.ParamByName('StartDate').AsDateTime := FStartDate;
  qryDups.ParamByName('EndDate').AsDateTime := FEndDate;
  qryDups.Open();

  qryPermits.Close;
  qryPermits.Open();
end;

procedure TfrmAccountManagerActionNeeded.tvDupsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmAccountManagerActionNeeded.tvDupsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
