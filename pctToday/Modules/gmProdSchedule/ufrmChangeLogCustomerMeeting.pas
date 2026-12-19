unit ufrmChangeLogCustomerMeeting;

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
  cxDropDownEdit, System.UITypes, dxUIAClasses, cxTimeEdit, Vcl.StdCtrls,
  cxButtons;

type
  TfrmChangeLogCustomerMeeting = class(TForm)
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
    updCustomerMeetingDate: TADOCommand;
    tvChangeID: TcxGridDBColumn;
    tvChangeJobID: TcxGridDBColumn;
    tvChangeComments: TcxGridDBColumn;
    tvChangeLoggedBy: TcxGridDBColumn;
    tvChangeLoggedDate: TcxGridDBColumn;
    tvChangeMeetingDate: TcxGridDBColumn;
    tvChangeMeetingTime: TcxGridDBColumn;
    btnCancelMeeting: TcxButton;
    updCanelledMeeting: TADOCommand;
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
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
    procedure btnCancelMeetingClick(Sender: TObject);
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
  frmChangeLogCustomerMeeting: TfrmChangeLogCustomerMeeting;

implementation

uses udmProdSchedule, ugasBinder;

{$R *.dfm}


procedure TfrmChangeLogCustomerMeeting.FormClose(Sender: TObject;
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

procedure TfrmChangeLogCustomerMeeting.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangeLog.Open;
end;

procedure TfrmChangeLogCustomerMeeting.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogCustomerMeeting.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogCustomerMeeting.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogCustomerMeeting.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChange.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeMeetingDate) or
        (AItem = tvChangeMeetingTime) or
         (AItem = tvChangeComments))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmChangeLogCustomerMeeting.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogCustomerMeeting.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogCustomerMeeting.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmChangeLogCustomerMeeting.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmChangeLogCustomerMeeting.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogCustomerMeeting.btnCancelMeetingClick(Sender: TObject);
begin
  if (MessageDlg('Cancel Meeting?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    updCanelledMeeting.Parameters.ParamByName('JobID').Value := FJobID;
    updCanelledMeeting.Parameters.ParamByName('UserID').Value := FUserID;
    updCanelledMeeting.Execute;
    datChangeLog.Close;
    datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
    datChangeLog.Open;
  end;
end;

procedure TfrmChangeLogCustomerMeeting.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updCustomerMeetingDate.Parameters.ParamByName('JobID').Value := FJobID;
  updCustomerMeetingDate.Parameters.ParamByName('MeetingDate').Value := DataSet.FieldByName('MeetingDate').AsDateTime;
  updCustomerMeetingDate.Execute;
end;

procedure TfrmChangeLogCustomerMeeting.datChangeLogBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('MeetingDate').IsNull then
  begin
    MessageDlg('Please enter a Meeting Date and Time.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Comments.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangeLogCustomerMeeting.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

end.

