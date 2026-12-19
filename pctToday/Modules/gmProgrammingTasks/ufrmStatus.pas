unit ufrmStatus;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  Data.DB, cxDBData, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.Actions, Vcl.ActnList,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Menus, JvMenus,
  JvComponentBase, JvSystemPopup, dxScrollbarAnnotations, System.UITypes;

type
  TfrmStatus = class(TForm)
    datStatus: TFDQuery;
    dsStatus: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    btnNewStatus: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    pnlMain: TPanel;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvStatusID: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    lv: TcxGridLevel;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmStatus: TfrmStatus;

implementation

{$R *.dfm}

uses udmProgrammingTasks;

procedure TfrmStatus.acCancelExecute(Sender: TObject);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  if datStatus.UpdatesPending then datStatus.CancelUpdates;
end;

procedure TfrmStatus.acNewExecute(Sender: TObject);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  datStatus.Insert;
end;

procedure TfrmStatus.acSaveExecute(Sender: TObject);
var
  iErrors : integer;
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  if datStatus.UpdatesPending then
  begin
    dmProgrammingTasks.conITAssests.StartTransaction;
    iErrors := datStatus.ApplyUpdates;
    if iErrors = 0 then
    begin
      datStatus.CommitUpdates;
      dmProgrammingTasks.conITAssests.Commit;
    end
    else
    dmProgrammingTasks.conITAssests.Rollback;
  end;
end;

procedure TfrmStatus.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  if datStatus.Active then
  begin
    acCancel.Enabled := ((datStatus.UpdatesPending) or (datStatus.State in [dsEdit, dsInsert]));
    acSave.Enabled := ((datStatus.UpdatesPending) or (datStatus.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmStatus.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
  if datStatus.UpdatesPending then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datStatus.ApplyUpdates(0)
    else
      datStatus.CancelUpdates;
  end;
  datStatus.Close;
end;

procedure TfrmStatus.FormShow(Sender: TObject);
begin
  datStatus.Close;
  datStatus.Open();
end;

end.
