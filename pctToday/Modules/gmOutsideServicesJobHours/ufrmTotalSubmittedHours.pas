unit ufrmTotalSubmittedHours;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  cxTextEdit, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, PCTExpandAll, PCTCollapseAll, PCTPrintPreview, PCTPrint, Vcl.ComCtrls,
  Vcl.ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, PCTResetGrid,
  PCTRefreshButton, System.Actions, Vcl.ActnList, Datasnap.Provider,
  Datasnap.DBClient, cxCalendar, cxCheckBox, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon;

type
  TfrmTotalSubmittedHours = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    ToolButton5: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton6: TToolButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    datNeedsReview: TADODataSet;
    dsNeedsReview: TDataSource;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnRefreshData: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    cdsNeedsReview: TClientDataSet;
    dspNeedsReview: TDataSetProvider;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton7: TToolButton;
    tvInstallerName: TcxGridDBColumn;
    tvTotalHours: TcxGridDBColumn;
    tvReviewed: TcxGridDBColumn;
    tvReviewedBy: TcxGridDBColumn;
    tvReviewedDate: TcxGridDBColumn;
    updNeedsReview: TADOCommand;
    datNeedsReviewInstallerName: TWideStringField;
    datNeedsReviewReviewed: TBooleanField;
    datNeedsReviewReviewedBy: TWideStringField;
    datNeedsReviewReviewedDate: TDateTimeField;
    datNeedsReviewDateStartTime: TDateTimeField;
    datNeedsReviewTotalHours: TFMTBCDField;
    tvDateStartTime: TcxGridDBColumn;
    tvsubmittingUser: TcxGridDBColumn;
    datNeedsReviewsubmittingUser: TStringField;
    procedure FormShow(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cdsNeedsReviewBeforePost(DataSet: TDataSet);
    procedure tvCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmTotalSubmittedHours: TfrmTotalSubmittedHours;

implementation

{$R *.dfm}

uses udmJobHours, ufrmTimeCardsDEF;

procedure TfrmTotalSubmittedHours.acCancelExecute(Sender: TObject);
begin
  cdsNeedsReview.Cancel;
  if cdsNeedsReview.ChangeCount > 0 then cdsNeedsReview.CancelUpdates;
end;

procedure TfrmTotalSubmittedHours.acSaveExecute(Sender: TObject);
begin
  if cdsNeedsReview.State in [dsEdit, dsInsert] then cdsNeedsReview.Post;
  if cdsNeedsReview.ChangeCount > 0 then cdsNeedsReview.ApplyUpdates(0);
end;

procedure TfrmTotalSubmittedHours.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (cdsNeedsReview.Active) then
  begin
    acCancel.Enabled :=
      ((cdsNeedsReview.ChangeCount > 0) or (cdsNeedsReview.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsNeedsReview.ChangeCount > 0) or (cdsNeedsReview.State in [dsEdit, dsInsert]));
  end
  else
  begin
    acCancel.Enabled := False;
    acSave.Enabled := False;
  end;
end;

procedure TfrmTotalSubmittedHours.cdsNeedsReviewBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Reviewed').AsBoolean then
  begin
    DataSet.FieldByName('ReviewedBy').AsString := FUserID;
    DataSet.FieldByName('ReviewedDate').AsDateTime := Now;
  end;
end;

procedure TfrmTotalSubmittedHours.FormShow(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    updNeedsReview.Execute;

    cdsNeedsReview.Close;
    cdsNeedsReview.Open;

    with tv.DataController.Filter do
    begin
      try
        BeginUpdate;
        Active := False;
        Root.Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvReviewed, foEqual, '0', 'Not Reviewed');
        Active := True;
      finally
        EndUpdate;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmTotalSubmittedHours.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmTotalSubmittedHours.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTotalSubmittedHours.tvDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmTimeCardsDEF: TfrmTimeCardsDEF;
  sSubmittedUser, sInstallerName, sWorkedDate: String;
  dtWorkedDate: TDateTime;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;
  if not(VarIsNull(tv.DataController.GetValue(iRecordID, tvInstallerName.Index))) then
  begin
    try
      sSubmittedUser := VarToStr(tv.DataController.GetValue(iRecordID, tvInstallerName.Index));
      sInstallerName := VarToStr(tv.DataController.GetValue(iRecordID, tvInstallerName.Index));
      sWorkedDate := VarToStr(tv.DataController.GetValue(iRecordID, tvDateStartTime.Index));
      dtWorkedDate := StrToDate(sWorkedDate);

      frmTimeCardsDEF := TfrmTimeCardsDEF.Create(Self);
      frmTimeCardsDEF.SubmittedUser := sSubmittedUser;
      frmTimeCardsDEF.InstallerName := sInstallerName;
      frmTimeCardsDEF.WorkedDate := dtWorkedDate;
      frmTimeCardsDEF.ShowModal;
    finally
      frmTimeCardsDEF.Free;
    end;
    cdsNeedsReview.Close;
    cdsNeedsReview.Open;
  end;
  tv.DataController.DataSet.Locate('submittingUser', sSubmittedUser,[]);
  Screen.Cursor := crDefault;
end;

procedure TfrmTotalSubmittedHours.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if AItem = tvReviewed then AAllow := True else AAllow := False;
end;

end.
