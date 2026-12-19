unit ufrmSize;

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
  TfrmSize = class(TForm)
    datSize: TADODataSet;
    dspSize: TDataSetProvider;
    cdsSize: TClientDataSet;
    dsSize: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdSize: TcxGrid;
    tvSize: TcxGridDBTableView;
    tvSizeDescription: TcxGridDBColumn;
    lvSize: TcxGridLevel;
    tvSizeProductSizeID: TcxGridDBColumn;
    tvSizeAbbreviation: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);

  private
    FNewSize: String;
    { Private declarations }
    procedure OpenDataSets;
    procedure SetNewSize(const Value: String);
  public
    { Public declarations }
    property NewSize: String read FNewSize write SetNewSize;
  end;

var
  frmSize: TfrmSize;

implementation

uses udmProducts;

{$R *.dfm}

procedure TfrmSize.acCancelExecute(Sender: TObject);
begin
  if cdsSize.State in [dsEdit, dsInsert] then cdsSize.Post;
  if cdsSize.ChangeCount > 0 then cdsSize.CancelUpdates;
end;

procedure TfrmSize.acSaveExecute(Sender: TObject);
begin
  if cdsSize.State in [dsEdit, dsInsert] then cdsSize.Post;
  if cdsSize.ChangeCount > 0 then cdsSize.ApplyUpdates(0);
end;

procedure TfrmSize.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsSize.Active) and ((cdsSize.ChangeCount > 0) or (cdsSize.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsSize.Active) and ((cdsSize.ChangeCount > 0) or (cdsSize.State in [dsEdit, dsInsert])));
end;

procedure TfrmSize.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsSize.State in [dsEdit, dsInsert] then cdsSize.Post;
  if cdsSize.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsSize.ApplyUpdates(0)
    else
      cdsSize.CancelUpdates;
  end;
end;

procedure TfrmSize.FormShow(Sender: TObject);
begin
  OpenDataSets;
  if Length(FNewSize) > 0 then
  begin
    cdsSize.Insert;
    cdsSize.FieldByName('SizeName').AsString := FNewSize;
  end;
end;

procedure TfrmSize.OpenDataSets;
begin
  cdsSize.Close;
  cdsSize.Open;
end;

procedure TfrmSize.SetNewSize(const Value: String);
begin
  FNewSize := Value;
end;

end.
