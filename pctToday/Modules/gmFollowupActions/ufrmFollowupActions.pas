unit ufrmFollowupActions;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  Datasnap.DBClient, Datasnap.Provider, Data.Win.ADODB, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, System.Actions, Vcl.ActnList, Vcl.AppEvnts;

type
  TfrmFollowupActions = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar2: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    grdFollowupActions: TcxGrid;
    tvFollowupActions: TcxGridDBTableView;
    lvFollowupActions: TcxGridLevel;
    datFollowUpActions: TADODataSet;
    dspFollowUpActions: TDataSetProvider;
    cdsFollowUpActions: TClientDataSet;
    dsFollowUpActions: TDataSource;
    tvFollowupActionsID: TcxGridDBColumn;
    tvFollowupActionsActionTaken: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFollowupActions: TfrmFollowupActions;

implementation

uses uGasBinder, udmFollowupActions;

{$R *.dfm}

procedure TfrmFollowupActions.acCancelExecute(Sender: TObject);
begin
  inherited;
  if cdsFollowupActions.ChangeCount > 0 then cdsFollowupActions.CancelUpdates;
end;

procedure TfrmFollowupActions.acSaveExecute(Sender: TObject);
begin
  inherited;
  if cdsFollowupActions.State in [dsEdit, dsInsert] then cdsFollowupActions.Post;
  if cdsFollowupActions.ChangeCount > 0 then cdsFollowupActions.ApplyUpdates(0);
end;

procedure TfrmFollowupActions.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    cdsFollowupActions.Active and
      ((cdsFollowupActions.State in [dsEdit, dsInsert]) or (cdsFollowupActions.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmFollowupActions.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if cdsFollowupActions.State in [dsEdit, dsInsert] then cdsFollowupActions.Post;
  if cdsFollowupActions.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsFollowupActions.ApplyUpdates(0)
    else
      cdsFollowupActions.CancelUpdates;
  end;
end;

procedure TfrmFollowupActions.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmFollowupActions.FormShow(Sender: TObject);
begin
  inherited;
  cdsFollowupActions.Close;
  cdsFollowupActions.Open;
end;

end.

