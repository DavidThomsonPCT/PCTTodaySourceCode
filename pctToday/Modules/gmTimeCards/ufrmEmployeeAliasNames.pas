unit ufrmEmployeeAliasNames;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  Data.Win.ADODB, Data.DB, System.Actions, Vcl.ActnList, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxDBLookupComboBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Datasnap.DBClient, Datasnap.Provider,
  cxCalendar, System.UITypes, dxUIAClasses;

type
  TfrmEmployeeAliasNames = class(TForm)
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnNewStatus: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datAlias: TADODataSet;
    qryEmployees: TADODataSet;
    dsAlias: TDataSource;
    dsEmployees: TDataSource;
    InsMissing: TADOCommand;
    tvAlias: TcxGridDBTableView;
    lvAlias: TcxGridLevel;
    grdAlias: TcxGrid;
    tvAliastcName: TcxGridDBColumn;
    tvAliasBadgeNumber: TcxGridDBColumn;
    dspAlias: TDataSetProvider;
    cdsAlias: TClientDataSet;
    cdsAliastcName: TStringField;
    cdsAliasSubDept: TStringField;
    tvAliasSubDept: TcxGridDBColumn;
    tvAliasTermDate: TcxGridDBColumn;
    btnSearch: TToolButton;
    cdsAliasBadgeNumber: TIntegerField;
    cmdFixBadgeNumber: TADOCommand;
    cdsAliasTerminationDate: TStringField;
    tvAliasTerminationDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSearchClick(Sender: TObject);
    procedure tvAliasEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEmployeeAliasNames: TfrmEmployeeAliasNames;

implementation

{$R *.dfm}

uses udmTimeCards, ufrmSearchForEmployee;

procedure TfrmEmployeeAliasNames.acCancelExecute(Sender: TObject);
begin
  if cdsAlias.State in [dsEdit, dsInsert] then cdsAlias.Post;
  if cdsAlias.ChangeCount > 0 then cdsAlias.CancelUpdates;
end;

procedure TfrmEmployeeAliasNames.acSaveExecute(Sender: TObject);
begin
  if cdsAlias.State in [dsEdit, dsInsert] then cdsAlias.Post;
  if cdsAlias.ChangeCount > 0 then cdsAlias.ApplyUpdates(0)
end;

procedure TfrmEmployeeAliasNames.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsAlias.Active and
    ((cdsAlias.State in [dsEdit,dsinsert]) or (cdsAlias.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmEmployeeAliasNames.btnSearchClick(Sender: TObject);
begin
  frmSearchForEmployee.Show;
end;

procedure TfrmEmployeeAliasNames.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsAlias.State in [dsEdit, dsInsert] then cdsAlias.Post;
  if cdsAlias.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsAlias.ApplyUpdates(0)
    else
      cdsAlias.CancelUpdates;
  end;
  cmdFixBadgeNumber.Execute;
end;

procedure TfrmEmployeeAliasNames.FormShow(Sender: TObject);
begin
  InsMissing.Execute;
  qryEmployees.Close;
  qryEmployees.Open;

  cdsAlias.Close;
  cdsAlias.Open;
end;

procedure TfrmEmployeeAliasNames.tvAliasEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvAliasBadgeNumber then AAllow := True;
end;

end.
