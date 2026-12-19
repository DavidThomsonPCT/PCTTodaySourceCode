unit ufrmOptionsGroups;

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
  Vcl.ToolWin, System.UITypes, cxCheckBox, Vcl.Menus;

type
  TfrmOptionsGroups = class(TForm)
    JvCaptionPanel2: TJvCaptionPanel;
    qryOptionsList: TFDQuery;
    dsOptionsList: TDataSource;
    datOptionsGroups: TFDQuery;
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
    JvCaptionPanel3: TJvCaptionPanel;
    Label3: TLabel;
    edtBuilder: TcxDBTextEdit;
    Label4: TLabel;
    edtProjectName: TcxDBTextEdit;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    qryGroups: TFDQuery;
    dsGroups: TDataSource;
    tvGroupsID: TcxGridDBColumn;
    tvGroupsProjectID: TcxGridDBColumn;
    tvGroupsGroupID: TcxGridDBColumn;
    tvGroupsProjectOptionCodeID: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Groups1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure datOptionsGroupsNewRecord(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Groups1Click(Sender: TObject);
  private
    FProjectID: integer;
    procedure SaveAffected;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmOptionsGroups: TfrmOptionsGroups;

implementation

{$R *.dfm}

uses udmOptionsSelector, ufrmGroupsDEF;

procedure TfrmOptionsGroups.acCancelExecute(Sender: TObject);
begin
  datOptionsGroups.Cancel;
  datOptionsGroups.CancelUpdates;
end;

procedure TfrmOptionsGroups.acSaveExecute(Sender: TObject);
begin
  SaveAffected;
end;

procedure TfrmOptionsGroups.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datOptionsGroups.Active and ((datOptionsGroups.State in [dsInsert, dsEdit]) or (datOptionsGroups.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmOptionsGroups.datOptionsGroupsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmOptionsGroups.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datOptionsGroups.State in [dsEdit, dsinsert] then datOptionsGroups.Post;

  if datOptionsGroups.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
        SaveAffected
    else
    begin
      datOptionsGroups.Cancel;
      datOptionsGroups.CancelUpdates;
    end;
  end;
end;

procedure TfrmOptionsGroups.FormShow(Sender: TObject);
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  qryGroups.Close;
  qryGroups.Open();

  qryOptionsList.Close;
  qryOptionsList.ParamByName('ProjectID').AsInteger := FProjectID;
  qryOptionsList.Open();

  datOptionsGroups.Close;
  datOptionsGroups.ParamByName('ProjectID').AsInteger := FProjectID;
  datOptionsGroups.Open();
end;

procedure TfrmOptionsGroups.Groups1Click(Sender: TObject);
var
  frmGroupsDEF: TfrmGroupsDEF;
begin
  frmGroupsDEF := TfrmGroupsDEF.Create(Self);
  try
    frmGroupsDEF.ShowModal;
  finally
    frmGroupsDEF.Release;
  end;
end;

procedure TfrmOptionsGroups.SaveAffected;
var
  iErrors: integer;
begin
  if datOptionsGroups.State in [dsEdit, dsInsert] then datOptionsGroups.Post;
  if datOptionsGroups.ChangeCount > 0 then
  begin
    dmOptionsSelector.conMPCs.StartTransaction;
    iErrors := datOptionsGroups.ApplyUpdates;
    if iErrors = 0 then
    begin
      datOptionsGroups.CommitUpdates;
      dmOptionsSelector.conMPCs.Commit;
    end
    else
    dmOptionsSelector.conMPCs.Rollback;
  end;
end;

end.
