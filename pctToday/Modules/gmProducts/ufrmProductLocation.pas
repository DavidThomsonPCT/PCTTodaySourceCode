unit ufrmProductLocation;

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
  TfrmProductLocation = class(TForm)
    datLocation: TADODataSet;
    dspLocation: TDataSetProvider;
    cdsLocation: TClientDataSet;
    dsLocation: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdLocation: TcxGrid;
    tvLocation: TcxGridDBTableView;
    tvLocationLocationName: TcxGridDBColumn;
    lvLocation: TcxGridLevel;
    tvLocationProductLocationID: TcxGridDBColumn;
    tvLocationAbbreviation: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);

  private
    FNewLocation: String;
    { Private declarations }
    procedure OpenDataSets;
    procedure SetNewLocation(const Value: String);
  public
    { Public declarations }
    property NewLocation: String read FNewLocation write SetNewLocation;
  end;

var
  frmProductLocation: TfrmProductLocation;

implementation

uses udmProducts;

{$R *.dfm}

procedure TfrmProductLocation.acCancelExecute(Sender: TObject);
begin
  if cdsLocation.State in [dsEdit, dsInsert] then cdsLocation.Post;
  if cdsLocation.ChangeCount > 0 then cdsLocation.CancelUpdates;
end;

procedure TfrmProductLocation.acSaveExecute(Sender: TObject);
begin
  if cdsLocation.State in [dsEdit, dsInsert] then cdsLocation.Post;
  if cdsLocation.ChangeCount > 0 then cdsLocation.ApplyUpdates(0);
end;

procedure TfrmProductLocation.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsLocation.Active) and ((cdsLocation.ChangeCount > 0) or (cdsLocation.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsLocation.Active) and ((cdsLocation.ChangeCount > 0) or (cdsLocation.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductLocation.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsLocation.State in [dsEdit, dsInsert] then cdsLocation.Post;
  if cdsLocation.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsLocation.ApplyUpdates(0)
    else
      cdsLocation.CancelUpdates;
  end;
end;

procedure TfrmProductLocation.FormShow(Sender: TObject);
begin
  OpenDataSets;
  if Length(FNewLocation) > 0 then
  begin
    cdsLocation.Insert;
    cdsLocation.FieldByName('LocationName').AsString := FNewLocation;
  end;
end;

procedure TfrmProductLocation.OpenDataSets;
begin
  cdsLocation.Close;
  cdsLocation.Open;
end;

procedure TfrmProductLocation.SetNewLocation(const Value: String);
begin
  FNewLocation := Value;
end;

end.
