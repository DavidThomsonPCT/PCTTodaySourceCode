unit ufrmGroups;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ToolWin, ActnList, DBClient, Provider,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, cxTextEdit;

type
  TfrmGroups = class(TForm)
    datGroups: TADODataSet;
    dspGroups: TDataSetProvider;
    cdsGroups: TClientDataSet;
    dsGroups: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdGroups: TcxGrid;
    tvGroups: TcxGridDBTableView;
    tvGroupsGroup: TcxGridDBColumn;
    lvGroups: TcxGridLevel;
    tvGroupsGroupID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);

  private
    { Private declarations }
    procedure OpenDataSets;
  public
    { Public declarations }
  end;

var
  frmGroups: TfrmGroups;

implementation

uses udmProducts;

{$R *.dfm}

procedure TfrmGroups.acCancelExecute(Sender: TObject);
begin
  if cdsGroups.State in [dsEdit, dsInsert] then cdsGroups.Post;
  if cdsGroups.ChangeCount > 0 then cdsGroups.CancelUpdates;
end;

procedure TfrmGroups.acSaveExecute(Sender: TObject);
begin
  if cdsGroups.State in [dsEdit, dsInsert] then cdsGroups.Post;
  if cdsGroups.ChangeCount > 0 then cdsGroups.ApplyUpdates(0);
end;

procedure TfrmGroups.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsGroups.Active) and ((cdsGroups.ChangeCount > 0) or (cdsGroups.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsGroups.Active) and ((cdsGroups.ChangeCount > 0) or (cdsGroups.State in [dsEdit, dsInsert])));
end;

procedure TfrmGroups.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsGroups.State in [dsEdit, dsInsert] then cdsGroups.Post;
  if cdsGroups.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsGroups.ApplyUpdates(0)
    else
      cdsGroups.CancelUpdates;
  end;
end;

procedure TfrmGroups.FormShow(Sender: TObject);
begin
  OpenDataSets;
end;

procedure TfrmGroups.OpenDataSets;
begin
  cdsGroups.Close;
  cdsGroups.Open;
end;

end.
