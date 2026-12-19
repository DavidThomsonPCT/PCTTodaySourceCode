unit ufrmChangeLogMasterCabinetFilesStatus;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxLabel, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxCurrencyEdit, cxDBLookupComboBox, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, System.StrUtils, System.UITypes;

type
  TfrmChangeLogMasterCabinetFilesStatus = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtContractor: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    lbVersion: TcxTextEdit;
    datChangelog: TFDQuery;
    dsChangelog: TDataSource;
    updProjectMasterCabinetFile: TFDCommand;
    JvCaptionPanel2: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    qryPCOStatus: TFDQuery;
    dsPCOStatus: TDataSource;
    grdChange: TcxGrid;
    tvChange: TcxGridDBTableView;
    lvChange: TcxGridLevel;
    tvChangeID: TcxGridDBColumn;
    tvChangeMasterCabinetFileID: TcxGridDBColumn;
    tvChangePCOStatusID: TcxGridDBColumn;
    tvChangeNotes: TcxGridDBColumn;
    tvChangeLoggedBy: TcxGridDBColumn;
    tvChangeLoggedDate: TcxGridDBColumn;
    tvChangeBaseDrawingsStatusID: TcxGridDBColumn;
    tvChangeReverseDrawingsStatusID: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styApproved: TcxStyle;
    styRequested: TcxStyle;
    styComplete: TcxStyle;
    tvChangeMerchDrawingsStatusID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure datChangelogNewRecord(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangelogAfterPost(DataSet: TDataSet);
    procedure tvChangePCOStatusIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FProjectID: integer;
    FVersion: integer;
    FCategory: string;
    FUserID: string;
    FMasterCabinetFileID: integer;
    { Private declarations }
  public
    { Public declarations }
    property MasterCabinetFileID: integer read FMasterCabinetFileID write FMasterCabinetFileID;
    property ProjectID: integer read FProjectID write FProjectID;
    property Version: integer read FVersion write FVersion;
    property Category: string read FCategory write FCategory;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmChangeLogMasterCabinetFilesStatus: TfrmChangeLogMasterCabinetFilesStatus;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments;

procedure TfrmChangeLogMasterCabinetFilesStatus.acCancelExecute(
  Sender: TObject);
begin
  datChangelog.Cancel;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.datChangelogAfterPost(
  DataSet: TDataSet);
var
  FStatusID: integer;
begin
  if FCategory = 'Overall' then FStatusID :=  DataSet.FieldByName('PCOStatusID').AsInteger
  else
  if FCategory = 'BaseDrawings' then FStatusID :=  DataSet.FieldByName('BaseDrawingsStatusID').AsInteger
  else
  if FCategory = 'MerchandisingDrawings' then FStatusID :=  DataSet.FieldByName('MerchDrawingsStatusID').AsInteger
  else
  if FCategory = 'ReverseDrawings' then FStatusID :=  DataSet.FieldByName('ReverseDrawingsStatusID').AsInteger;

  updProjectMasterCabinetFile.ParamByName('MasterCabinetFileID').AsInteger := DataSet.FieldByName('MasterCabinetFileID').AsInteger;
  updProjectMasterCabinetFile.ParamByName('Category').AsString := FCategory;
  updProjectMasterCabinetFile.ParamByName('StatusID').AsInteger := FStatusID;
  updProjectMasterCabinetFile.Execute();
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.datChangelogNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('Category').AsString := FCategory;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangeLog.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeLog.Post
    else
      datChangeLog.Cancel;
  end;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.FormShow(Sender: TObject);
begin
  tvChangePCOStatusID.Visible := FCategory = 'Overall';
  tvChangeBaseDrawingsStatusID.Visible  := FCategory = 'BaseDrawings';
  tvChangeMerchDrawingsStatusID.Visible  := FCategory = 'MerchandisingDrawings';
  tvChangeReverseDrawingsStatusID.Visible  := FCategory =  'ReverseDrawings';

  tvChangePCOStatusID.VisibleForCustomization := FCategory = 'Overall';
  tvChangeBaseDrawingsStatusID.VisibleForCustomization  := FCategory = 'BaseDrawings';
  tvChangeMerchDrawingsStatusID.VisibleForCustomization  := FCategory = 'MerchandisingDrawings';
  tvChangeReverseDrawingsStatusID.VisibleForCustomization  := FCategory =  'ReverseDrawings';

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  qryPCOStatus.Close;
  qryPCOStatus.Open();

  datChangelog.Close;
  datChangelog.ParamByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
  datChangelog.ParamByName('Category').AsString := FCategory;
  datChangelog.Open();

  lbVersion.Text := IntToStr(FVersion);
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.tvChangeCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.tvChangeColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.tvChangeEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if (tvChange.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangePCOStatusID) or
        (AItem = tvChangeBaseDrawingsStatusID) or
         (AItem = tvChangeMerchDrawingsStatusID) or
          (AItem = tvChangeReverseDrawingsStatusID) or
           (AItem = tvChangeNotes)) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.tvChangeEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.tvChangeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogMasterCabinetFilesStatus.tvChangePCOStatusIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, '6') then aStyle := styRequested
  else
  if ContainsText(cellValue, '1') then aStyle := styApproved
  else
  if ContainsText(cellValue, '5') then aStyle := styComplete
end;

end.
