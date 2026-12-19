unit ufrmProductPriceGroup;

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
  dxScrollbarAnnotations, cxTextEdit, cxBlobEdit, System.UITypes;

type
  TfrmProductPriceGroup = class(TForm)
    datProductPriceGroup: TADODataSet;
    dspProductPriceGroup: TDataSetProvider;
    cdsProductPriceGroup: TClientDataSet;
    dsProductPriceGroup: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdProductPriceGroup: TcxGrid;
    tvProductPriceGroup: TcxGridDBTableView;
    tvProductPriceGroupProductPriceGroupCode: TcxGridDBColumn;
    lvProductPriceGroup: TcxGridLevel;
    tvProductPriceGroupProductPriceGroupID: TcxGridDBColumn;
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
  frmProductPriceGroup: TfrmProductPriceGroup;

implementation

uses udmProducts;

{$R *.dfm}

procedure TfrmProductPriceGroup.acCancelExecute(Sender: TObject);
begin
  if cdsProductPriceGroup.State in [dsEdit, dsInsert] then cdsProductPriceGroup.Post;
  if cdsProductPriceGroup.ChangeCount > 0 then cdsProductPriceGroup.CancelUpdates;
end;

procedure TfrmProductPriceGroup.acSaveExecute(Sender: TObject);
begin
  if cdsProductPriceGroup.State in [dsEdit, dsInsert] then cdsProductPriceGroup.Post;
  if cdsProductPriceGroup.ChangeCount > 0 then cdsProductPriceGroup.ApplyUpdates(0);
end;

procedure TfrmProductPriceGroup.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsProductPriceGroup.Active) and ((cdsProductPriceGroup.ChangeCount > 0) or (cdsProductPriceGroup.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsProductPriceGroup.Active) and ((cdsProductPriceGroup.ChangeCount > 0) or (cdsProductPriceGroup.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductPriceGroup.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsProductPriceGroup.State in [dsEdit, dsInsert] then cdsProductPriceGroup.Post;
  if cdsProductPriceGroup.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsProductPriceGroup.ApplyUpdates(0)
    else
      cdsProductPriceGroup.CancelUpdates;
  end;
end;

procedure TfrmProductPriceGroup.FormShow(Sender: TObject);
begin
  OpenDataSets;
end;

procedure TfrmProductPriceGroup.OpenDataSets;
begin
  cdsProductPriceGroup.Close;
  cdsProductPriceGroup.Open;
end;

end.
