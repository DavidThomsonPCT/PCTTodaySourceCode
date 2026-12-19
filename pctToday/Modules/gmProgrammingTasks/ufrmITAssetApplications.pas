unit ufrmITAssetApplications;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxDBData, cxTextEdit, cxCalendar, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.ComCtrls, Vcl.ToolWin, dxScrollbarAnnotations;

type
  TfrmITAssetApplications = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    datApplications: TFDQuery;
    dsApplications: TDataSource;
    ToolBar1: TToolBar;
    btnNewStatus: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    btnNewRelease: TToolButton;
    tvApps: TcxGridDBTableView;
    lvApps: TcxGridLevel;
    grdApps: TcxGrid;
    tvAppsAppID: TcxGridDBColumn;
    tvAppsApplication_Name: TcxGridDBColumn;
    tvAppsModule_Sort: TcxGridDBColumn;
    tvAppsModule: TcxGridDBColumn;
    tvAppsApplication_Sort: TcxGridDBColumn;
    tvAppsApplication: TcxGridDBColumn;
    tvAppsGrid_Sort: TcxGridDBColumn;
    tvAppsGrid: TcxGridDBColumn;
    tvAppsForm: TcxGridDBColumn;
    tvAppsChange_Requests_Count: TcxGridDBColumn;
    tvAppsStageDate: TcxGridDBColumn;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmITAssetApplications: TfrmITAssetApplications;

implementation

{$R *.dfm}

uses udmProgrammingTasks;

procedure TfrmITAssetApplications.acCancelExecute(Sender: TObject);
begin
  if datApplications.State in [dsEdit, dsInsert] then datApplications.Post;
  if datApplications.UpdatesPending then datApplications.CancelUpdates;

end;

procedure TfrmITAssetApplications.acNewExecute(Sender: TObject);
begin
  if datApplications.State in [dsEdit, dsInsert] then datApplications.Post;
  datApplications.Insert;
end;

procedure TfrmITAssetApplications.acSaveExecute(Sender: TObject);
var
  iErrors : integer;
begin
  if datApplications.State in [dsEdit, dsInsert] then datApplications.Post;
  if datApplications.UpdatesPending then
  begin
    dmProgrammingTasks.conITAssests.StartTransaction;
    iErrors := datApplications.ApplyUpdates;
    if iErrors = 0 then
    begin
      datApplications.CommitUpdates;
      dmProgrammingTasks.conITAssests.Commit;
    end
    else
    dmProgrammingTasks.conITAssests.Rollback;
  end;
end;

procedure TfrmITAssetApplications.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if datApplications.Active then
  begin
    acCancel.Enabled := ((datApplications.UpdatesPending) or (datApplications.State in [dsEdit, dsInsert]));
    acSave.Enabled := ((datApplications.UpdatesPending) or (datApplications.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmITAssetApplications.FormShow(Sender: TObject);
begin
  datApplications.Close;
  datApplications.Open();
end;

end.
