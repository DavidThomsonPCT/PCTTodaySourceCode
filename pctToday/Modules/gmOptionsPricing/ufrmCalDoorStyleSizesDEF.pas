unit ufrmCalDoorStyleSizesDEF;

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
  TfrmCalDoorStyleSizesDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCalDoorStyleSizes: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvStyleSizes: TcxGridDBTableView;
    lvStyleSizes: TcxGridLevel;
    grdStyleSizes: TcxGrid;
    tvStyleSizesID: TcxGridDBColumn;
    tvStyleSizesDescription: TcxGridDBColumn;
    datCalDoorStyleSizes: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryAllowOptionsCategories: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorStyleSizesBeforePost(DataSet: TDataSet);
    procedure tvStyleSizesEditing(Sender: TcxCustomGridTableView;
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
  frmCalDoorStyleSizesDEF: TfrmCalDoorStyleSizesDEF;

implementation

{$R *.dfm}

uses udmOptionsPricing;

procedure TfrmCalDoorStyleSizesDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorStyleSizes.Cancel;
  datCalDoorStyleSizes.CancelUpdates;
end;

procedure TfrmCalDoorStyleSizesDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorStyleSizes.State in [dsEdit, dsInsert] then datCalDoorStyleSizes.Post;
  if datCalDoorStyleSizes.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorStyleSizes.CancelUpdates;
  end;
  datCalDoorStyleSizes.Insert;
end;

procedure TfrmCalDoorStyleSizesDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorStyleSizes.State in [dsEdit, dsInsert] then datCalDoorStyleSizes.Post;
  SaveCategory;
end;

procedure TfrmCalDoorStyleSizesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorStyleSizes.Active and ((datCalDoorStyleSizes.State in [dsEdit, dsInsert]) or (datCalDoorStyleSizes.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorStyleSizesDEF.AllowOptionsCategories(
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

function TfrmCalDoorStyleSizesDEF.AlreadyExists(const aSubCategory: String): boolean;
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

procedure TfrmCalDoorStyleSizesDEF.datCalDoorStyleSizesBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorStyleSizesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorStyleSizes.State in [dsEdit, dsInsert] then datCalDoorStyleSizes.Post;
  if datCalDoorStyleSizes.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorStyleSizes.CancelUpdates;
  end;
end;

procedure TfrmCalDoorStyleSizesDEF.FormShow(Sender: TObject);
begin
  datCalDoorStyleSizes.Close;
  datCalDoorStyleSizes.Open();
end;

procedure TfrmCalDoorStyleSizesDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorStyleSizes.State in [dsEdit, dsInsert] then datCalDoorStyleSizes.Post;
  if datCalDoorStyleSizes.ChangeCount > 0 then
  begin
    dmOptionsPricing.conMPCS.StartTransaction;
    iErrors := datCalDoorStyleSizes.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorStyleSizes.CommitUpdates;
      dmOptionsPricing.conMPCS.Commit;
    end
    else
    dmOptionsPricing.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorStyleSizesDEF.tvStyleSizesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvStyleSizesDescription) then AAllow := True;
end;

end.
