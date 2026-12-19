unit ufrmGroupsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLabel, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxDBLabel, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Grids, Vcl.DBGrids, cxDBEdit,
  cxCurrencyEdit, Vcl.StdCtrls, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes, cxCheckBox, cxImageComboBox;

type
  TfrmGroupsDEF = class(TForm)
    JvCaptionPanel2: TJvCaptionPanel;
    datGroups: TFDQuery;
    dsOptionsGroups: TDataSource;
    tvGroups: TcxGridDBTableView;
    lvGroups: TcxGridLevel;
    grdGroups: TcxGrid;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnNewVersion: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    tvGroupsID: TcxGridDBColumn;
    tvGroupsDescription: TcxGridDBColumn;
    tvGroupsMandatory: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProjectID: integer;
    procedure SaveAffected;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmGroupsDEF: TfrmGroupsDEF;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmGroupsDEF.acCancelExecute(Sender: TObject);
begin
  datGroups.Cancel;
  datGroups.CancelUpdates;
end;

procedure TfrmGroupsDEF.acSaveExecute(Sender: TObject);
begin
  SaveAffected;
end;

procedure TfrmGroupsDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datGroups.Active and ((datGroups.State in [dsInsert, dsEdit]) or (datGroups.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmGroupsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datGroups.State in [dsEdit, dsinsert] then datGroups.Post;

  if datGroups.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
        SaveAffected
    else
    begin
      datGroups.Cancel;
      datGroups.CancelUpdates;
    end;
  end;
end;

procedure TfrmGroupsDEF.FormShow(Sender: TObject);
begin
  datGroups.Close;
  datGroups.Open();
end;

procedure TfrmGroupsDEF.SaveAffected;
var
  iErrors: integer;
begin
  if datGroups.State in [dsEdit, dsInsert] then datGroups.Post;
  if datGroups.ChangeCount > 0 then
  begin
    dmOptionsSelector.conMPCs.StartTransaction;
    iErrors := datGroups.ApplyUpdates;
    if iErrors = 0 then
    begin
      datGroups.CommitUpdates;
      dmOptionsSelector.conMPCs.Commit;
    end
    else
    dmOptionsSelector.conMPCs.Rollback;
  end;
end;

end.
