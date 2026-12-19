unit ufrmAmendmentPlanInfo;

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
  TfrmAmendmentPlanInfo = class(TForm)
    pnlAmendmentPlanInfo: TJvCaptionPanel;
    Panel1: TPanel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    alPlans: TActionList;
    datPlansContractAddendum: TFDQuery;
    dsPlansContractAddendum: TDataSource;
    tvPlansAmendments: TcxGridDBTableView;
    lvPlansAmendments: TcxGridLevel;
    grdPlansAmendments: TcxGrid;
    tvPlansAmendmentsID: TcxGridDBColumn;
    tvPlansAmendmentsProjectID: TcxGridDBColumn;
    tvPlansAmendmentsPlanID: TcxGridDBColumn;
    tvPlansAmendmentsAddendum: TcxGridDBColumn;
    tvPlansAmendmentsBaseHouseAmount: TcxGridDBColumn;
    tvPlansAmendmentsNotes: TcxGridDBColumn;
    qryPlans: TFDQuery;
    dsPlans: TDataSource;
    datPlansContractAddendumID: TFDAutoIncField;
    datPlansContractAddendumProjectID: TIntegerField;
    datPlansContractAddendumPlanID: TIntegerField;
    datPlansContractAddendumBaseHouseAmount: TCurrencyField;
    datPlansContractAddendumNotes: TStringField;
    datPlansContractAddendumPlanName: TStringField;
    tvPlansAmendmentsPlanName: TcxGridDBColumn;
    acSavePlans: TAction;
    acCancelPlans: TAction;
    tvPlansAmendmentsOldAmount: TcxGridDBColumn;
    datPlansContractAddendumOldAmount: TCurrencyField;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    qryAddendumExists: TFDQuery;
    datPlansContractAddendumNetChange: TCurrencyField;
    tvPlansAmendmentsNetChange: TcxGridDBColumn;
    datPlansContractAddendumPlan: TStringField;
    datPlansContractAddendumcNetChange: TCurrencyField;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    edtContractorName: TcxDBTextEdit;
    datPlansContractAddendumAddendum: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure tvPlansAmendmentsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPlansAmendmentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure alPlansUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSavePlansExecute(Sender: TObject);
    procedure datPlansContractAddendumAfterOpen(DataSet: TDataSet);
    procedure datPlansContractAddendumCalcFields(DataSet: TDataSet);
  private
    FProjectID: integer;
    FAmendmentID: integer;
    FUserID: String;
    function AddendumAlreadyExists(const aProjectID, aAddendum: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmAmendmentPlanInfo: TfrmAmendmentPlanInfo;

implementation

{$R *.dfm}

uses udmProjectTimeline;

procedure TfrmAmendmentPlanInfo.acSavePlansExecute(Sender: TObject);
begin
  if datPlansContractAddendum.State in [dsEdit, dsInsert] then datPlansContractAddendum.Post;
end;

procedure TfrmAmendmentPlanInfo.alPlansUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSavePlans.Enabled := datPlansContractAddendum.Active and (datPlansContractAddendum.State in [dsEdit, dsInsert]);
  acCancelPlans.Enabled := acSavePlans.Enabled;
end;

procedure TfrmAmendmentPlanInfo.datPlansContractAddendumAfterOpen(DataSet: TDataSet);
begin
  tvPlansAmendments.DataController.Groups.FullExpand;
end;

procedure TfrmAmendmentPlanInfo.datPlansContractAddendumCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('cNetChange').AsCurrency :=
    DataSet.FieldByName('BaseHouseAmount').AsCurrency -
      DataSet.FieldByName('OldAmount').AsCurrency;
end;

procedure TfrmAmendmentPlanInfo.FormShow(Sender: TObject);
begin
  qryPlans.Close;
  qryPlans.Open();

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  datPlansContractAddendum.Close;
  datPlansContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
  datPlansContractAddendum.Open();
end;

procedure TfrmAmendmentPlanInfo.tvPlansAmendmentsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmAmendmentPlanInfo.tvPlansAmendmentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow :=  False;
  if (AItem =  tvPlansAmendmentsBaseHouseAmount) or
      (AItem = tvPlansAmendmentsNotes) then
    AAllow := True;
end;

function TfrmAmendmentPlanInfo.AddendumAlreadyExists(const aProjectID,
  aAddendum: integer): boolean;
begin
  Result := False;
  qryAddendumExists.Close;
  qryAddendumExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryAddendumExists.ParamByName('Addendum').AsInteger := aAddendum;
  qryAddendumExists.Open();
  if qryAddendumExists.RecordCount = 1 then
  begin
    Result := qryAddendumExists.FieldByName('AddendumCount').AsInteger > 0;
  end;
  qryAddendumExists.Close;
end;

end.
