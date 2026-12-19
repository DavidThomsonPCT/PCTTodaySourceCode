unit ufrmArchitecturalPlanInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxMemo, cxTextEdit, cxCurrencyEdit, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ToolWin, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll, cxLabel, dxUIAClasses;

type
  TfrmArchitecturalPlanInfo = class(TForm)
    pnlArchitecturalPlanInfo: TJvCaptionPanel;
    Panel1: TPanel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    alPlans: TActionList;
    datPlansArchitecturals: TFDQuery;
    dsPlansArchitecturals: TDataSource;
    tvPlansArchitecturals: TcxGridDBTableView;
    lvPlansArchitecturals: TcxGridLevel;
    grdPlansArchitecturals: TcxGrid;
    tvPlansArchitecturalsID: TcxGridDBColumn;
    tvPlansArchitecturalsProjectID: TcxGridDBColumn;
    tvPlansArchitecturalsPlanID: TcxGridDBColumn;
    tvPlansArchitecturalsVersion: TcxGridDBColumn;
    tvPlansArchitecturalsNotes: TcxGridDBColumn;
    qryPlans: TFDQuery;
    dsPlans: TDataSource;
    tvPlansArchitecturalsPlanName: TcxGridDBColumn;
    acSavePlans: TAction;
    acCancelPlans: TAction;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    qryDeltaExists: TFDQuery;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    edtContractorName: TcxDBTextEdit;
    tvPlansArchitecturalsLoggedDate: TcxGridDBColumn;
    tvPlansArchitecturalsLoggedBy: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvPlansArchitecturalsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPlansArchitecturalsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure alPlansUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSavePlansExecute(Sender: TObject);
    procedure datPlansArchitecturalsAfterOpen(DataSet: TDataSet);
  private
    FProjectID: integer;
    FArchitecturalID: integer;
    FUserID: String;
    function DeltaAlreadyExists(const aProjectID, aDeltaNumber: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmArchitecturalPlanInfo: TfrmArchitecturalPlanInfo;

implementation

{$R *.dfm}

uses udmProjectTimeline;

procedure TfrmArchitecturalPlanInfo.acSavePlansExecute(Sender: TObject);
begin
  if datPlansArchitecturals.State in [dsEdit, dsInsert] then datPlansArchitecturals.Post;
end;

procedure TfrmArchitecturalPlanInfo.alPlansUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSavePlans.Enabled := datPlansArchitecturals.Active and (datPlansArchitecturals.State in [dsEdit, dsInsert]);
  acCancelPlans.Enabled := acSavePlans.Enabled;
end;

procedure TfrmArchitecturalPlanInfo.datPlansArchitecturalsAfterOpen(DataSet: TDataSet);
begin
  tvPlansArchitecturals.DataController.Groups.FullExpand;
end;

procedure TfrmArchitecturalPlanInfo.FormShow(Sender: TObject);
begin
  qryPlans.Close;
  qryPlans.Open();

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  datPlansArchitecturals.Close;
  datPlansArchitecturals.ParamByName('ProjectID').AsInteger := FProjectID;
  datPlansArchitecturals.Open();
end;

procedure TfrmArchitecturalPlanInfo.tvPlansArchitecturalsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmArchitecturalPlanInfo.tvPlansArchitecturalsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow :=  False;
  if (AItem = tvPlansArchitecturalsNotes) then
    AAllow := True;
end;

function TfrmArchitecturalPlanInfo.DeltaAlreadyExists(const aProjectID,
  aDeltaNumber: integer): boolean;
begin
  Result := False;
  qryDeltaExists.Close;
  qryDeltaExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryDeltaExists.ParamByName('DeltaNumber').AsInteger := aDeltaNumber;
  qryDeltaExists.Open();
  if qryDeltaExists.RecordCount = 1 then
  begin
    Result := qryDeltaExists.FieldByName('ArchitecturalCount').AsInteger > 0;
  end;
  qryDeltaExists.Close;
end;

end.
