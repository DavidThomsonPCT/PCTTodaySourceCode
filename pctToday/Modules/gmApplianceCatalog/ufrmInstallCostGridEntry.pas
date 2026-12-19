unit ufrmInstallCostGridEntry;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxDBLookupComboBox, System.UITypes;

type
  TfrmInstallCostGridEntry = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datInstallCost: TFDQuery;
    dsInstallCost: TDataSource;
    qryVendors: TFDQuery;
    dsVendors: TDataSource;
    qryBrands: TFDQuery;
    dsBrands: TDataSource;
    qryTypes: TFDQuery;
    dsTypes: TDataSource;
    tvInstallCost: TcxGridDBTableView;
    lvInstallCost: TcxGridLevel;
    grdInstallCost: TcxGrid;
    tvInstallCostVendorID: TcxGridDBColumn;
    tvInstallCostBrandID: TcxGridDBColumn;
    tvInstallCostTypeID: TcxGridDBColumn;
    tvInstallCostSize: TcxGridDBColumn;
    tvInstallCostCost: TcxGridDBColumn;
    qrySizes: TFDQuery;
    dsSizes: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInstallCostGridEntry: TfrmInstallCostGridEntry;

implementation

{$R *.dfm}

uses udmApplianceCatalog;

procedure TfrmInstallCostGridEntry.acSaveExecute(Sender: TObject);
var
  iErrors: integer;
begin
  if datInstallCost.State in [dsEdit, dsInsert] then datInstallCost.Post;
  if datInstallCost.ChangeCount > 0 then
  begin
    dmApplianceCatalog.conMPCS.StartTransaction;
    iErrors := datInstallCost.ApplyUpdates;
    if iErrors = 0 then
    begin
      datInstallCost.CommitUpdates;
      dmApplianceCatalog.conMPCS.Commit;
    end
    else
      dmApplianceCatalog.conMPCS.Rollback;
  end;
end;

procedure TfrmInstallCostGridEntry.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datInstallCost.Active) and
      ((datInstallCost.State in [dsEdit, dsInsert]) or (datInstallCost.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmInstallCostGridEntry.btnCancelClick(Sender: TObject);
begin
  if datInstallCost.State in [dsEdit, dsInsert] then datInstallCost.Post;
  datInstallCost.CancelUpdates;
end;

procedure TfrmInstallCostGridEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  iErrors: integer;
begin
  if datInstallCost.State in [dsEdit, dsInsert] then datInstallCost.Post;
  if datInstallCost.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      dmApplianceCatalog.conMPCS.StartTransaction;
      iErrors := datInstallCost.ApplyUpdates;
      if iErrors = 0 then
      begin
        datInstallCost.CommitUpdates;
        dmApplianceCatalog.conMPCS.Commit;
      end
      else
        dmApplianceCatalog.conMPCS.Rollback;
    end;
  end;
end;

procedure TfrmInstallCostGridEntry.FormShow(Sender: TObject);
begin
  qryVendors.Close;
  qryVendors.Open();
  qryBrands.Close;
  qryBrands.Open();
  qryTypes.Close;
  qryTypes.Open();
  qrySizes.Close;
  qrySizes.Open();

  datInstallCost.Close;
  datInstallCost.Open();
end;

end.
