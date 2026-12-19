unit ufrmWalkinsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxMemo, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxTextEdit, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ExtCtrls, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, cxSpinEdit, cxTimeEdit,
  cxCalendar, cxImageComboBox, cxCheckBox, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, System.UITypes,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxDBEditorLnks,
  dxPSTextLnk, dxPSContainerLnk;

type
  TfrmWalkinsDEF = class(TForm)
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ActionToolBar1: TActionToolBar;
    pnlPrint: TPanel;
    pnlFollowUps: TJvCaptionPanel;
    pnlWalkInInfo: TJvCaptionPanel;
    pnlMeetingInfo: TJvCaptionPanel;
    pnlProjectInfo: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    datWalkIn: TFDQuery;
    dsWalkIn: TDataSource;
    qryCities: TFDQuery;
    dsCities: TDataSource;
    edtName: TcxDBTextEdit;
    edtPhone: TcxDBTextEdit;
    edtEmail: TcxDBTextEdit;
    edtStreetNumber: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    cbCity: TcxDBLookupComboBox;
    edtZip: TcxDBTextEdit;
    mNotes: TcxDBMemo;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    edtWalkInDate: TcxDBDateEdit;
    edtWalkInTime: TcxDBTimeEdit;
    qryMeetingWith: TFDQuery;
    dsMeetingWith: TDataSource;
    cbMeetingWithBadgeNumber: TcxDBLookupComboBox;
    cbLocation: TcxDBComboBox;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    edtContractorName: TcxDBTextEdit;
    ckRemodel: TcxDBCheckBox;
    ckNewConstruction: TcxDBCheckBox;
    ckAddition: TcxDBCheckBox;
    ckKitchen: TcxDBCheckBox;
    ckBath: TcxDBCheckBox;
    ckEntertainmentCenter: TcxDBCheckBox;
    ckWholeHouse: TcxDBCheckBox;
    cxLabel18: TcxLabel;
    cbCabinets: TcxDBImageComboBox;
    cxLabel19: TcxLabel;
    cbAppliances: TcxDBImageComboBox;
    cxLabel20: TcxLabel;
    cbSolidSurfaces: TcxDBImageComboBox;
    cxLabel21: TcxLabel;
    cbFlooring: TcxDBImageComboBox;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    lvFollowUps: TcxGridLevel;
    datFollowUps: TFDQuery;
    dsFollowUps: TDataSource;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsWalkInID: TcxGridDBColumn;
    tvFollowUpsLoggedDate: TcxGridDBColumn;
    tvFollowUpsLoggedBy: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsActionTaken: TcxGridDBColumn;
    tvFollowUpsFollowUpDate: TcxGridDBColumn;
    qryActionTaken: TFDQuery;
    dsActionTaken: TDataSource;
    acPrint: TAction;
    PrintDialog1: TPrintDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure datWalkInNewRecord(DataSet: TDataSet);
    procedure datWalkInAfterPost(DataSet: TDataSet);
    procedure datFollowUpsBeforePost(DataSet: TDataSet);
    procedure acPrintExecute(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmWalkinsDEF: TfrmWalkinsDEF;

implementation

{$R *.dfm}

uses udmWalkins;

procedure TfrmWalkinsDEF.acCancelExecute(Sender: TObject);
begin
  datWalkIn.Cancel;
  datFollowUps.Cancel;
end;

procedure TfrmWalkinsDEF.acNewExecute(Sender: TObject);
begin
  if datWalkIn.State in [dsInsert, dsEdit] then datWalkIn.Post;
  if datFollowUps.State in [dsInsert, dsEdit] then datFollowUps.Post;
  edtName.SetFocus;
end;

procedure TfrmWalkinsDEF.acPrintExecute(Sender: TObject);
begin
  dxComponentPrinter1.Preview();
end;

procedure TfrmWalkinsDEF.acSaveExecute(Sender: TObject);
begin
  if datWalkIn.State in [dsInsert, dsEdit] then datWalkIn.Post;
  if datFollowUps.State in [dsInsert, dsEdit] then datFollowUps.Post;
end;

procedure TfrmWalkinsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datWalkIn.Active and (datWalkIn.State in [dsInsert, dsEdit])) or
     (datFollowUps.Active and (datFollowUps.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmWalkinsDEF.datFollowUpsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('WalkInID').AsInteger := FID;
end;

procedure TfrmWalkinsDEF.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WalkInID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmWalkinsDEF.datWalkInAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmWalkinsDEF.datWalkInNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('State').AsString := 'CA';
end;

procedure TfrmWalkinsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datWalkIn.State in [dsEdit, dsinsert]) or (datFollowUps.State in [dsinsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datWalkIn.State in [dsEdit, dsinsert] then datWalkIn.Post;
      if datFollowUps.State in [dsEdit, dsinsert] then datFollowUps.Post;
    end
    else
    begin
      datWalkIn.Cancel;
      datFollowUps.Cancel;
    end;
  end;
end;

procedure TfrmWalkinsDEF.FormShow(Sender: TObject);
begin
  qryCities.Close;
  qryCities.Open();

  qryMeetingWith.Close;
  qryMeetingWith.Open();

  qryActionTaken.Close;
  qryActionTaken.Open();

  datWalkIn.Close;
  datWalkIn.ParamByName('ID').AsInteger := FID;
  datWalkIn.Open();

  datFollowUps.Close;
  datFollowUps.ParamByName('WalkInID').AsInteger := FID;
  datFollowUps.Open();
end;

procedure TfrmWalkinsDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmWalkinsDEF.tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmWalkinsDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWalkinsDEF.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if (tvFollowUps.Controller.FocusedRowIndex = -1) and
      ((AItem = tvFollowUpsContact) or
        (AItem = tvFollowUpsComments) or
         (AItem = tvFollowUpsActionTaken) or
          (AItem = tvFollowUpsFollowUpDate)) then
   AAllow := True
end;

procedure TfrmWalkinsDEF.tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmWalkinsDEF.tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvFollowUps.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
