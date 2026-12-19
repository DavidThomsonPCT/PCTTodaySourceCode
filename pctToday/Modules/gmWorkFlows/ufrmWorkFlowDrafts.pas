unit ufrmWorkFlowDrafts;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit;

type
  TfrmWorkFlowDrafts = class(TForm)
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
    tvDrafts: TcxGridDBTableView;
    lvDrafts: TcxGridLevel;
    grdDrafts: TcxGrid;
    qryDrafts: TFDQuery;
    dsDrafts: TDataSource;
    tvDraftsWorkFlowID: TcxGridDBColumn;
    tvDraftsWorkFlowName: TcxGridDBColumn;
    procedure tvDraftsDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvDraftsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvDraftsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
  procedure GetDrafts;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmWorkFlowDrafts: TfrmWorkFlowDrafts;

implementation

{$R *.dfm}

uses udmWorkFlows, ufrmWorkFlowStepsSOPs;

procedure TfrmWorkFlowDrafts.FormShow(Sender: TObject);
begin
  GetDrafts;
end;

procedure TfrmWorkFlowDrafts.GetDrafts;
begin
  qryDrafts.Close;
  qryDrafts.Open();
end;

procedure TfrmWorkFlowDrafts.tvDraftsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkFlowDrafts.tvDraftsDblClick(Sender: TObject);
var
  frmWorkFlowStepsSOPs : TfrmWorkFlowStepsSOPs;
  iRecordID : integer;
  sID: String;
begin
  if tvDrafts.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvDrafts.Controller.SelectedRecords[0].RecordIndex;

  sID := VarToStr(tvDrafts.DataController.GetValue(iRecordID, tvDraftsWorkFlowID.Index));

  frmWorkFlowStepsSOPs := TfrmWorkFlowStepsSOPs.Create(self);
  try
    frmWorkFlowStepsSOPs.WorkFlowID := StrToIntDef(sID,0);
    frmWorkFlowStepsSOPs.UserID := FUserID;
    frmWorkFlowStepsSOPs.ShowModal;
  finally
    frmWorkFlowStepsSOPs.Release;
    GetDrafts;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmWorkFlowDrafts.tvDraftsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
