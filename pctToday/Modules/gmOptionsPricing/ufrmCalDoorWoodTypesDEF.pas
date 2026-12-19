unit ufrmCalDoorWoodTypesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, dxUIAClasses,
  cxMemo;

type
  TfrmCalDoorWoodTypesDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCalDoorWoodTypes: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvWoodTypes: TcxGridDBTableView;
    lvWoodTypes: TcxGridLevel;
    grdWoodTypes: TcxGrid;
    tvWoodTypesID: TcxGridDBColumn;
    tvWoodTypesDescription: TcxGridDBColumn;
    datCalDoorWoodTypes: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryAllowOptionsCategories: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorWoodTypesBeforePost(DataSet: TDataSet);
    procedure tvWoodTypesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
    function AlreadyExists(const aSubCategory: String): boolean;
    procedure SaveCategory;
    function AllowOptionsCategories(const aUserID: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCalDoorWoodTypesDEF: TfrmCalDoorWoodTypesDEF;

implementation

{$R *.dfm}

uses udmOptionsPricing;

procedure TfrmCalDoorWoodTypesDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorWoodTypes.Cancel;
  datCalDoorWoodTypes.CancelUpdates;
end;

procedure TfrmCalDoorWoodTypesDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorWoodTypes.State in [dsEdit, dsInsert] then datCalDoorWoodTypes.Post;
  if datCalDoorWoodTypes.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorWoodTypes.CancelUpdates;
  end;
  datCalDoorWoodTypes.Insert;
end;

procedure TfrmCalDoorWoodTypesDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorWoodTypes.State in [dsEdit, dsInsert] then datCalDoorWoodTypes.Post;
  SaveCategory;
end;

procedure TfrmCalDoorWoodTypesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorWoodTypes.Active and ((datCalDoorWoodTypes.State in [dsEdit, dsInsert]) or (datCalDoorWoodTypes.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorWoodTypesDEF.AllowOptionsCategories(
  const aUserID: String): boolean;
begin
  Result := False;
  qryAllowOptionsCategories.Close;
  qryAllowOptionsCategories.ParamByName('UserID').AsString := aUserID;
  qryAllowOptionsCategories.Open();
  if qryAllowOptionsCategories.RecordCount = 1 then
    Result := qryAllowOptionsCategories.FieldByName('AllowOptionsCategories').AsBoolean;
  qryAllowOptionsCategories.Close;
end;

function TfrmCalDoorWoodTypesDEF.AlreadyExists(const aSubCategory: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Category').AsString := aSubCategory;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmCalDoorWoodTypesDEF.datCalDoorWoodTypesBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorWoodTypesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorWoodTypes.State in [dsEdit, dsInsert] then datCalDoorWoodTypes.Post;
  if datCalDoorWoodTypes.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorWoodTypes.CancelUpdates;
  end;
end;

procedure TfrmCalDoorWoodTypesDEF.FormShow(Sender: TObject);
begin
  datCalDoorWoodTypes.Close;
  datCalDoorWoodTypes.Open();
end;

procedure TfrmCalDoorWoodTypesDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorWoodTypes.State in [dsEdit, dsInsert] then datCalDoorWoodTypes.Post;
  if datCalDoorWoodTypes.ChangeCount > 0 then
  begin
    dmOptionsPricing.conMPCS.StartTransaction;
    iErrors := datCalDoorWoodTypes.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorWoodTypes.CommitUpdates;
      dmOptionsPricing.conMPCS.Commit;
    end
    else
    dmOptionsPricing.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorWoodTypesDEF.tvWoodTypesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvWoodTypesDescription) then AAllow := True;
end;

end.
