unit ufrmPartCategory;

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
  TfrmPartCategory = class(TPCTSecureForm)
    datPartCategory: TADODataSet;
    dspPartCategory: TDataSetProvider;
    cdsPartCategory: TClientDataSet;
    dsPartPartCategory: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdPartCategory: TcxGrid;
    tvPartCategory: TcxGridDBTableView;
    tvPartCategoryPartCategoryID: TcxGridDBColumn;
    tvPartCategoryDescription: TcxGridDBColumn;
    lvPartCategory: TcxGridLevel;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveUpdate(Sender: TObject);
    procedure acCancelUpdate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
    procedure OpenDataSets;
  public
    { Public declarations }
  end;

var
  frmPartCategory: TfrmPartCategory;

implementation

uses uGasBinder, udmParts;

{$R *.dfm}

procedure TfrmPartCategory.acCancelUpdate(Sender: TObject);
begin
  inherited;
  if cdsPartCategory.State in [dsEdit, dsInsert] then cdsPartCategory.Post;
  if cdsPartCategory.ChangeCount > 0 then cdsPartCategory.CancelUpdates;
end;

procedure TfrmPartCategory.acSaveUpdate(Sender: TObject);
begin
  inherited;
  if cdsPartCategory.State in [dsEdit, dsInsert] then cdsPartCategory.Post;
  if cdsPartCategory.ChangeCount > 0 then cdsPartCategory.ApplyUpdates(0);
end;

procedure TfrmPartCategory.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if (cdsPartCategory.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsPartCategory.ChangeCount > 0) or (cdsPartCategory.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsPartCategory.ChangeCount > 0) or (cdsPartCategory.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmPartCategory.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if cdsPartCategory.State in [dsEdit, dsInsert] then cdsPartCategory.Post;
  if cdsPartCategory.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsPartCategory.ApplyUpdates(0)
    else
      cdsPartCategory.CancelUpdates;
  end;
end;

procedure TfrmPartCategory.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmPartCategory.FormShow(Sender: TObject);
begin
  inherited;
  OpenDataSets;
end;

procedure TfrmPartCategory.OpenDataSets;
begin
  cdsPartCategory.Close;
  cdsPartCategory.Open;
end;

end.
