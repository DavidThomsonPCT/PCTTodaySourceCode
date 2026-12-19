unit ufrmProjectFinishSelections;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ToolWin, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxCurrencyEdit, cxDBLookupComboBox, cxCheckBox, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxTextEdit, cxDBEdit, Vcl.StdCtrls, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.Actions, Vcl.ActnList, Vcl.Grids, Vcl.DBGrids,
  JvExControls, JvLabel, JvDBControls;

type
  TfrmProjectFinishSelections = class(TForm)
    pnlToolBar: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    Label1: TLabel;
    edtProjectName: TcxDBTextEdit;
    Label2: TLabel;
    edtBuilder: TcxDBTextEdit;
    datProjectWood: TFDQuery;
    qryWoodTypes: TFDQuery;
    qryFinishes: TFDQuery;
    qryDoorStyles: TFDQuery;
    dsProjectWood: TDataSource;
    dsWoodTypes: TDataSource;
    dsFinishes: TDataSource;
    dsDoorStyles: TDataSource;
    tvWood: TcxGridDBTableView;
    lvWood: TcxGridLevel;
    grdProject: TcxGrid;
    tvWoodProjectID: TcxGridDBColumn;
    tvWoodWoodTypeID: TcxGridDBColumn;
    tvWoodSelected: TcxGridDBColumn;
    datProjectFinish: TFDQuery;
    dsProjectFinish: TDataSource;
    lvFinish: TcxGridLevel;
    tvFinish: TcxGridDBTableView;
    tvFinishProjectID: TcxGridDBColumn;
    tvFinishFinishID: TcxGridDBColumn;
    tvFinishSelected: TcxGridDBColumn;
    lvDoor: TcxGridLevel;
    tvDoor: TcxGridDBTableView;
    datProjectDoor: TFDQuery;
    dsProjectDoor: TDataSource;
    tvDoorProjectID: TcxGridDBColumn;
    tvDoorDoorStyleID: TcxGridDBColumn;
    tvDoorSelected: TcxGridDBColumn;
    tvWoodColumn1: TcxGridDBColumn;
    cmdProjectWood: TFDCommand;
    cmdProjectFinish: TFDCommand;
    cmdProjectDoor: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure tvWoodEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFinishEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDoorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
  private
    FProjectID: integer;
    procedure SaveProjectChoices;
    procedure GetProjectData(Const aProjectID: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmProjectFinishSelections: TfrmProjectFinishSelections;

implementation

{$R *.dfm}

uses udmOptionChoices;

procedure TfrmProjectFinishSelections.acCancelExecute(Sender: TObject);
begin
  if datProjectWood.State in [dsEdit, dsinsert] then datProjectWood.Post;
  if datProjectFinish.State in [dsEdit, dsinsert] then datProjectFinish.Post;
  if datProjectDoor.State in [dsEdit, dsinsert] then datProjectDoor.Post;

  if datProjectWood.ChangeCount > 0 then datProjectWood.CancelUpdates;
  if datProjectFinish.ChangeCount > 0 then datProjectFinish.CancelUpdates;
  if datProjectDoor.ChangeCount > 0 then datProjectDoor.CancelUpdates;
end;

procedure TfrmProjectFinishSelections.acSaveExecute(Sender: TObject);
begin
  SaveProjectChoices;
  GetProjectData(FProjectID);
end;

procedure TfrmProjectFinishSelections.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProjectWood.Active and ((datProjectWood.State in [dsEdit,dsInsert]) or (datProjectWood.ChangeCount > 0))) or
     (datProjectFinish.Active and ((datProjectFinish.State in [dsEdit,dsInsert]) or (datProjectFinish.ChangeCount > 0))) or
      (datProjectDoor.Active and ((datProjectDoor.State in [dsEdit,dsInsert]) or (datProjectDoor.ChangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectFinishSelections.FormShow(Sender: TObject);
begin
  qryWoodTypes.Close;
  qryWoodTypes.Open();

  qryFinishes.Close;
  qryFinishes.Open();

  qryDoorStyles.Close;
  qryDoorStyles.Open();

  GetProjectData(FProjectID);
end;

procedure TfrmProjectFinishSelections.GetProjectData(const aProjectID: integer);
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := aProjectID;
  qryProjectInfo.Open();

  datProjectWood.Close;
  datProjectWood.ParamByName('ProjectID').AsInteger := aProjectID;
  datProjectWood.Open();

  datProjectFinish.Close;
  datProjectFinish.ParamByName('ProjectID').AsInteger := aProjectID;
  datProjectFinish.Open();

  datProjectDoor.Close;
  datProjectDoor.ParamByName('ProjectID').AsInteger := aProjectID;
  datProjectDoor.Open();
end;

procedure TfrmProjectFinishSelections.SaveProjectChoices;
begin
  if datProjectWood.State in [dsEdit, dsinsert] then datProjectWood.Post;
  if datProjectFinish.State in [dsEdit, dsinsert] then datProjectFinish.Post;
  if datProjectDoor.State in [dsEdit, dsinsert] then datProjectDoor.Post;

  if datProjectWood.ChangeCount > 0 then
  begin
    datProjectWood.DisableControls;
    datProjectWood.First;
    while not datProjectWood.eof do
    begin
      cmdProjectWood.ParamByName('ProjectID').AsInteger := datProjectWood.FieldByName('ProjectID').AsInteger;
      cmdProjectWood.ParamByName('WoodTypeID').AsInteger := datProjectWood.FieldByName('WoodTypeID').AsInteger;
      cmdProjectWood.ParamByName('Selected').AsBoolean := datProjectWood.FieldByName('Selected').AsBoolean;
      cmdProjectWood.Execute();

      datProjectWood.Next;
    end;
    datProjectWood.EnableControls;
    datProjectWood.First;
  end;

  if datProjectFinish.ChangeCount > 0 then
  begin
    datProjectFinish.DisableControls;
    datProjectFinish.First;
    while not datProjectFinish.eof do
    begin
      cmdProjectFinish.ParamByName('ProjectID').AsInteger := datProjectFinish.FieldByName('ProjectID').AsInteger;
      cmdProjectFinish.ParamByName('FinishID').AsInteger := datProjectFinish.FieldByName('FinishID').AsInteger;
      cmdProjectFinish.ParamByName('Selected').AsBoolean := datProjectFinish.FieldByName('Selected').AsBoolean;
      cmdProjectFinish.Execute();

      datProjectFinish.Next;
    end;
    datProjectFinish.EnableControls;
    datProjectFinish.First;
  end;

  if datProjectDoor.ChangeCount > 0 then
  begin
    datProjectDoor.DisableControls;
    datProjectDoor.First;
    while not datProjectDoor.eof do
    begin
      cmdProjectDoor.ParamByName('ProjectID').AsInteger := datProjectDoor.FieldByName('ProjectID').AsInteger;
      cmdProjectDoor.ParamByName('DoorStypeID').AsInteger := datProjectDoor.FieldByName('DoorStyleID').AsInteger;
      cmdProjectDoor.ParamByName('Selected').AsBoolean := datProjectDoor.FieldByName('Selected').AsBoolean;
      cmdProjectDoor.Execute();

      datProjectDoor.Next;
    end;
    datProjectDoor.EnableControls;
    datProjectDoor.First;
  end;
end;

procedure TfrmProjectFinishSelections.tvDoorEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvDoorSelected then AAllow := True;
end;

procedure TfrmProjectFinishSelections.tvFinishEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvFinishSelected then AAllow := True;
end;

procedure TfrmProjectFinishSelections.tvWoodEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvWoodSelected then AAllow := True;
end;

end.
