unit ufrmProjectPlans;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, cxContainer,
  cxDBEdit, Vcl.StdCtrls, dxUIAClasses, cxDropDownEdit, cxCalendar,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, PCTRefreshButton;

type
  TfrmProjectPlans = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    pnlLookups: TJvCaptionPanel;
    tvPlans: TcxGridDBTableView;
    lvPlans: TcxGridLevel;
    grdPlans: TcxGrid;
    qryPlans: TFDQuery;
    dsPlans: TDataSource;
    tvPlansID: TcxGridDBColumn;
    tvPlansDescription: TcxGridDBColumn;
    tvPlansProjectID: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    tvPlansStructuralOptions: TcxGridDBColumn;
    tvPlansComments: TcxGridDBColumn;
    tvPlansStandardGarageLocation: TcxGridDBColumn;
    tvPlansReverseGarageLocation: TcxGridDBColumn;
    tvPlansDiscontinuedDate: TcxGridDBColumn;
    tvPlansDiscontinuedBy: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansLoggedBy: TcxGridDBColumn;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    pnlProjectInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edtBuilder: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    Label3: TLabel;
    edtMarketingName: TcxDBTextEdit;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton1: TToolButton;
    btnNewPlan: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    tvPlansSQFT: TcxGridDBColumn;
    tvPlansPlanUsedCount: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPlansDblClick(Sender: TObject);
    procedure btnNewPlanClick(Sender: TObject);
  private
    FProjectID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProjectPlans: TfrmProjectPlans;

implementation

{$R *.dfm}

uses udmProjectTimeline, ufrmPlanDEF;

procedure TfrmProjectPlans.btnNewPlanClick(Sender: TObject);
var
  frmPlanDEF : TfrmPlanDEF;
begin
  frmPlanDEF := TfrmPlanDEF.Create(self);
  try
    frmPlanDEF.ProjectID := FProjectID;
    frmPlanDEF.PlanID := 0;
    frmPlanDEF.UserID := FUserID;
    frmPlanDEF.ShowModal;
  finally
    frmPlanDEF.Release;

    qryPlans.Close;
    qryPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryPlans.Open();
  end;
end;

procedure TfrmProjectPlans.FormShow(Sender: TObject);
begin

  tvPlans.DataController.Filter.BeginUpdate;
  try
    tvPlans.DataController.Filter.Root.Clear;
    tvPlans.DataController.Filter.Root.AddItem
          (tvPlansDiscontinuedDate, foEqual, NULL,'Not Discontinued');
  finally
    tvPlans.DataController.Filter.Active := True;
    tvPlans.DataController.Filter.EndUpdate;
  end;

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').Asinteger := FProjectID;
  qryProjectInfo.Open();

  qryPlans.Close;
  qryPlans.ParamByName('ProjectID').Asinteger := FProjectID;
  qryPlans.Open();
end;

procedure TfrmProjectPlans.tvPlansDblClick(Sender: TObject);
var
  iRecordID: integer;
  sPlanID: String;
begin
  if qryPlans.State in [dsEdit, dsinsert] then qryPlans.Post;

  if tvPlans.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
  sPlanID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansID.Index));

  frmPlanDEF := TfrmPlanDEF.Create(self);
  try
    frmPlanDEF.ProjectID := FProjectID;
    frmPlanDEF.PlanID := StrTointDef(sPlanID,0);
    frmPlanDEF.UserID := FUserID;
    frmPlanDEF.ShowModal;
  finally
    frmPlanDEF.Release;

    qryPlans.Close;
    qryPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryPlans.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectPlans.tvPlansEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
