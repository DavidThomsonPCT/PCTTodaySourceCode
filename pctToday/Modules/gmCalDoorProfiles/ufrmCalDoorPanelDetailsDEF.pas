unit ufrmCalDoorPanelDetailsDEF;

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
  cxMemo, cxDBLookupComboBox;

type
  TfrmCalDoorPanelDetailsDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCalDoorPanelDetails: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvPanels: TcxGridDBTableView;
    lvPanels: TcxGridLevel;
    grdPanels: TcxGrid;
    tvPanelsID: TcxGridDBColumn;
    tvPanelsDescription: TcxGridDBColumn;
    datCalDoorPanelDetails: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryPanels: TFDQuery;
    dsPanels: TDataSource;
    tvPanelsPanelID: TcxGridDBColumn;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCalDoorPanelDetailsBeforePost(DataSet: TDataSet);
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
  frmCalDoorPanelDetailsDEF: TfrmCalDoorPanelDetailsDEF;

implementation

{$R *.dfm}

uses udmCalDoorProfiles;

procedure TfrmCalDoorPanelDetailsDEF.acCancelExecute(Sender: TObject);
begin
  datCalDoorPanelDetails.Cancel;
  datCalDoorPanelDetails.CancelUpdates;
end;

procedure TfrmCalDoorPanelDetailsDEF.acNewExecute(Sender: TObject);
begin
  if datCalDoorPanelDetails.State in [dsEdit, dsInsert] then datCalDoorPanelDetails.Post;
  if datCalDoorPanelDetails.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorPanelDetails.CancelUpdates;
  end;
  datCalDoorPanelDetails.Insert;
end;

procedure TfrmCalDoorPanelDetailsDEF.acSaveExecute(Sender: TObject);
begin
  if datCalDoorPanelDetails.State in [dsEdit, dsInsert] then datCalDoorPanelDetails.Post;
  SaveCategory;
end;

procedure TfrmCalDoorPanelDetailsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCalDoorPanelDetails.Active and ((datCalDoorPanelDetails.State in [dsEdit, dsInsert]) or (datCalDoorPanelDetails.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCalDoorPanelDetailsDEF.AlreadyExists(const aSubCategory: String): boolean;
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

procedure TfrmCalDoorPanelDetailsDEF.datCalDoorPanelDetailsBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCalDoorPanelDetailsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCalDoorPanelDetails.State in [dsEdit, dsInsert] then datCalDoorPanelDetails.Post;
  if datCalDoorPanelDetails.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCalDoorPanelDetails.CancelUpdates;
  end;
end;

procedure TfrmCalDoorPanelDetailsDEF.FormShow(Sender: TObject);
begin
  qryPanels.Close;
  qryPanels.Open();

  datCalDoorPanelDetails.Close;
  datCalDoorPanelDetails.Open();
end;

procedure TfrmCalDoorPanelDetailsDEF.SaveCategory;
var
  iErrors: integer;
begin
  if datCalDoorPanelDetails.State in [dsEdit, dsInsert] then datCalDoorPanelDetails.Post;
  if datCalDoorPanelDetails.ChangeCount > 0 then
  begin
    dmCalDoorProfiles.conMPCS.StartTransaction;
    iErrors := datCalDoorPanelDetails.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCalDoorPanelDetails.CommitUpdates;
      dmCalDoorProfiles.conMPCS.Commit;
    end
    else
    dmCalDoorProfiles.conMPCS.Rollback;
  end;
end;

procedure TfrmCalDoorPanelDetailsDEF.tvPanelsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPanelsDescription) or (AItem = tvPanelsPanelID) then AAllow := True;
end;

end.
