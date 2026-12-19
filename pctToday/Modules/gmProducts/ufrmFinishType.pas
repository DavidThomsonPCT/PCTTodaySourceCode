unit ufrmFinishType;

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
  TfrmFinishType = class(TForm)
    datFinish: TADODataSet;
    dspFinish: TDataSetProvider;
    cdsFinish: TClientDataSet;
    dsFinish: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdFinish: TcxGrid;
    tvFinish: TcxGridDBTableView;
    tvFinishFinishType: TcxGridDBColumn;
    lvFinish: TcxGridLevel;
    tvFinishProductFinishID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);

  private
    FNewFinish: String;
    { Private declarations }
    procedure OpenDataSets;
    procedure SetNewFinish(const Value: String);
  public
    { Public declarations }
    property NewFinish: String read FNewFinish write SetNewFinish;
  end;

var
  frmFinishType: TfrmFinishType;

implementation

uses udmProducts;

{$R *.dfm}

procedure TfrmFinishType.acCancelExecute(Sender: TObject);
begin
  if cdsFinish.State in [dsEdit, dsInsert] then cdsFinish.Post;
  if cdsFinish.ChangeCount > 0 then cdsFinish.CancelUpdates;
end;

procedure TfrmFinishType.acSaveExecute(Sender: TObject);
begin
  if cdsFinish.State in [dsEdit, dsInsert] then cdsFinish.Post;
  if cdsFinish.ChangeCount > 0 then cdsFinish.ApplyUpdates(0);
end;

procedure TfrmFinishType.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsFinish.Active) and ((cdsFinish.ChangeCount > 0) or (cdsFinish.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsFinish.Active) and ((cdsFinish.ChangeCount > 0) or (cdsFinish.State in [dsEdit, dsInsert])));
end;

procedure TfrmFinishType.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsFinish.State in [dsEdit, dsInsert] then cdsFinish.Post;
  if cdsFinish.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsFinish.ApplyUpdates(0)
    else
      cdsFinish.CancelUpdates;
  end;
end;

procedure TfrmFinishType.FormShow(Sender: TObject);
begin
  OpenDataSets;
  if Length(FNewFinish) > 0 then
  begin
    cdsFinish.Insert;
    cdsFinish.FieldByName('FinishName').AsString := FNewFinish;
  end;
end;

procedure TfrmFinishType.OpenDataSets;
begin
  cdsFinish.Close;
  cdsFinish.Open;
end;

procedure TfrmFinishType.SetNewFinish(const Value: String);
begin
  FNewFinish := Value;
end;

end.
