unit ufrmCalDoorOutsideEdgesDEF;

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
  TfrmCalDoorOutsideEdgesDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCalDoorOutsideEdges: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvPanels: TcxGridDBTableView;
    lvPanels: TcxGridLevel;
    grdPanels: TcxGrid;
    tvPanelsID: TcxGridDBColumn;
    tvPanelsDescription: TcxGridDBColumn;
    datCalDoorOutsideEdges: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorOutsideEdgesBeforePost(DataSet: TDataSet);
    procedure tvPanelsEditing(Sender: TcxCustomGridTableView;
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
  frmCalDoorOutsideEdgesDEF: TfrmCalDoorOutsideEdgesDEF;

implementation

{$R *.dfm}

uses udmCalDoorProfiles;

procedure TfrmCalDoorOutsideEdgesDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorOutsideEdges.Cancel;
  datCalDoorOutsideEdges.CancelUpdates;
end;

procedure TfrmCalDoorOutsideEdgesDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorOutsideEdges.State in [dsEdit, dsInsert] then datCalDoorOutsideEdges.Post;
  if datCalDoorOutsideEdges.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorOutsideEdges.CancelUpdates;
  end;
  datCalDoorOutsideEdges.Insert;
end;

procedure TfrmCalDoorOutsideEdgesDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorOutsideEdges.State in [dsEdit, dsInsert] then datCalDoorOutsideEdges.Post;
  SaveCategory;
end;

procedure TfrmCalDoorOutsideEdgesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorOutsideEdges.Active and ((datCalDoorOutsideEdges.State in [dsEdit, dsInsert]) or (datCalDoorOutsideEdges.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorOutsideEdgesDEF.AlreadyExists(const aSubCategory: String): boolean;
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

procedure TfrmCalDoorOutsideEdgesDEF.datCalDoorOutsideEdgesBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorOutsideEdgesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorOutsideEdges.State in [dsEdit, dsInsert] then datCalDoorOutsideEdges.Post;
  if datCalDoorOutsideEdges.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorOutsideEdges.CancelUpdates;
  end;
end;

procedure TfrmCalDoorOutsideEdgesDEF.FormShow(Sender: TObject);
begin
  datCalDoorOutsideEdges.Close;
  datCalDoorOutsideEdges.Open();
end;

procedure TfrmCalDoorOutsideEdgesDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorOutsideEdges.State in [dsEdit, dsInsert] then datCalDoorOutsideEdges.Post;
  if datCalDoorOutsideEdges.ChangeCount > 0 then
  begin
    dmCalDoorProfiles.conMPCS.StartTransaction;
    iErrors := datCalDoorOutsideEdges.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorOutsideEdges.CommitUpdates;
      dmCalDoorProfiles.conMPCS.Commit;
    end
    else
    dmCalDoorProfiles.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorOutsideEdgesDEF.tvPanelsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPanelsDescription) then AAllow := True;
end;

end.
