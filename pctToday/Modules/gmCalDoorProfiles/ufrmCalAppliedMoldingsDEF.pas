unit ufrmCalDoorAppliedMoldingsDEF;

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
  TfrmCalDoorAppliedMoldingsDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCalDoorAppliedMoldings: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvPanels: TcxGridDBTableView;
    lvPanels: TcxGridLevel;
    grdPanels: TcxGrid;
    tvPanelsID: TcxGridDBColumn;
    tvPanelsDescription: TcxGridDBColumn;
    datCalDoorAppliedMoldings: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryAllowOptionsCategories: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorAppliedMoldingsBeforePost(DataSet: TDataSet);
    procedure tvPanelsEditing(Sender: TcxCustomGridTableView;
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
  frmCalDoorAppliedMoldingsDEF: TfrmCalDoorAppliedMoldingsDEF;

implementation

{$R *.dfm}

uses udmOptionsPricing;

procedure TfrmCalDoorAppliedMoldingsDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorAppliedMoldings.Cancel;
  datCalDoorAppliedMoldings.CancelUpdates;
end;

procedure TfrmCalDoorAppliedMoldingsDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorAppliedMoldings.State in [dsEdit, dsInsert] then datCalDoorAppliedMoldings.Post;
  if datCalDoorAppliedMoldings.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorAppliedMoldings.CancelUpdates;
  end;
  datCalDoorAppliedMoldings.Insert;
end;

procedure TfrmCalDoorAppliedMoldingsDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorAppliedMoldings.State in [dsEdit, dsInsert] then datCalDoorAppliedMoldings.Post;
  SaveCategory;
end;

procedure TfrmCalDoorAppliedMoldingsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorAppliedMoldings.Active and ((datCalDoorAppliedMoldings.State in [dsEdit, dsInsert]) or (datCalDoorAppliedMoldings.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorAppliedMoldingsDEF.AllowOptionsCategories(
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

function TfrmCalDoorAppliedMoldingsDEF.AlreadyExists(const aSubCategory: String): boolean;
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

procedure TfrmCalDoorAppliedMoldingsDEF.datCalDoorAppliedMoldingsBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorAppliedMoldingsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorAppliedMoldings.State in [dsEdit, dsInsert] then datCalDoorAppliedMoldings.Post;
  if datCalDoorAppliedMoldings.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorAppliedMoldings.CancelUpdates;
  end;
end;

procedure TfrmCalDoorAppliedMoldingsDEF.FormShow(Sender: TObject);
begin
  datCalDoorAppliedMoldings.Close;
  datCalDoorAppliedMoldings.Open();
end;

procedure TfrmCalDoorAppliedMoldingsDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorAppliedMoldings.State in [dsEdit, dsInsert] then datCalDoorAppliedMoldings.Post;
  if datCalDoorAppliedMoldings.ChangeCount > 0 then
  begin
    dmOptionsPricing.conMPCS.StartTransaction;
    iErrors := datCalDoorAppliedMoldings.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorAppliedMoldings.CommitUpdates;
      dmOptionsPricing.conMPCS.Commit;
    end
    else
    dmOptionsPricing.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorAppliedMoldingsDEF.tvPanelsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPanelsDescription) then AAllow := True;
end;

end.
