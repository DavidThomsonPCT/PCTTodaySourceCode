unit ufrmPreWalkDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB, System.Actions, Vcl.ActnList, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit,
  cxDBEdit, cxCheckBox, cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  System.UITypes;

type
  TfrmPreWalkDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    btnProcess: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    datPreWalk: TADODataSet;
    dsPreWalk: TDataSource;
    updJob: TADOCommand;
    pnlPreWalk: TJvCaptionPanel;
    pnlJobInfo: TJvCaptionPanel;
    datPreWalkID: TAutoIncField;
    datPreWalkJobNum: TStringField;
    datPreWalkDateofPreWalk: TDateTimeField;
    datPreWalkPreWalkBy: TStringField;
    datPreWalkIsThisaLivedinHouse: TStringField;
    datPreWalkSalePerson: TStringField;
    datPreWalkEmergencyCalls: TStringField;
    datPreWalkBreakers: TStringField;
    datPreWalkAreaClear: TStringField;
    datPreWalkSafetyCones: TStringField;
    datPreWalkHandRails: TStringField;
    datPreWalkRestRooms: TStringField;
    datPreWalkTruckAccess: TStringField;
    datPreWalkBuildingEntrance: TStringField;
    datPreWalkFloorProtection: TStringField;
    datPreWalkTypeFloorProtection: TStringField;
    datPreWalkPlaceCabinets: TStringField;
    datPreWalkInstallToeSkin: TStringField;
    datPreWalkCutDownCabinets: TStringField;
    datPreWalkInstallDays: TStringField;
    datPreWalkInstallerCount: TStringField;
    datPreWalkPlaceGarbage: TStringField;
    datPreWalkChargeGarbage: TStringField;
    datPreWalkStartTime: TStringField;
    datPreWalkProcessed: TBooleanField;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtDateofPreWalk: TcxDBDateEdit;
    edtPreWalkBy: TcxDBTextEdit;
    edtIsThisaLivedinHouse: TcxDBTextEdit;
    edtSalePerson: TcxDBTextEdit;
    edtEmergencyCalls: TcxDBTextEdit;
    edtBreakers: TcxDBTextEdit;
    edtAreaClear: TcxDBTextEdit;
    edtSafetyCones: TcxDBTextEdit;
    edtHandRails: TcxDBTextEdit;
    edtRestRooms: TcxDBTextEdit;
    edtTruckAccess: TcxDBTextEdit;
    edtBuildingEntrance: TcxDBTextEdit;
    edtFloorProtection: TcxDBTextEdit;
    edtTypeFloorProtection: TcxDBTextEdit;
    edtPlaceCabinets: TcxDBTextEdit;
    edtInstallToeSkin: TcxDBTextEdit;
    edtCutDownCabinets: TcxDBTextEdit;
    edtInstallDays: TcxDBTextEdit;
    edtInstallerCount: TcxDBTextEdit;
    edtPlaceGarbage: TcxDBTextEdit;
    edtChargeGarbage: TcxDBTextEdit;
    edtStartTime: TcxDBTextEdit;
    edtProcessed: TcxDBCheckBox;
    edtID: TcxDBCurrencyEdit;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    tvJobInfo: TcxGridDBTableView;
    lvJobInfo: TcxGridLevel;
    grdJobInfo: TcxGrid;
    tvJobInfoID: TcxGridDBColumn;
    tvJobInfoJobNum: TcxGridDBColumn;
    tvJobInfoPart: TcxGridDBColumn;
    tvJobInfoJob_name: TcxGridDBColumn;
    tvJobInfoJob_Location: TcxGridDBColumn;
    tvJobInfosvc_PlanWalkThruComp: TcxGridDBColumn;
    tvJobInfosvc_PlanWalkThru: TcxGridDBColumn;
    tvJobInfosvc_CompletedBy: TcxGridDBColumn;
    btnGetJobInfo: TButton;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnProcessClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvJobInfoEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnGetJobInfoClick(Sender: TObject);
    procedure datPreWalkAfterOpen(DataSet: TDataSet);
  private
    FID: integer;
    procedure GetJobInfo(const aJobNum: String);
    procedure UpdateJobPreWalk(const aJobNum: String);
    procedure SetID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmPreWalkDEF: TfrmPreWalkDEF;

implementation

{$R *.dfm}

uses udmPreWalks;

procedure TfrmPreWalkDEF.acCancelExecute(Sender: TObject);
begin
  datPreWalk.Cancel;
  datJobInfo.Cancel;
  GetJobInfo(datPreWalk.FieldByName('JobNum').AsString);
end;

procedure TfrmPreWalkDEF.acNewExecute(Sender: TObject);
begin
  if datPreWalk.State in [dsEdit, dsInsert] then datPreWalk.Post;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  datPreWalk.Insert;
end;

procedure TfrmPreWalkDEF.acSaveExecute(Sender: TObject);
begin
  if datPreWalk.State in [dsEdit, dsInsert] then datPreWalk.Post;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  UpdateJobPreWalk(datPreWalk.FieldByName('JobNum').AsString);
  GetJobinfo(edtJobNum.Text);
end;

procedure TfrmPreWalkDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPreWalk.Active and (datPreWalk.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);

  btnGetJobInfo.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean) and
    datPreWalk.Active and (datPreWalk.State in [dsBrowse]);
end;

procedure TfrmPreWalkDEF.btnGetJobInfoClick(Sender: TObject);
begin
  GetJobinfo(edtJobNum.Text);
end;

procedure TfrmPreWalkDEF.btnProcessClick(Sender: TObject);
begin
  UpdateJobPreWalk(datPreWalk.FieldByName('JobNum').AsString);
end;

procedure TfrmPreWalkDEF.datPreWalkAfterOpen(DataSet: TDataSet);
begin
//  edtJobNum.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtDateofPreWalk.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtPreWalkBy.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtIsThisaLivedinHouse.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtSalePerson.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtEmergencyCalls.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtBreakers.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtAreaClear.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtSafetyCones.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtHandRails.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtRestRooms.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtTruckAccess.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtBuildingEntrance.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtFloorProtection.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtTypeFloorProtection.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtPlaceCabinets.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtInstallToeSkin.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtCutDownCabinets.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtInstallDays.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtInstallerCount.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtPlaceGarbage.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtChargeGarbage.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
//  edtStartTime.Enabled := not(datPreWalk.FieldByName('Processed').AsBoolean);
end;

procedure TfrmPreWalkDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPreWalk.State in [dsEdit, dsinsert]) or (datJobInfo.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPreWalk.Post;
      datJobInfo.Post;
    end
    else
    begin
      datPreWalk.Cancel;
      datJobInfo.Cancel;
    end;
  end;
end;

procedure TfrmPreWalkDEF.FormShow(Sender: TObject);
begin
  datPreWalk.Close;
  datPreWalk.Parameters.ParamByName('ID').Value := FID;
  datPreWalk.Open;
  if datPreWalk.RecordCount = 0 then
    datPreWalk.Insert;

  if datPreWalk.FieldByName('Processed').AsBoolean then
  begin

  end;
  GetJobInfo(datPreWalk.FieldByName('JobNum').AsString);
end;

procedure TfrmPreWalkDEF.GetJobInfo(const aJobNum: String);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobNum').Value := aJobNum;
  datJobinfo.Open;
end;

procedure TfrmPreWalkDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmPreWalkDEF.tvJobInfoEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobInfosvc_PlanWalkThruComp then AAllow := True;
end;

procedure TfrmPreWalkDEF.UpdateJobPreWalk(const aJobNum: String);
begin
  Screen.Cursor := crSQLWait;
  try
    updJob.Parameters.ParamByName('JobNum').Value := aJobNum;
    updJob.Execute;
  finally
    datPreWalk.Close;
    datPreWalk.Open;
    GetJobInfo(datPreWalk.FieldByName('JobNum').AsString);
  end;
  Screen.Cursor := crDefault;
end;

end.
