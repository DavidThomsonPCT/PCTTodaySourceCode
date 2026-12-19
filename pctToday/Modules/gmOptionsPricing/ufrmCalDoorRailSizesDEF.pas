unit ufrmCalDoorRailSizesDEF;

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
  TfrmCalDoorRailSizesDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCalDoorRailSizes: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvRailSizes: TcxGridDBTableView;
    lvRailSizes: TcxGridLevel;
    grdRailSizes: TcxGrid;
    tvRailSizesID: TcxGridDBColumn;
    tvRailSizesDescription: TcxGridDBColumn;
    datCalDoorRailSizes: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryAllowOptionsCategories: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorRailSizesBeforePost(DataSet: TDataSet);
    procedure tvRailSizesEditing(Sender: TcxCustomGridTableView;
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
  frmCalDoorRailSizesDEF: TfrmCalDoorRailSizesDEF;

implementation

{$R *.dfm}

uses udmOptionsPricing;

procedure TfrmCalDoorRailSizesDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorRailSizes.Cancel;
  datCalDoorRailSizes.CancelUpdates;
end;

procedure TfrmCalDoorRailSizesDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorRailSizes.State in [dsEdit, dsInsert] then datCalDoorRailSizes.Post;
  if datCalDoorRailSizes.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorRailSizes.CancelUpdates;
  end;
  datCalDoorRailSizes.Insert;
end;

procedure TfrmCalDoorRailSizesDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorRailSizes.State in [dsEdit, dsInsert] then datCalDoorRailSizes.Post;
  SaveCategory;
end;

procedure TfrmCalDoorRailSizesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorRailSizes.Active and ((datCalDoorRailSizes.State in [dsEdit, dsInsert]) or (datCalDoorRailSizes.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorRailSizesDEF.AllowOptionsCategories(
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

function TfrmCalDoorRailSizesDEF.AlreadyExists(const aSubCategory: String): boolean;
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

procedure TfrmCalDoorRailSizesDEF.datCalDoorRailSizesBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorRailSizesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorRailSizes.State in [dsEdit, dsInsert] then datCalDoorRailSizes.Post;
  if datCalDoorRailSizes.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorRailSizes.CancelUpdates;
  end;
end;

procedure TfrmCalDoorRailSizesDEF.FormShow(Sender: TObject);
begin
  datCalDoorRailSizes.Close;
  datCalDoorRailSizes.Open();
end;

procedure TfrmCalDoorRailSizesDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorRailSizes.State in [dsEdit, dsInsert] then datCalDoorRailSizes.Post;
  if datCalDoorRailSizes.ChangeCount > 0 then
  begin
    dmOptionsPricing.conMPCS.StartTransaction;
    iErrors := datCalDoorRailSizes.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorRailSizes.CommitUpdates;
      dmOptionsPricing.conMPCS.Commit;
    end
    else
    dmOptionsPricing.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorRailSizesDEF.tvRailSizesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvRailSizesDescription) then AAllow := True;
end;

end.
