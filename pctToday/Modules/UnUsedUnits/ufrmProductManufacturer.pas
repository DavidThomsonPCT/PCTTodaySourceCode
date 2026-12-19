unit ufrmProductManufacturer;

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
  TfrmProductManufacturer = class(TForm)
    datManufacturer: TADODataSet;
    dspManufacturer: TDataSetProvider;
    cdsManufacturer: TClientDataSet;
    dsManufacturer: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdManufacturer: TcxGrid;
    tvManufacturer: TcxGridDBTableView;
    tvManufacturerManufacturerName: TcxGridDBColumn;
    lvManufacturer: TcxGridLevel;
    tvManufacturerManufacturerID: TcxGridDBColumn;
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
  frmProductManufacturer: TfrmProductManufacturer;

implementation

uses udmProducts;

{$R *.dfm}

procedure TfrmProductManufacturer.acCancelExecute(Sender: TObject);
begin
  if cdsManufacturer.State in [dsEdit, dsInsert] then cdsManufacturer.Post;
  if cdsManufacturer.ChangeCount > 0 then cdsManufacturer.CancelUpdates;
end;

procedure TfrmProductManufacturer.acSaveExecute(Sender: TObject);
begin
  if cdsManufacturer.State in [dsEdit, dsInsert] then cdsManufacturer.Post;
  if cdsManufacturer.ChangeCount > 0 then cdsManufacturer.ApplyUpdates(0);
end;

procedure TfrmProductManufacturer.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsManufacturer.Active) and ((cdsManufacturer.ChangeCount > 0) or (cdsManufacturer.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsManufacturer.Active) and ((cdsManufacturer.ChangeCount > 0) or (cdsManufacturer.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductManufacturer.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsManufacturer.State in [dsEdit, dsInsert] then cdsManufacturer.Post;
  if cdsManufacturer.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsManufacturer.ApplyUpdates(0)
    else
      cdsManufacturer.CancelUpdates;
  end;
end;

procedure TfrmProductManufacturer.FormShow(Sender: TObject);
begin
  OpenDataSets;
end;

procedure TfrmProductManufacturer.OpenDataSets;
begin
  cdsManufacturer.Close;
  cdsManufacturer.Open;
end;

end.
