unit ufrmChangeLogLotStatus;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, cxCurrencyEdit,
  cxDropDownEdit, System.UITypes, dxUIAClasses;

type
  TfrmChangeLogLotStatus = class(TForm)
    tvChange: TcxGridDBTableView;
    lvChange: TcxGridLevel;
    grdChange: TcxGrid;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    cxReadOnly: TcxStyle;
    tvChangeID: TcxGridDBColumn;
    tvChangeSpecHomeID: TcxGridDBColumn;
    tvChangeLoginDate: TcxGridDBColumn;
    tvChangeLoginBy: TcxGridDBColumn;
    tvChangeCancelledDate: TcxGridDBColumn;
    tvChangeCancelledBy: TcxGridDBColumn;
    tvChangeDescription: TcxGridDBColumn;
    tvChangeLongDescription: TcxGridDBColumn;
    updSpecHome: TADOCommand;
    procedure tvChangeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormShow(Sender: TObject);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
  private
    FSpecHomeID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property SpecHomeID: integer read FSpecHomeID write FSpecHomeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangeLogLotStatus: TfrmChangeLogLotStatus;

implementation

uses udmProdSchedule, ugasBinder;

{$R *.dfm}


procedure TfrmChangeLogLotStatus.FormClose(Sender: TObject;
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

procedure TfrmChangeLogLotStatus.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('SpecHomeID').Value := FSpecHomeID;
  datChangeLog.Open;
end;

procedure TfrmChangeLogLotStatus.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogLotStatus.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogLotStatus.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogLotStatus.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvChange.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeDescription) or
      (AItem = tvChangeLongDescription) or
       (AItem = tvChangeCancelledDate) or
        (AItem = tvChangeCancelledBy))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmChangeLogLotStatus.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogLotStatus.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogLotStatus.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmChangeLogLotStatus.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmChangeLogLotStatus.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogLotStatus.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updSpecHome.Parameters.ParamByName('SpecHomeID').Value := DataSet.FieldByName('SpecHomeID').AsInteger;
  updSpecHome.Parameters.ParamByName('Description').Value := DataSet.FieldByName('Description').AsString;
  updSpecHome.Parameters.ParamByName('LongDescription').Value := DataSet.FieldByName('LongDescription').AsString;
  updSpecHome.Execute;
end;

procedure TfrmChangeLogLotStatus.datChangeLogBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('SpecHomeID').IsNull then
  begin
    MessageDlg('Please select a Lot Status.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangeLogLotStatus.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SpecHomeID').AsInteger := FSpecHomeID;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
end;

end.

