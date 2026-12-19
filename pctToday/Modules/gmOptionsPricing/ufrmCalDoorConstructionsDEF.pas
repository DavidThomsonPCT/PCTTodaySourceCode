unit ufrmCalDoorConstructionsDEF;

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
  TfrmCalDoorConstructionsDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCategories: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvConstructions: TcxGridDBTableView;
    lvConstructions: TcxGridLevel;
    grdConstructions: TcxGrid;
    tvConstructionsID: TcxGridDBColumn;
    tvConstructionsDescription: TcxGridDBColumn;
    datCalDoorConstructions: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryAllowOptionsCategories: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorConstructionsBeforePost(DataSet: TDataSet);
    procedure tvConstructionsEditing(Sender: TcxCustomGridTableView;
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
  frmCalDoorConstructionsDEF: TfrmCalDoorConstructionsDEF;

implementation

{$R *.dfm}

uses udmOptionsPricing;

procedure TfrmCalDoorConstructionsDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorConstructions.Cancel;
  datCalDoorConstructions.CancelUpdates;
end;

procedure TfrmCalDoorConstructionsDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorConstructions.State in [dsEdit, dsInsert] then datCalDoorConstructions.Post;
  if datCalDoorConstructions.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorConstructions.CancelUpdates;
  end;
  datCalDoorConstructions.Insert;
end;

procedure TfrmCalDoorConstructionsDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorConstructions.State in [dsEdit, dsInsert] then datCalDoorConstructions.Post;
  SaveCategory;
end;

procedure TfrmCalDoorConstructionsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorConstructions.Active and ((datCalDoorConstructions.State in [dsEdit, dsInsert]) or (datCalDoorConstructions.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorConstructionsDEF.AllowOptionsCategories(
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

function TfrmCalDoorConstructionsDEF.AlreadyExists(const aSubCategory: String): boolean;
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

procedure TfrmCalDoorConstructionsDEF.datCalDoorConstructionsBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorConstructionsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorConstructions.State in [dsEdit, dsInsert] then datCalDoorConstructions.Post;
  if datCalDoorConstructions.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorConstructions.CancelUpdates;
  end;
end;

procedure TfrmCalDoorConstructionsDEF.FormShow(Sender: TObject);
begin
  datCalDoorConstructions.Close;
  datCalDoorConstructions.Open();
end;

procedure TfrmCalDoorConstructionsDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorConstructions.State in [dsEdit, dsInsert] then datCalDoorConstructions.Post;
  if datCalDoorConstructions.ChangeCount > 0 then
  begin
    dmOptionsPricing.conMPCS.StartTransaction;
    iErrors := datCalDoorConstructions.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorConstructions.CommitUpdates;
      dmOptionsPricing.conMPCS.Commit;
    end
    else
    dmOptionsPricing.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorConstructionsDEF.tvConstructionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvConstructionsDescription) then AAllow := True;
end;

end.
