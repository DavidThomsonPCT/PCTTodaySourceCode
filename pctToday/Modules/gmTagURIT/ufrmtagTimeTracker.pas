unit ufrmtagTimeTracker;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin, cxCalendar, System.Actions,
  Vcl.ActnList, System.UITypes, System.DateUtils, cxButtonEdit;

type
  TfrmtagTimeTracker = class(TForm)
    datTime: TFDQuery;
    dsTime: TDataSource;
    pnltagTracker: TJvCaptionPanel;
    tvTime: TcxGridDBTableView;
    lvTime: TcxGridLevel;
    grdTime: TcxGrid;
    tvTimeID: TcxGridDBColumn;
    tvTimetagMainID: TcxGridDBColumn;
    tvTimeTaskDate: TcxGridDBColumn;
    tvTimeMinutesWorked: TcxGridDBColumn;
    tvTimeUserID: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnKill: TButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    tvTimeHoursWorked: TcxGridDBColumn;
    datTimeID: TFDAutoIncField;
    datTimetagMainID: TIntegerField;
    datTimeTaskDate: TSQLTimeStampField;
    datTimeMinutesWorked: TIntegerField;
    datTimeUserID: TStringField;
    datTimeHoursWorked: TFMTBCDField;
    datTimeStart: TDateTimeField;
    datTimeEnd: TDateTimeField;
    tvTimeStart: TcxGridDBColumn;
    tvTimeEnd: TcxGridDBColumn;
    datTimeStartEnd: TIntegerField;
    tvTimeStartEnd: TcxGridDBColumn;
    tvTimeAdd: TcxGridDBColumn;
    procedure datTimeNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvTimeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTimeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datTimeCalcFields(DataSet: TDataSet);
    procedure tvTimeAddPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    FtagMainID: integer;
    FUserID: string;
    procedure SaveTime;
    { Private declarations }
  public
    { Public declarations }
    property tagMainID: integer read FtagMainID write FtagMainID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmtagTimeTracker: TfrmtagTimeTracker;

implementation

{$R *.dfm}

uses udmTagURIT;

procedure TfrmtagTimeTracker.acCancelExecute(Sender: TObject);
begin
  datTime.Cancel;
end;

procedure TfrmtagTimeTracker.acSaveExecute(Sender: TObject);
begin
  if datTime.State in [dsEdit,dsInsert] then datTime.Post;
  SaveTime;
end;

procedure TfrmtagTimeTracker.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTime.Active and (datTime.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmtagTimeTracker.datTimeCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('StartEnd').AsInteger :=
    MinutesBetween(DataSet.FieldByName('End').AsDateTime, DataSet.FieldByName('Start').AsDateTime);
end;

procedure TfrmtagTimeTracker.datTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('tagMainID').AsInteger := FtagMainID;
  DataSet.FieldByName('UserID').AsString := FUserID;
  DataSet.FieldByName('TaskDate').AsDateTime := Now;
end;

procedure TfrmtagTimeTracker.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datTime.State in [dsEdit,dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datTime.Post
    else
      datTime.Cancel;
  end;
end;

procedure TfrmtagTimeTracker.FormShow(Sender: TObject);
begin
  datTime.Close;
  datTime.ParamByName('tagMainID').AsInteger := FtagMainID;
  datTime.Open();
end;

procedure TfrmtagTimeTracker.SaveTime;
var
  iErrors: integer;
begin
  if datTime.State in [dsEdit, dsInsert] then datTime.Post;
  if datTime.ChangeCount > 0 then
  begin
    dmTagURIT.conITAssetsV2.StartTransaction;
    iErrors := datTime.ApplyUpdates;
    if iErrors = 0 then
    begin
      datTime.CommitUpdates;
      dmTagURIT.conITAssetsV2.Commit;
    end
    else
    dmTagURIT.conITAssetsV2.Rollback;
  end;
end;

procedure TfrmtagTimeTracker.tvTimeAddPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  if not(datTime.State in [dsEdit]) then datTime.Edit;
  datTime.FieldByName('MinutesWorked').AsInteger :=
   datTime.FieldByName('MinutesWorked').AsInteger + datTime.FieldByName('StartEnd').AsInteger;
  datTime.FieldByName('Start').Clear;
  datTime.FieldByName('End').Clear;
end;

procedure TfrmtagTimeTracker.tvTimeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmtagTimeTracker.tvTimeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvTimeTaskDate) or (AItem = tvTimeMinutesWorked) or
      (AItem = tvTimeStart) or (AItem = tvTimeEnd) or (AItem = tvTimeAdd) then AAllow := True;
end;

end.
