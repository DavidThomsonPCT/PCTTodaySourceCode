unit ufrmCollections;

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
  dxScrollbarAnnotations, cxTextEdit, System.UITypes;

type
  TfrmCollections = class(TForm)
    datCollections: TADODataSet;
    dspCollections: TDataSetProvider;
    cdsCollections: TClientDataSet;
    dsCollections: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdCollections: TcxGrid;
    tvCollections: TcxGridDBTableView;
    tvCollectionsCollection: TcxGridDBColumn;
    lvCollections: TcxGridLevel;
    tvCollectionsCollectionID: TcxGridDBColumn;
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
  frmCollections: TfrmCollections;

implementation

uses udmProducts;

{$R *.dfm}

procedure TfrmCollections.acCancelExecute(Sender: TObject);
begin
  if cdsCollections.State in [dsEdit, dsInsert] then cdsCollections.Post;
  if cdsCollections.ChangeCount > 0 then cdsCollections.CancelUpdates;
end;

procedure TfrmCollections.acSaveExecute(Sender: TObject);
begin
  if cdsCollections.State in [dsEdit, dsInsert] then cdsCollections.Post;
  if cdsCollections.ChangeCount > 0 then cdsCollections.ApplyUpdates(0);
end;

procedure TfrmCollections.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsCollections.Active) and ((cdsCollections.ChangeCount > 0) or (cdsCollections.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsCollections.Active) and ((cdsCollections.ChangeCount > 0) or (cdsCollections.State in [dsEdit, dsInsert])));
end;

procedure TfrmCollections.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsCollections.State in [dsEdit, dsInsert] then cdsCollections.Post;
  if cdsCollections.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsCollections.ApplyUpdates(0)
    else
      cdsCollections.CancelUpdates;
  end;
end;

procedure TfrmCollections.FormShow(Sender: TObject);
begin
  OpenDataSets;
end;

procedure TfrmCollections.OpenDataSets;
begin
  cdsCollections.Close;
  cdsCollections.Open;
end;

end.
