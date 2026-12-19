unit ufrmBuilderInvoiceInstructionsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, cxMemo, cxDBEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Data.DB, Data.Win.ADODB, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.StdCtrls, System.UITypes,
  udmAccounting;

type
  TfrmBuilderInvoiceInstructionsDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    datBuilder: TADODataSet;
    dsBuilder: TDataSource;
    qryContractors: TADODataSet;
    dsContractors: TDataSource;
    mInvoiceProcess: TcxDBMemo;
    cxLabel2: TcxLabel;
    tvProcess: TcxGridDBTableView;
    lvProcess: TcxGridLevel;
    grdProcess: TcxGrid;
    tvProcessBuilderID: TcxGridDBColumn;
    tvProcessInvoiceProcess: TcxGridDBColumn;
    cxLabel1: TcxLabel;
    qryVersion: TADODataSet;
    dsVersions: TDataSource;
    cbBillingSheetVersion: TcxDBLookupComboBox;
    btnAddImage: TButton;
    qryIsIT: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datBuilderNewRecord(DataSet: TDataSet);
    procedure btnAddImageClick(Sender: TObject);
    procedure tvProcessCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cbBillingSheetVersionEnter(Sender: TObject);
  private
    FContractorID: integer;
    FUserID: String;
    FdmAccounting: TdmAccounting;
    function IsIT(): boolean;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
    property dmAccounting: TdmAccounting read FdmAccounting write FdmAccounting;
  end;

var
  frmBuilderInvoiceInstructionsDEF: TfrmBuilderInvoiceInstructionsDEF;

implementation

{$R *.dfm}

uses ufrmBillingSheetImageDEF, ufrmBillingSheetImages;

procedure TfrmBuilderInvoiceInstructionsDEF.acCancelExecute(Sender: TObject);
begin
  datBuilder.Cancel;
end;

procedure TfrmBuilderInvoiceInstructionsDEF.acSaveExecute(Sender: TObject);
begin
  if datBuilder.State in [dsEdit, dsinsert] then datBuilder.Post;
end;

procedure TfrmBuilderInvoiceInstructionsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datBuilder.Active and (datBuilder.State in [dsEdit, dsInsert]);
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmBuilderInvoiceInstructionsDEF.btnAddImageClick(Sender: TObject);
var
  frmBillingSheetImageDEF: TfrmBillingSheetImageDEF;
begin
  frmBillingSheetImageDEF := TfrmBillingSheetImageDEF.Create(Self);
  try
    frmBillingSheetImageDEF.dmAccounting := dmAccounting;
    frmBillingSheetImageDEF.ShowModal;
  finally
    frmBillingSheetImageDEF.Release;
    qryVersion.Close;
    qryVersion.Open;
    datBuilder.Close;
    datBuilder.Open;
    end;
end;

procedure TfrmBuilderInvoiceInstructionsDEF.cbBillingSheetVersionEnter(
  Sender: TObject);
var
  frmBillingSheetImages: TfrmBillingSheetImages;
  FBookMark : TBookmark;
begin
  FBookMark := TcxGridDBTableView(grdProcess.ActiveView).DataController.DataSet.BookMark;
  frmBillingSheetImages := TfrmBillingSheetImages.Create(Self);
  try
    frmBillingSheetImages.BuilderID := FContractorID;
    frmBillingSheetImages.ShowModal;
  finally
    frmBillingSheetImages.Release;
    qryVersion.Close;
    qryVersion.Open;

    datBuilder.Close;
    datBuilder.Open;
    TcxGridDBTableView(grdProcess.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvProcess.DataController.Search.Locate(tvProcessBuilderID.Index, IntToStr(FContractorID))
  end;
  mInvoiceProcess.SetFocus;
end;

procedure TfrmBuilderInvoiceInstructionsDEF.datBuilderNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('BuilderID').AsInteger := FContractorID;
end;

procedure TfrmBuilderInvoiceInstructionsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datBuilder.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datBuilder.Post
    else
      datBuilder.Cancel;
  end;
end;

procedure TfrmBuilderInvoiceInstructionsDEF.FormShow(Sender: TObject);
begin
  btnAddImage.Enabled := IsIT;

  qryContractors.Close;
  qryContractors.Open;

  qryVersion.Close;
  qryVersion.Open;

  datBuilder.Close;
  datBuilder.Open;
end;

function TfrmBuilderInvoiceInstructionsDEF.IsIT: boolean;
begin
  Result := False;
  qryIsIT.Close;
  qryIsIT.Parameters.ParamByName('UserID').Value := FUserID;
  qryIsIT.Open;
  if qryIsIT.RecordCount = 1 then
  begin
    Result := qryIsIT.FieldByName('IsIT').AsBoolean;
  end;
  qryIsIT.Close;
end;

procedure TfrmBuilderInvoiceInstructionsDEF.tvProcessCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  sBuilderID: String;
begin
  if tvProcess.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvProcess.Controller.SelectedRecords[0].RecordIndex;
  sBuilderID := tvProcess.DataController.GetValue(iRecordID, tvProcessBuilderID.Index);
  FContractorID := StrToIntDef(sBuilderID,0);
end;

end.
