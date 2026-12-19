unit ufrmCalDoorPanelsDEF;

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
  TfrmCalDoorPanelsDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCalDoorPanels: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvPanels: TcxGridDBTableView;
    lvPanels: TcxGridLevel;
    grdPanels: TcxGrid;
    tvPanelsID: TcxGridDBColumn;
    tvPanelsDescription: TcxGridDBColumn;
    datCalDoorPanels: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryAllowOptionsCategories: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorPanelsBeforePost(DataSet: TDataSet);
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
  frmCalDoorPanelsDEF: TfrmCalDoorPanelsDEF;

implementation

{$R *.dfm}

uses udmOptionsPricing;

procedure TfrmCalDoorPanelsDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorPanels.Cancel;
  datCalDoorPanels.CancelUpdates;
end;

procedure TfrmCalDoorPanelsDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorPanels.State in [dsEdit, dsInsert] then datCalDoorPanels.Post;
  if datCalDoorPanels.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorPanels.CancelUpdates;
  end;
  datCalDoorPanels.Insert;
end;

procedure TfrmCalDoorPanelsDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorPanels.State in [dsEdit, dsInsert] then datCalDoorPanels.Post;
  SaveCategory;
end;

procedure TfrmCalDoorPanelsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorPanels.Active and ((datCalDoorPanels.State in [dsEdit, dsInsert]) or (datCalDoorPanels.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorPanelsDEF.AllowOptionsCategories(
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

function TfrmCalDoorPanelsDEF.AlreadyExists(const aSubCategory: String): boolean;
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

procedure TfrmCalDoorPanelsDEF.datCalDoorPanelsBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorPanelsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorPanels.State in [dsEdit, dsInsert] then datCalDoorPanels.Post;
  if datCalDoorPanels.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorPanels.CancelUpdates;
  end;
end;

procedure TfrmCalDoorPanelsDEF.FormShow(Sender: TObject);
begin
  datCalDoorPanels.Close;
  datCalDoorPanels.Open();
end;

procedure TfrmCalDoorPanelsDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorPanels.State in [dsEdit, dsInsert] then datCalDoorPanels.Post;
  if datCalDoorPanels.ChangeCount > 0 then
  begin
    dmOptionsPricing.conMPCS.StartTransaction;
    iErrors := datCalDoorPanels.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorPanels.CommitUpdates;
      dmOptionsPricing.conMPCS.Commit;
    end
    else
    dmOptionsPricing.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorPanelsDEF.tvPanelsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPanelsDescription) then AAllow := True;
end;

end.
