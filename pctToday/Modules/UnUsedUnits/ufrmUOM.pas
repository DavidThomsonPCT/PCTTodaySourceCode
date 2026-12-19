unit ufrmUOM;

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
  TfrmUOM = class(TForm)
    datUOM: TADODataSet;
    dspUOM: TDataSetProvider;
    cdsUOM: TClientDataSet;
    dsUOM: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdUOM: TcxGrid;
    tvUOM: TcxGridDBTableView;
    tvUOMUOMName: TcxGridDBColumn;
    lvUOM: TcxGridLevel;
    tvUOMProductUOMID: TcxGridDBColumn;
    tvUOMAbbreviation: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);

  private
    FNewUOM: String;
    { Private declarations }
    procedure OpenDataSets;
    procedure SetNewUOM(const Value: String);
  public
    { Public declarations }
    property NewUOM: String read FNewUOM write SetNewUOM;
  end;

var
  frmUOM: TfrmUOM;

implementation

uses udmProducts;

{$R *.dfm}

procedure TfrmUOM.acCancelExecute(Sender: TObject);
begin
  if cdsUOM.State in [dsEdit, dsInsert] then cdsUOM.Post;
  if cdsUOM.ChangeCount > 0 then cdsUOM.CancelUpdates;
end;

procedure TfrmUOM.acSaveExecute(Sender: TObject);
begin
  if cdsUOM.State in [dsEdit, dsInsert] then cdsUOM.Post;
  if cdsUOM.ChangeCount > 0 then cdsUOM.ApplyUpdates(0);
end;

procedure TfrmUOM.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsUOM.Active) and ((cdsUOM.ChangeCount > 0) or (cdsUOM.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsUOM.Active) and ((cdsUOM.ChangeCount > 0) or (cdsUOM.State in [dsEdit, dsInsert])));
end;

procedure TfrmUOM.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsUOM.State in [dsEdit, dsInsert] then cdsUOM.Post;
  if cdsUOM.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsUOM.ApplyUpdates(0)
    else
      cdsUOM.CancelUpdates;
  end;
end;

procedure TfrmUOM.FormShow(Sender: TObject);
begin
  OpenDataSets;
  if Length(FNewUOM) > 0 then
  begin
    cdsUOM.Insert;
    cdsUOM.FieldByName('UOMName').AsString := FNewUOM;
  end;
end;

procedure TfrmUOM.OpenDataSets;
begin
  cdsUOM.Close;
  cdsUOM.Open;
end;

procedure TfrmUOM.SetNewUOM(const Value: String);
begin
  FNewUOM := Value;
end;

end.
