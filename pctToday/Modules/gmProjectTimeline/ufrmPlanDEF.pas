unit ufrmPlanDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxMemo, cxDBEdit, cxTextEdit, cxLabel, cxMaskEdit, cxDropDownEdit,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCalendar, System.UITypes,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxCheckBox,
  cxImage, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, Vcl.Menus,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, Vcl.Buttons,
  cxDBLookupComboBox;

type
  TfrmPlanDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datPlan: TFDQuery;
    dsPlan: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel2: TcxLabel;
    edtPlan: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    mComments: TcxDBMemo;
    cxLabel4: TcxLabel;
    cbStandardGarageLocation: TcxDBComboBox;
    cbReverseGarageLocation: TcxDBComboBox;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtDiscontinuedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    edtDiscontinuedBy: TcxDBTextEdit;
    cmdCreateAmendments: TFDCommand;
    cmdUpdateGarageLocation: TFDCommand;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    RoomTypes1: TMenuItem;
    cxLabel10: TcxLabel;
    ckCorePlan: TcxDBCheckBox;
    acAddRoom: TAction;
    cxLabel12: TcxLabel;
    edtSortOrder: TcxDBCurrencyEdit;
    RoomCategories1: TMenuItem;
    cmdBackFill: TFDCommand;
    cxLabel11: TcxLabel;
    edtStartDate: TcxDBDateEdit;
    edtSQFT: TcxDBCurrencyEdit;
    edtPlanUsedCount: TcxDBCurrencyEdit;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPlanBeforePost(DataSet: TDataSet);
    procedure datPlanAfterPost(DataSet: TDataSet);
    procedure datPlanNewRecord(DataSet: TDataSet);
    procedure tvRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRoomsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure RoomCategories1Click(Sender: TObject);
  private
    FPlanID: integer;
    FUserID: String;
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPlanDEF: TfrmPlanDEF;

implementation

{$R *.dfm}

uses udmProjectTimeline, ufrmRoomImage, ufrmRoomLocationsDEF;

procedure TfrmPlanDEF.acCancelExecute(Sender: TObject);
begin
  datPlan.Cancel;
end;

procedure TfrmPlanDEF.acSaveExecute(Sender: TObject);
begin
  if datPlan.State in [dsEdit, dsinsert] then datPlan.Post;
end;

procedure TfrmPlanDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datPlan.Active and (datPlan.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPlanDEF.datPlanAfterPost(DataSet: TDataSet);
begin
  cmdCreateAmendments.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdCreateAmendments.ParamByName('PlanID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdCreateAmendments.Execute();

  cmdBackFill.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdBackFill.Execute();

  cmdUpdateGarageLocation.ParamByName('PlanID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdUpdateGarageLocation.Execute();
end;

procedure TfrmPlanDEF.datPlanBeforePost(DataSet: TDataSet);
begin
    if not(DataSet.FieldByName('DiscontinuedDate').IsNull) then
    DataSet.FieldByName('DiscontinuedBy').AsString := FUserID;
end;

procedure TfrmPlanDEF.datPlanNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmPlanDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datPlan.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datPlan.Post
    else
      datPlan.Cancel;
  end;
end;

procedure TfrmPlanDEF.FormShow(Sender: TObject);
begin
  datPlan.Close;
  datPlan.ParamByName('PlanID').AsInteger := FPlanID;
  datPlan.Open();
  ToolBar1.SetFocus;
end;

procedure TfrmPlanDEF.RoomCategories1Click(Sender: TObject);
var
  frmRoomLocationsDEF: TfrmRoomLocationsDEF;
begin
  frmRoomLocationsDEF := TfrmRoomLocationsDEF.Create(Self);
  try
    frmRoomLocationsDEF.ShowModal;
  finally
    frmRoomLocationsDEF.Release;
  end;
end;

procedure TfrmPlanDEF.tvRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPlanDEF.tvRoomsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
