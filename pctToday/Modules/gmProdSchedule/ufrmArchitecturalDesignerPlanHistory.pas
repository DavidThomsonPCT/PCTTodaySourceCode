unit ufrmArchitecturalDesignerPlanHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Menus, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxHyperLinkEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.StdCtrls, cxButtons, Data.Win.ADODB, cxDBEdit, cxLabel, Vcl.ExtCtrls,
  cxMemo, Vcl.Clipbrd, ShellApi;

type
  TfrmArchitecturalDesignerPlanHistory = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    edtPart: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    btnNewPlan: TcxButton;
    tvPlans: TcxGridDBTableView;
    lvPlans: TcxGridLevel;
    grdPlans: TcxGrid;
    qryPlans: TADODataSet;
    dsPlans: TDataSource;
    tvPlansID: TcxGridDBColumn;
    tvPlansJobID: TcxGridDBColumn;
    tvPlansPlanType: TcxGridDBColumn;
    tvPlansDocumentName: TcxGridDBColumn;
    tvPlansFileName: TcxGridDBColumn;
    tvPlansDocumentDate: TcxGridDBColumn;
    tvPlansLinkToDocument: TcxGridDBColumn;
    tvPlansComments: TcxGridDBColumn;
    pmCopy: TPopupMenu;
    CopyFileNametoClipboard1: TMenuItem;
    btnJobFolderLink: TcxButton;
    tvPlansLoggedBy: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansCancelledBy: TcxGridDBColumn;
    tvPlansCancelledDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNewPlanClick(Sender: TObject);
    procedure tvPlansCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPlansDblClick(Sender: TObject);
    procedure qryPlansAfterOpen(DataSet: TDataSet);
    procedure CopyFileNametoClipboard1Click(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure tvPlansLinkToDocumentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FJobID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmArchitecturalDesignerPlanHistory: TfrmArchitecturalDesignerPlanHistory;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmArchitecturalDesignerPlanDEF;

procedure TfrmArchitecturalDesignerPlanHistory.btnJobFolderLinkClick(
  Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmArchitecturalDesignerPlanHistory.btnNewPlanClick(Sender: TObject);
var
  frmArchitecturalDesignerPlanDEF: TfrmArchitecturalDesignerPlanDEF;
begin
  frmArchitecturalDesignerPlanDEF := TfrmArchitecturalDesignerPlanDEF.Create(Self);
  try
    frmArchitecturalDesignerPlanDEF.ID := 0;
    frmArchitecturalDesignerPlanDEF.JobID := FJobID;
    frmArchitecturalDesignerPlanDEF.BuilderInitials := qryJobInfo.FieldByName('Builderinitials').AsString;
    frmArchitecturalDesignerPlanDEF.JobName := qryJobInfo.FieldByName('Job_Name').AsString;
    frmArchitecturalDesignerPlanDEF.UserID := FUserID;
    frmArchitecturalDesignerPlanDEF.ShowModal;
  finally
    frmArchitecturalDesignerPlanDEF.Release;
    qryPlans.Close;
    qryPlans.Parameters.ParamByName('JobID').Value := FJobID;
    qryPlans.Open;
  end;
end;

procedure TfrmArchitecturalDesignerPlanHistory.CopyFileNametoClipboard1Click(
  Sender: TObject);
var
  iRecordID : integer;
  sFileName: String;
begin
  inherited;
  if tvPlans.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
  sFileName :=  VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansFileName.Index));
  Clipboard.AsText := sFileName;
end;

procedure TfrmArchitecturalDesignerPlanHistory.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmArchitecturalDesignerPlanHistory.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryPlans.Close;
  qryPlans.Parameters.ParamByName('JobID').Value := FJobID;
  qryPlans.Open;

  tvPlans.DataController.Filter.BeginUpdate;
  try
    tvPlans.DataController.Filter.Root.Clear;
    tvPlans.DataController.Filter.Root.AddItem(tvPlansCancelledDate, foEqual,NULL,'is Blank');
  finally
    tvPlans.DataController.Filter.Active := True;
    tvPlans.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmArchitecturalDesignerPlanHistory.qryPlansAfterOpen(
  DataSet: TDataSet);
begin
  tvPlans.DataController.Groups.FullExpand
end;

procedure TfrmArchitecturalDesignerPlanHistory.tvPlansCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue)
end;

procedure TfrmArchitecturalDesignerPlanHistory.tvPlansDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sID: String;
  frmArchitecturalDesignerPlanDEF: TfrmArchitecturalDesignerPlanDEF;
begin
  if tvPlans.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
  sID := tvPlans.DataController.GetValue(iRecordID, tvPlansID.Index);
  frmArchitecturalDesignerPlanDEF := TfrmArchitecturalDesignerPlanDEF.Create(Self);
  try
    frmArchitecturalDesignerPlanDEF.ID := StrToIntDef(sID,0);
    frmArchitecturalDesignerPlanDEF.JobID := FJobID;
    frmArchitecturalDesignerPlanDEF.BuilderInitials := qryJobInfo.FieldByName('Builderinitials').AsString;
    frmArchitecturalDesignerPlanDEF.JobName := qryJobInfo.FieldByName('Job_Name').AsString;
    frmArchitecturalDesignerPlanDEF.UserID := FUserID;
    frmArchitecturalDesignerPlanDEF.ShowModal;
  finally
    frmArchitecturalDesignerPlanDEF.Release;
    qryPlans.Close;
    qryPlans.Parameters.ParamByName('JobID').Value := FJobID;
    qryPlans.Open;
  end;
end;

procedure TfrmArchitecturalDesignerPlanHistory.tvPlansEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
//  if (AItem = tvPlansLinkToDocument) or (AItem = tvPlansFileName) then AAllow := True;
  if (AItem = tvPlansLinkToDocument) then AAllow := True;
end;

procedure TfrmArchitecturalDesignerPlanHistory.tvPlansLinkToDocumentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if Length(AText) > 0 then
    AText := ExtractFileName(AText);
end;

end.
