unit ufrmChangeOrderHistory;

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
  TfrmChangeOrderHistory = class(TForm)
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
    tvChangeOrders: TcxGridDBTableView;
    lvChangeOrders: TcxGridLevel;
    grdChangeOrders: TcxGrid;
    qryChangeOrders: TADODataSet;
    dsChangeOrders: TDataSource;
    tvChangeOrdersID: TcxGridDBColumn;
    tvChangeOrdersJobID: TcxGridDBColumn;
    tvChangeOrdersFileName: TcxGridDBColumn;
    tvChangeOrdersDocumentDate: TcxGridDBColumn;
    tvChangeOrdersLinkToDocument: TcxGridDBColumn;
    tvChangeOrdersComments: TcxGridDBColumn;
    pmCopy: TPopupMenu;
    CopyFileNametoClipboard1: TMenuItem;
    btnJobFolderLink: TcxButton;
    tvChangeOrdersLoggedBy: TcxGridDBColumn;
    tvChangeOrdersLoggedDate: TcxGridDBColumn;
    tvChangeOrdersCancelledBy: TcxGridDBColumn;
    tvChangeOrdersCancelledDate: TcxGridDBColumn;
    tvChangeOrdersAppliedLotsComments: TcxGridDBColumn;
    tvChangeOrdersArchiectDesignPlansFileName: TcxGridDBColumn;
    tvChangeOrdersProposalFilename: TcxGridDBColumn;
    tvChangeOrdersProposalComments: TcxGridDBColumn;
    tvChangeOrdersStage: TcxGridDBColumn;
    tvChangeOrdersCancelledComments: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNewPlanClick(Sender: TObject);
    procedure tvChangeOrdersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeOrdersDblClick(Sender: TObject);
    procedure qryChangeOrdersAfterOpen(DataSet: TDataSet);
    procedure CopyFileNametoClipboard1Click(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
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
  frmChangeOrderHistory: TfrmChangeOrderHistory;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmChangeOrderDEF;

procedure TfrmChangeOrderHistory.btnJobFolderLinkClick(
  Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmChangeOrderHistory.btnNewPlanClick(Sender: TObject);
var
  frmChangeOrderDEF: TfrmChangeOrderDEF;
begin
  frmChangeOrderDEF := TfrmChangeOrderDEF.Create(Self);
  try
    frmChangeOrderDEF.ID := 0;
    frmChangeOrderDEF.JobID := FJobID;
    frmChangeOrderDEF.BuilderInitials := qryJobInfo.FieldByName('Builderinitials').AsString;
    frmChangeOrderDEF.JobName := qryJobInfo.FieldByName('Job_Name').AsString;
    frmChangeOrderDEF.UserID := FUserID;
    frmChangeOrderDEF.ShowModal;
  finally
    frmChangeOrderDEF.Release;
    qryChangeOrders.Close;
    qryChangeOrders.Parameters.ParamByName('JobID').Value := FJobID;
    qryChangeOrders.Open;
  end;
end;

procedure TfrmChangeOrderHistory.CopyFileNametoClipboard1Click(
  Sender: TObject);
var
  iRecordID : integer;
  sFileName: String;
begin
  inherited;
  if tvChangeOrders.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvChangeOrders.Controller.SelectedRecords[0].RecordIndex;
  sFileName :=  VarToStr(tvChangeOrders.DataController.GetValue(iRecordID, tvChangeOrdersFileName.Index));
  Clipboard.AsText := sFileName;
end;

procedure TfrmChangeOrderHistory.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmChangeOrderHistory.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryChangeOrders.Close;
  qryChangeOrders.Parameters.ParamByName('JobID').Value := FJobID;
  qryChangeOrders.Open;

  tvChangeOrders.DataController.Filter.BeginUpdate;
  try
    tvChangeOrders.DataController.Filter.Root.Clear;
    tvChangeOrders.DataController.Filter.Root.AddItem(tvChangeOrdersCancelledDate, foEqual,NULL,'is Blank');
  finally
    tvChangeOrders.DataController.Filter.Active := True;
    tvChangeOrders.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmChangeOrderHistory.qryChangeOrdersAfterOpen(
  DataSet: TDataSet);
begin
  tvChangeOrders.DataController.Groups.FullExpand
end;

procedure TfrmChangeOrderHistory.tvChangeOrdersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue)
end;

procedure TfrmChangeOrderHistory.tvChangeOrdersDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sID: String;
  frmChangeOrderDEF: TfrmChangeOrderDEF;
begin
  if tvChangeOrders.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvChangeOrders.Controller.SelectedRecords[0].RecordIndex;
  sID := tvChangeOrders.DataController.GetValue(iRecordID, tvChangeOrdersID.Index);
  frmChangeOrderDEF := TfrmChangeOrderDEF.Create(Self);
  try
    frmChangeOrderDEF.ID := StrToIntDef(sID,0);
    frmChangeOrderDEF.JobID := FJobID;
    frmChangeOrderDEF.BuilderInitials := qryJobInfo.FieldByName('Builderinitials').AsString;
    frmChangeOrderDEF.JobName := qryJobInfo.FieldByName('Job_Name').AsString;
    frmChangeOrderDEF.UserID := FUserID;
    frmChangeOrderDEF.ShowModal;
  finally
    frmChangeOrderDEF.Release;
    qryChangeOrders.Close;
    qryChangeOrders.Parameters.ParamByName('JobID').Value := FJobID;
    qryChangeOrders.Open;
  end;
end;

procedure TfrmChangeOrderHistory.tvChangeOrdersEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
//  if (AItem = tvPlansLinkToDocument) or (AItem = tvPlansFileName) then AAllow := True;
  if (AItem = tvChangeOrdersLinkToDocument) then AAllow := True;
end;

end.
