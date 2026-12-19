unit ufrmCalDoorInsideEdgesDEF;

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
  TfrmCalDoorInsideEdgesDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCalDoorInsideEdges: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvInside: TcxGridDBTableView;
    lvInside: TcxGridLevel;
    grdInside: TcxGrid;
    tvInsideID: TcxGridDBColumn;
    tvInsideDescription: TcxGridDBColumn;
    datCalDoorInsideEdges: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorInsideEdgesBeforePost(DataSet: TDataSet);
    procedure tvInsideEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
    function AlreadyExists(const aSubCategory: String): boolean;
    procedure SaveCategory;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCalDoorInsideEdgesDEF: TfrmCalDoorInsideEdgesDEF;

implementation

{$R *.dfm}

uses udmCalDoorProfiles;

procedure TfrmCalDoorInsideEdgesDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorInsideEdges.Cancel;
  datCalDoorInsideEdges.CancelUpdates;
end;

procedure TfrmCalDoorInsideEdgesDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorInsideEdges.State in [dsEdit, dsInsert] then datCalDoorInsideEdges.Post;
  if datCalDoorInsideEdges.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorInsideEdges.CancelUpdates;
  end;
  datCalDoorInsideEdges.Insert;
end;

procedure TfrmCalDoorInsideEdgesDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorInsideEdges.State in [dsEdit, dsInsert] then datCalDoorInsideEdges.Post;
  SaveCategory;
end;

procedure TfrmCalDoorInsideEdgesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorInsideEdges.Active and ((datCalDoorInsideEdges.State in [dsEdit, dsInsert]) or (datCalDoorInsideEdges.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorInsideEdgesDEF.AlreadyExists(const aSubCategory: String): boolean;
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

procedure TfrmCalDoorInsideEdgesDEF.datCalDoorInsideEdgesBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorInsideEdgesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorInsideEdges.State in [dsEdit, dsInsert] then datCalDoorInsideEdges.Post;
  if datCalDoorInsideEdges.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorInsideEdges.CancelUpdates;
  end;
end;

procedure TfrmCalDoorInsideEdgesDEF.FormShow(Sender: TObject);
begin
  datCalDoorInsideEdges.Close;
  datCalDoorInsideEdges.Open();
end;

procedure TfrmCalDoorInsideEdgesDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorInsideEdges.State in [dsEdit, dsInsert] then datCalDoorInsideEdges.Post;
  if datCalDoorInsideEdges.ChangeCount > 0 then
  begin
    dmCalDoorProfiles.conMPCS.StartTransaction;
    iErrors := datCalDoorInsideEdges.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorInsideEdges.CommitUpdates;
      dmCalDoorProfiles.conMPCS.Commit;
    end
    else
    dmCalDoorProfiles.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorInsideEdgesDEF.tvInsideEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvInsideDescription) then AAllow := True;
end;

end.
