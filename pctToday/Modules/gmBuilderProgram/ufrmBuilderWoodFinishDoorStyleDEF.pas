unit ufrmBuilderWoodFinishDoorStyleDEF;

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
  JvExControls, JvLabel, JvDBControls, System.UITypes;

type
  TfrmBuilderWoodFinishDoorStyleDEF = class(TForm)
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
    qryBuilderInfo: TFDQuery;
    dsBuilderInfo: TDataSource;
    Label2: TLabel;
    edtBuilder: TcxDBTextEdit;
    datBuilderWood: TFDQuery;
    dsBuilderWood: TDataSource;
    tvWood: TcxGridDBTableView;
    lvWood: TcxGridLevel;
    grdBuilder: TcxGrid;
    tvWoodBuilderID: TcxGridDBColumn;
    tvWoodWoodTypeID: TcxGridDBColumn;
    tvWoodSelected: TcxGridDBColumn;
    datBuilderFinish: TFDQuery;
    dsBuilderFinish: TDataSource;
    lvFinish: TcxGridLevel;
    tvFinish: TcxGridDBTableView;
    tvFinishBuilderID: TcxGridDBColumn;
    tvFinishFinishID: TcxGridDBColumn;
    tvFinishSelected: TcxGridDBColumn;
    lvDoor: TcxGridLevel;
    tvDoor: TcxGridDBTableView;
    datBuilderDoor: TFDQuery;
    dsBuilderDoor: TDataSource;
    tvDoorBuilderID: TcxGridDBColumn;
    tvDoorDoorStyleID: TcxGridDBColumn;
    tvDoorSelected: TcxGridDBColumn;
    tvWoodWoodType: TcxGridDBColumn;
    cmdBuilderWood: TFDCommand;
    cmdBuilderFinish: TFDCommand;
    cmdBuilderDoor: TFDCommand;
    Label1: TLabel;
    edtProjectName: TcxDBTextEdit;
    tvFinishFinish: TcxGridDBColumn;
    tvDoorDoorStyle: TcxGridDBColumn;
    datBuilderDoorBuilderID: TIntegerField;
    datBuilderDoorDoorStyleID: TIntegerField;
    datBuilderDoorDoorStyle: TStringField;
    datBuilderDoorSelected: TBooleanField;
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
    procedure grdBuilderActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
  private
    FBuilderID: integer;
    procedure SaveBuilderChoices;
    procedure GetBuilderData(Const aBuilderID: integer);
    { Private declarations }
  public
    { Public declarations }
    property BuilderID: integer read FBuilderID write FBuilderID;
  end;

var
  frmBuilderWoodFinishDoorStyleDEF: TfrmBuilderWoodFinishDoorStyleDEF;

implementation

{$R *.dfm}

uses udmBuilderProgram;

procedure TfrmBuilderWoodFinishDoorStyleDEF.acCancelExecute(Sender: TObject);
begin
  if datBuilderWood.State in [dsEdit, dsinsert] then datBuilderWood.Post;
  if datBuilderFinish.State in [dsEdit, dsinsert] then datBuilderFinish.Post;
  if datBuilderDoor.State in [dsEdit, dsinsert] then datBuilderDoor.Post;

  if datBuilderWood.ChangeCount > 0 then datBuilderWood.CancelUpdates;
  if datBuilderFinish.ChangeCount > 0 then datBuilderFinish.CancelUpdates;
  if datBuilderDoor.ChangeCount > 0 then datBuilderDoor.CancelUpdates;
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.acSaveExecute(Sender: TObject);
begin
  SaveBuilderChoices;
  GetBuilderData(FBuilderID);
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datBuilderWood.Active and ((datBuilderWood.State in [dsEdit,dsInsert]) or (datBuilderWood.ChangeCount > 0))) or
     (datBuilderFinish.Active and ((datBuilderFinish.State in [dsEdit,dsInsert]) or (datBuilderFinish.ChangeCount > 0))) or
      (datBuilderDoor.Active and ((datBuilderDoor.State in [dsEdit,dsInsert]) or (datBuilderDoor.ChangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.FormShow(Sender: TObject);
begin
  GetBuilderData(FBuilderID);
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.GetBuilderData(const aBuilderID: integer);
begin
  qryBuilderInfo.Close;
  qryBuilderInfo.ParamByName('BuilderID').AsInteger := aBuilderID;
  qryBuilderInfo.Open();

  datBuilderWood.Close;
  datBuilderWood.ParamByName('BuilderID').AsInteger := aBuilderID;
  datBuilderWood.Open();

  datBuilderFinish.Close;
  datBuilderFinish.ParamByName('BuilderID').AsInteger := aBuilderID;
  datBuilderFinish.Open();

  datBuilderDoor.Close;
  datBuilderDoor.ParamByName('BuilderID').AsInteger := aBuilderID;
  datBuilderDoor.Open();
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.grdBuilderActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
var
  sFilter: String;
begin
  if ALevel = lvFinish then
  begin
    SaveBuilderChoices;
    GetBuilderData(FBuilderID);
    sFilter := '';
    if datBuilderWood.State in [dsEdit, dsinsert] then datBuilderWood.Post;
    datBuilderFinish.DisableControls;
    datBuilderWood.DisableControls;
    datBuilderWood.First;
    while not datBuilderWood.eof do
    begin
      if datBuilderWood.FieldByName('Selected').AsBoolean then
      begin
        sFilter := sFilter + datBuilderWood.FieldByName('WoodTypeID').AsString + ', ';
      end;
      datBuilderWood.Next;
    end;

    if Length(sFilter) = 0 then
    begin
      MessageDlg('Please select Wood Types.', mtError, [mbOK], 0);
      grdBuilder.ActiveLevel := lvWood;
    end
    else
    begin
//      datBuilderFinish.Filtered := True;
//      datBuilderFinish.Filter := 'WoodTypeID IN ('+sFilter+')';
//      datBuilderFinish.Filtered := True;
      datBuilderWood.EnableControls;
      datBuilderFinish.EnableControls;
      datBuilderWood.First;
      datBuilderFinish.First;
    end;
  end;
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.SaveBuilderChoices;
begin
  if datBuilderWood.State in [dsEdit, dsinsert] then datBuilderWood.Post;
  if datBuilderFinish.State in [dsEdit, dsinsert] then datBuilderFinish.Post;
  if datBuilderDoor.State in [dsEdit, dsinsert] then datBuilderDoor.Post;

  if datBuilderWood.ChangeCount > 0 then
  begin
    datBuilderWood.DisableControls;
    datBuilderWood.First;
    while not datBuilderWood.eof do
    begin
      cmdBuilderWood.ParamByName('BuilderID').AsInteger := FBuilderID;
      cmdBuilderWood.ParamByName('WoodTypeID').AsInteger := datBuilderWood.FieldByName('WoodTypeID').AsInteger;
      cmdBuilderWood.ParamByName('Selected').AsBoolean := datBuilderWood.FieldByName('Selected').AsBoolean;
      cmdBuilderWood.Execute();

      datBuilderWood.Next;
    end;
    datBuilderWood.EnableControls;
    datBuilderWood.First;
  end;

  if datBuilderFinish.ChangeCount > 0 then
  begin
    datBuilderFinish.DisableControls;
    datBuilderFinish.First;
    while not datBuilderFinish.eof do
    begin
      cmdBuilderFinish.ParamByName('BuilderID').AsInteger := FBuilderID;
      cmdBuilderFinish.ParamByName('FinishID').AsInteger := datBuilderFinish.FieldByName('FinishID').AsInteger;
      cmdBuilderFinish.ParamByName('Selected').AsBoolean := datBuilderFinish.FieldByName('Selected').AsBoolean;
      cmdBuilderFinish.Execute();

      datBuilderFinish.Next;
    end;
    datBuilderFinish.EnableControls;
    datBuilderFinish.First;
  end;

  if datBuilderDoor.ChangeCount > 0 then
  begin
    datBuilderDoor.DisableControls;
    datBuilderDoor.First;
    while not datBuilderDoor.eof do
    begin
      cmdBuilderDoor.ParamByName('BuilderID').AsInteger := FBuilderID;
      cmdBuilderDoor.ParamByName('DoorStyleID').AsInteger := datBuilderDoor.FieldByName('DoorStyleID').AsInteger;
      cmdBuilderDoor.ParamByName('Selected').AsBoolean := datBuilderDoor.FieldByName('Selected').AsBoolean;
      cmdBuilderDoor.Execute();

      datBuilderDoor.Next;
    end;
    datBuilderDoor.EnableControls;
    datBuilderDoor.First;
  end;
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.tvDoorEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvDoorSelected then AAllow := True;
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.tvFinishEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvFinishSelected then AAllow := True;
end;

procedure TfrmBuilderWoodFinishDoorStyleDEF.tvWoodEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvWoodSelected then AAllow := True;
end;

end.


