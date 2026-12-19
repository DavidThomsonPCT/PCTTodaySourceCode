unit ufrmManufacturerDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxTextEdit,
  cxDBEdit, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxLabel, cxDBLabel,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxCurrencyEdit;

type
  TfrmManufacturerDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlManufacturer: TJvCaptionPanel;
    datManufacturer: TADODataSet;
    dsManufacturer: TDataSource;
    datCollections: TADODataSet;
    datGroups: TADODataSet;
    dsCollections: TDataSource;
    dsGroups: TDataSource;
    edtManufacturerName: TcxDBTextEdit;
    Label1: TLabel;
    qryCollection: TADODataSet;
    dsCollection: TDataSource;
    qryGroup: TADODataSet;
    dsGroup: TDataSource;
    cmdAddCollection: TADOCommand;
    cmdAddGroup: TADOCommand;
    pnlCollectionGroup: TPanel;
    pnlCollections: TJvCaptionPanel;
    grdCollections: TcxGrid;
    tvCollections: TcxGridDBTableView;
    tvCollectionsManufacturerID: TcxGridDBColumn;
    tvCollectionsCollectionID: TcxGridDBColumn;
    tvCollectionsCollectionName: TcxGridDBColumn;
    lvCollections: TcxGridLevel;
    pnlGroups: TJvCaptionPanel;
    grdGroups: TcxGrid;
    tvGroups: TcxGridDBTableView;
    tvGroupsManufacturerID: TcxGridDBColumn;
    tvGroupsGroupID: TcxGridDBColumn;
    tvGroupsGroupName: TcxGridDBColumn;
    lvGroups: TcxGridLevel;
    tvCollectionsSortOrder: TcxGridDBColumn;
    tvGroupsSortOrder: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCollectionsCollectionNamePropertiesNewLookupDisplayText(
      Sender: TObject; const AText: TCaption);
    procedure tvGroupsGroupNamePropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datCollectionsNewRecord(DataSet: TDataSet);
    procedure datGroupsNewRecord(DataSet: TDataSet);
  private
    FManufacturerID: integer;
    procedure AddCollection(const aCollectionName: string);
    procedure AddGroup(const aGroupName: string);
    procedure SetManufacturerID(const Value: integer);
    procedure GetManufacturerInfo(const aManufacturerID: integer);
    procedure GetCollections(const aManufacturerID: integer);
    procedure GetGroups(const aManufacturerID: integer);
    { Private declarations }
  public
    { Public declarations }
    property ManufacturerID: integer read FManufacturerID write SetManufacturerID;
  end;

var
  frmManufacturerDEF: TfrmManufacturerDEF;

implementation

{$R *.dfm}

uses udmProducts;

{ TForm1 }

procedure TfrmManufacturerDEF.acCancelExecute(Sender: TObject);
begin
  datManufacturer.Cancel;
  datCollections.Cancel;
  datGroups.Cancel;
end;

procedure TfrmManufacturerDEF.acNewExecute(Sender: TObject);
begin
  if datManufacturer.State in [dsEdit, dsInsert] then datManufacturer.Post;
  if datCollections.State in [dsEdit, dsInsert] then datCollections.Post;
  if datGroups.State in [dsEdit, dsInsert] then datGroups.Post;
  datManufacturer.Insert;
  edtManufacturerName.SetFocus;
end;

procedure TfrmManufacturerDEF.acSaveExecute(Sender: TObject);
begin
  if datManufacturer.State in [dsEdit, dsInsert] then datManufacturer.Post;
  if datCollections.State in [dsEdit, dsInsert] then datCollections.Post;
  if datGroups.State in [dsEdit, dsInsert] then datGroups.Post;

  FManufacturerID := datManufacturer.FieldByName('ManufacturerID').AsInteger;
  GetCollections(FManufacturerID);
  GetGroups(FManufacturerID);
end;

procedure TfrmManufacturerDEF.AddCollection(const aCollectionName: string);
begin
  cmdAddCollection.Parameters.ParamByName('CollectionName').Value := aCollectionName;
  cmdAddCollection.Execute;
end;

procedure TfrmManufacturerDEF.AddGroup(const aGroupName: string);
begin
  cmdAddGroup.Parameters.ParamByName('GroupName').Value := aGroupName;
  cmdAddGroup.Execute;
end;

procedure TfrmManufacturerDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
    ((datManufacturer.Active) and (datManufacturer.State in [dsEdit, dsInsert])) or
    ((datCollections.Active) and (datCollections.State in [dsEdit, dsInsert])) or
    ((datGroups.Active) and (datGroups.State in [dsEdit, dsInsert]));

  acSave.Enabled :=
    ((datManufacturer.Active) and (datManufacturer.State in [dsEdit, dsInsert])) or
    ((datCollections.Active) and (datCollections.State in [dsEdit, dsInsert])) or
    ((datGroups.Active) and (datGroups.State in [dsEdit, dsInsert]));
end;

procedure TfrmManufacturerDEF.datCollectionsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ManufacturerID').AsInteger := FManufacturerID;
end;

procedure TfrmManufacturerDEF.datGroupsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ManufacturerID').AsInteger := FManufacturerID;
end;

procedure TfrmManufacturerDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datManufacturer.State in [dsEdit, dsInsert]) or
      (datCollections.State in [dsEdit, dsInsert]) or
        (datGroups.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datManufacturer.Post;
      datCollections.Post;
      datGroups.Post;
    end
    else
    begin
      datManufacturer.Cancel;
      datCollections.Cancel;
      datGroups.Cancel;
    end;
  end;
end;

procedure TfrmManufacturerDEF.FormShow(Sender: TObject);
begin
  GetManufacturerInfo(FManufacturerID);

  if FManufacturerID = -1 then
    edtManufacturerName.SetFocus
  else
    ToolBar1.SetFocus;
end;

procedure TfrmManufacturerDEF.GetCollections(const aManufacturerID: integer);
begin
  datCollections.Close;
  if aManufacturerID <> -1 then
  begin
    datCollections.Parameters.ParamByName('ManufacturerID').Value := aManufacturerID;
    datCollections.Open;

    qryCollection.Close;
    qryCollection.Open;
  end;
end;

procedure TfrmManufacturerDEF.GetGroups(const aManufacturerID: integer);
begin
  datGroups.Close;
  if aManufacturerID <> -1 then
  begin
    datGroups.Parameters.ParamByName('ManufacturerID').Value := aManufacturerID;
    datGroups.Open;

    qryGroup.Close;
    qryGroup.Open;
  end;
end;

procedure TfrmManufacturerDEF.GetManufacturerInfo(
  const aManufacturerID: integer);
begin
  datManufacturer.Close;
  datManufacturer.Parameters.ParamByName('ManufacturerID').Value := aManufacturerID;
  datManufacturer.Open;

  GetCollections(aManufacturerID);
  GetGroups(aManufacturerID);
end;

procedure TfrmManufacturerDEF.SetManufacturerID(const Value: integer);
begin
  FManufacturerID := Value;
end;

procedure TfrmManufacturerDEF.tvCollectionsCollectionNamePropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  AddCollection(AText);
  qryCollection.Close;
  qryCollection.Open;
end;

procedure TfrmManufacturerDEF.tvGroupsGroupNamePropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  AddGroup(AText);
  qryGroup.Close;
  qryGroup.Open;
end;

end.
