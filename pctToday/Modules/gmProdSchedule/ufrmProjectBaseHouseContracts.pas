unit ufrmProjectBaseHouseContracts;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxMemo, cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, PCTExpandAll,
  PCTCollapseAll, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin;

type
  TfrmProjectBaseHouseContracts = class(TForm)
    pnlProjectInfo: TJvCaptionPanel;
    pnlBaseHouseInfo: TJvCaptionPanel;
    dsProjectInfo: TDataSource;
    Label1: TLabel;
    edtBuilderName: TcxDBTextEdit;
    Label2: TLabel;
    edtProjectName: TcxDBTextEdit;
    Label3: TLabel;
    edtMarketingName: TcxDBTextEdit;
    qryContractAddendum: TFDQuery;
    dsContractAddendum: TDataSource;
    qryProjectInfo: TFDQuery;
    grdAmendments: TcxGrid;
    tvContractAddendum: TcxGridDBTableView;
    tvContractAddendumSortOrder: TcxGridDBColumn;
    tvContractAddendumID: TcxGridDBColumn;
    tvContractAddendumProjectID: TcxGridDBColumn;
    tvContractAddendumPlanID: TcxGridDBColumn;
    tvContractAddendumContractAddendumID: TcxGridDBColumn;
    tvContractAddendumPlan: TcxGridDBColumn;
    tvContractAddendumPlanName: TcxGridDBColumn;
    tvContractAddendumAddendum: TcxGridDBColumn;
    tvContractAddendumOldAmount: TcxGridDBColumn;
    tvContractAddendumNetChange: TcxGridDBColumn;
    tvContractAddendumBaseHouseAmount: TcxGridDBColumn;
    tvContractAddendumPCOStatus: TcxGridDBColumn;
    tvContractAddendumOCIPAmount: TcxGridDBColumn;
    tvContractAddendumVersionComments: TcxGridDBColumn;
    tvContractAddendumNotes: TcxGridDBColumn;
    tvContractAddendumLoggedDate: TcxGridDBColumn;
    tvContractAddendumLoggedBy: TcxGridDBColumn;
    tvContractAddendumCancelledDate: TcxGridDBColumn;
    tvContractAddendumCOID: TcxGridDBColumn;
    tvContractAddendumCOVersion: TcxGridDBColumn;
    tvContractAddendumCOCancelledDate: TcxGridDBColumn;
    lvContractAddendum: TcxGridLevel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvContractAddendumDblClick(Sender: TObject);
    procedure tvContractAddendumEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FProjectID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmProjectBaseHouseContracts: TfrmProjectBaseHouseContracts;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmContractAddendumDEF;

procedure TfrmProjectBaseHouseContracts.FormShow(Sender: TObject);
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  qryContractAddendum.Close;
  qryContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
  qryContractAddendum.Open();
end;

procedure TfrmProjectBaseHouseContracts.tvContractAddendumDblClick(
  Sender: TObject);
var
  frmContractAddendumDEF : TfrmContractAddendumDEF;
  iRecordID: integer;
  sContractAddendumID, sPlanID, sChangeOrderID: String;

begin
  if tvContractAddendum.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvContractAddendum.Controller.SelectedRecords[0].RecordIndex;

  sContractAddendumID := VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumContractAddendumID.Index));
  sChangeOrderID := VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumCOID.Index));
  sPlanID := VarToStr(tvContractAddendum.DataController.GetValue(iRecordID, tvContractAddendumPlanID.Index));

  frmContractAddendumDEF := TfrmContractAddendumDEF.Create(Self);   //Base House Contract
  try
    frmContractAddendumDEF.ProjectID := FProjectID;
    frmContractAddendumDEF.ContractAddendumID := StrToIntDef(sContractAddendumID,0);
    frmContractAddendumDEF.ChangeOrderID := StrToIntDef(sChangeOrderID,0);
    frmContractAddendumDEF.PlanID := StrToIntDef(sPlanID,0);
    frmContractAddendumDEF.UserID := FUserID;
    frmContractAddendumDEF.ShowModal;
  finally
    frmContractAddendumDEF.Release;
  end;
end;

procedure TfrmProjectBaseHouseContracts.tvContractAddendumEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectBaseHouseContracts.btnNewClick(Sender: TObject);
var
  frmContractAddendumDEF : TfrmContractAddendumDEF;
begin
  frmContractAddendumDEF := TfrmContractAddendumDEF.Create(Self);   //Base House Contract
  try
    frmContractAddendumDEF.ProjectID := FProjectID;
    frmContractAddendumDEF.ContractAddendumID := 0;
    frmContractAddendumDEF.ChangeOrderID := 0;
    frmContractAddendumDEF.PlanID := 0;
    frmContractAddendumDEF.UserID := FUserID;
    frmContractAddendumDEF.ShowModal;
  finally
    frmContractAddendumDEF.Release;
  end;
end;

end.
