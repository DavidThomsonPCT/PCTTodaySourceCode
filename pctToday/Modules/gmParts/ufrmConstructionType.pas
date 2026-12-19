unit ufrmConstructionType;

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
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions;

type
  TfrmConstructionType = class(TPCTSecureForm)
    datConstructionType: TADODataSet;
    dspConstructionType: TDataSetProvider;
    cdsConstructionType: TClientDataSet;
    dsConstructionType: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdCT: TcxGrid;
    tvCT: TcxGridDBTableView;
    tvCTConstructionTypeID: TcxGridDBColumn;
    tvCTDescription: TcxGridDBColumn;
    lvCT: TcxGridLevel;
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
  frmConstructionType: TfrmConstructionType;

implementation

uses uGasBinder, udmParts;

{$R *.dfm}

procedure TfrmConstructionType.acCancelExecute(Sender: TObject);
begin
  inherited;
  if cdsConstructionType.State in [dsEdit, dsInsert] then cdsConstructionType.Post;
  if cdsConstructionType.ChangeCount > 0 then cdsConstructionType.CancelUpdates;
end;

procedure TfrmConstructionType.acSaveExecute(Sender: TObject);
begin
  inherited;
  if cdsConstructionType.State in [dsEdit, dsInsert] then cdsConstructionType.Post;
  if cdsConstructionType.ChangeCount > 0 then cdsConstructionType.ApplyUpdates(0);
end;

procedure TfrmConstructionType.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if (cdsConstructionType.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsConstructionType.ChangeCount > 0) or (cdsConstructionType.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsConstructionType.ChangeCount > 0) or (cdsConstructionType.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmConstructionType.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if cdsConstructionType.State in [dsEdit, dsInsert] then cdsConstructionType.Post;
  if cdsConstructionType.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsConstructionType.ApplyUpdates(0)
    else
      cdsConstructionType.CancelUpdates;
  end;
end;

procedure TfrmConstructionType.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmConstructionType.FormShow(Sender: TObject);
begin
  inherited;
  OpenDataSets;
end;

procedure TfrmConstructionType.OpenDataSets;
begin
  cdsConstructionType.Close;
  cdsConstructionType.Open;
end;

end.
