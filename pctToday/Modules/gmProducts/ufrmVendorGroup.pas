unit ufrmVendorGroup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, Data.DB,
  Datasnap.DBClient, Datasnap.Provider, Data.Win.ADODB, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxTextEdit,
  cxDBLookupComboBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit;

type
  TfrmVendorGroup = class(TForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    datVendorGroup: TADODataSet;
    dspVendorGroup: TDataSetProvider;
    cdsVendorGroup: TClientDataSet;
    dsVendorGroup: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryVendor: TADODataSet;
    dsVendor: TDataSource;
    tvVendorGroup: TcxGridDBTableView;
    lvVendorGroup: TcxGridLevel;
    grdVendorGroup: TcxGrid;
    tvVendorGroupVendorGroupID: TcxGridDBColumn;
    tvVendorGroupVendorGroupName: TcxGridDBColumn;
    tvVendorGroupVendorID: TcxGridDBColumn;
    tvVendorGroupSortOrder: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVendorGroup: TfrmVendorGroup;

implementation

{$R *.dfm}

uses udmProducts;

procedure TfrmVendorGroup.acCancelExecute(Sender: TObject);
begin
  if cdsVendorGroup.State in [dsEdit, dsInsert] then cdsVendorGroup.Post;
  if cdsVendorGroup.ChangeCount > 0 then cdsVendorGroup.CancelUpdates;
end;

procedure TfrmVendorGroup.acSaveExecute(Sender: TObject);
begin
  if cdsVendorGroup.State in [dsEdit, dsInsert] then cdsVendorGroup.Post;
  if cdsVendorGroup.ChangeCount > 0 then cdsVendorGroup.ApplyUpdates(0);
end;

procedure TfrmVendorGroup.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((cdsVendorGroup.Active) and ((cdsVendorGroup.ChangeCount > 0) or (cdsVendorGroup.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
      ((cdsVendorGroup.Active) and ((cdsVendorGroup.ChangeCount > 0) or (cdsVendorGroup.State in [dsEdit, dsInsert])));
end;

procedure TfrmVendorGroup.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsVendorGroup.State in [dsEdit, dsInsert] then cdsVendorGroup.Post;
  if cdsVendorGroup.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsVendorGroup.ApplyUpdates(0)
    else
      cdsVendorGroup.CancelUpdates;
  end;
end;

procedure TfrmVendorGroup.FormShow(Sender: TObject);
begin
  qryVendor.Close;
  qryVendor.Open;

  cdsVendorGroup.Close;
  cdsVendorGroup.Open;
end;

end.
