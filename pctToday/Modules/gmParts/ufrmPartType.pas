unit ufrmPartType;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, System.UITypes,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ToolWin, ActnList, DBClient, Provider,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmPartType = class(TPCTSecureForm)
    datPartType: TADODataSet;
    dspPartType: TDataSetProvider;
    cdsPartType: TClientDataSet;
    dsPartType: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdPartType: TcxGrid;
    tvPartType: TcxGridDBTableView;
    tvPartTypePartTypeID: TcxGridDBColumn;
    tvPartTypeDescription: TcxGridDBColumn;
    lvPartType: TcxGridLevel;
    procedure FormCreate(Sender: TObject);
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
  frmPartType: TfrmPartType;

implementation

uses uGasBinder, udmParts;

{$R *.dfm}

procedure TfrmPartType.acCancelExecute(Sender: TObject);
begin
  inherited;
  if cdsPartType.State in [dsEdit, dsInsert] then cdsPartType.Post;
  if cdsPartType.ChangeCount > 0 then cdsPartType.CancelUpdates;
end;

procedure TfrmPartType.acSaveExecute(Sender: TObject);
begin
  inherited;
  if cdsPartType.State in [dsEdit, dsInsert] then cdsPartType.Post;
  if cdsPartType.ChangeCount > 0 then cdsPartType.ApplyUpdates(0);
end;

procedure TfrmPartType.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if (cdsPartType.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsPartType.ChangeCount > 0) or (cdsPartType.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsPartType.ChangeCount > 0) or (cdsPartType.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmPartType.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if cdsPartType.State in [dsEdit, dsInsert] then cdsPartType.Post;
  if cdsPartType.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsPartType.ApplyUpdates(0)
    else
      cdsPartType.CancelUpdates;
  end;
end;

procedure TfrmPartType.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmPartType.FormShow(Sender: TObject);
begin
  inherited;
  OpenDataSets;
end;

procedure TfrmPartType.OpenDataSets;
begin
  cdsPartType.Close;
  cdsPartType.Open;
end;

end.
