unit ufrmJobStatus;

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
  dxScrollbarAnnotations, cxTextEdit, cxCurrencyEdit, cxImageComboBox;

type
  TfrmJobStatus = class(TForm)
    datJobStatus: TADODataSet;
    dspJobStatus: TDataSetProvider;
    cdsJobStatus: TClientDataSet;
    dsJobStatus: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdJobStatus: TcxGrid;
    tvJobStatus: TcxGridDBTableView;
    lvJobStatus: TcxGridLevel;
    tvJobStatusID: TcxGridDBColumn;
    tvJobStatusJobStatus: TcxGridDBColumn;
    tvJobStatusNotes: TcxGridDBColumn;
    tvJobStatusActive: TcxGridDBColumn;
    tvJobStatusSortOrder: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure cdsJobStatusNewRecord(DataSet: TDataSet);

  private
    { Private declarations }
    procedure OpenDataSets;
  public
    { Public declarations }
  end;

var
  frmJobStatus: TfrmJobStatus;

implementation

uses uGasBinder, udmLeads;

{$R *.dfm}

procedure TfrmJobStatus.acCancelExecute(Sender: TObject);
begin
  if cdsJobStatus.State in [dsEdit, dsInsert] then cdsJobStatus.Post;
  if cdsJobStatus.ChangeCount > 0 then cdsJobStatus.CancelUpdates;
end;

procedure TfrmJobStatus.acSaveExecute(Sender: TObject);
begin
  if cdsJobStatus.State in [dsEdit, dsInsert] then cdsJobStatus.Post;
  if cdsJobStatus.ChangeCount > 0 then cdsJobStatus.ApplyUpdates(0);
end;

procedure TfrmJobStatus.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  if (cdsJobStatus.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsJobStatus.ChangeCount > 0) or (cdsJobStatus.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsJobStatus.ChangeCount > 0) or (cdsJobStatus.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmJobStatus.cdsJobStatusNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Active').AsBoolean := True;
end;

procedure TfrmJobStatus.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsJobStatus.State in [dsEdit, dsInsert] then cdsJobStatus.Post;
  if cdsJobStatus.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsJobStatus.ApplyUpdates(0)
    else
      cdsJobStatus.CancelUpdates;
  end;
end;

procedure TfrmJobStatus.FormShow(Sender: TObject);
begin
  OpenDataSets;
end;

procedure TfrmJobStatus.OpenDataSets;
begin
  cdsJobStatus.Close;
  cdsJobStatus.Open;
end;

end.
