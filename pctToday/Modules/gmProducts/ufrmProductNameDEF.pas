unit ufrmProductNameDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.Win.ADODB, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.Buttons, cxHyperLinkEdit, cxDBEdit, Vcl.StdCtrls,
  cxTextEdit, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.Grids, Vcl.DBGrids, System.UITypes;

type
  TfrmProductNameDEF = class(TForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datProductName: TADODataSet;
    dsProductName: TDataSource;
    pnlProduct: TJvCaptionPanel;
    Label2: TLabel;
    edtProductName: TcxDBTextEdit;
    Label7: TLabel;
    Label8: TLabel;
    btnGetBrochure: TButton;
    OpenDialog1: TOpenDialog;
    hlBrochure: TcxDBHyperLinkEdit;
    btnClearBrochure: TSpeedButton;
    edtWebSite: TcxDBHyperLinkEdit;
    qryProductType: TADODataSet;
    dsProductType: TDataSource;
    Label16: TLabel;
    edtProductType: TcxDBLookupComboBox;
    Label1: TLabel;
    edtProductNameID: TcxDBTextEdit;
    acNew: TAction;
    datMFGProductCollection: TADODataSet;
    dsMFGProductCollection: TDataSource;
    qryMFG: TADODataSet;
    dsMFG: TDataSource;
    pnlMFG: TJvCaptionPanel;
    qryMFGCollection: TADODataSet;
    dsMFGCollection: TDataSource;
    Label3: TLabel;
    edtManufacturer: TcxDBLookupComboBox;
    edtCollection: TcxDBLookupComboBox;
    Label4: TLabel;
    cdsMFGProductCollection: TClientDataSet;
    dspMFGProductCollection: TDataSetProvider;
    Label5: TLabel;
    edtGroup: TcxDBLookupComboBox;
    qryMFGGroup: TADODataSet;
    dsMFGGroup: TDataSource;
    datMFGProductGroup: TADODataSet;
    dspMFGProductGroup: TDataSetProvider;
    cdsMFGProductGroup: TClientDataSet;
    dsMFGProductGroup: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure btnClearBrochureClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnGetBrochureClick(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure cdsMFGProductCollectionNewRecord(DataSet: TDataSet);
    procedure cxDBLookupComboBox1PropertiesChange(Sender: TObject);
    procedure cdsMFGProductGroupNewRecord(DataSet: TDataSet);
  private
    FProductNameID: integer;
    FUserID: String;
    FManufacturerID: integer;
    procedure LoadCollections(const aManufacturerID: integer);
    procedure LoadGroups(const aManufacturerID: integer);
    procedure SetProductNameID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ProductNameID: integer read FProductNameID write SetProductNameID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProductNameDEF: TfrmProductNameDEF;

implementation

{$R *.dfm}

uses udmProducts;

procedure TfrmProductNameDEF.acCancelExecute(Sender: TObject);
begin
  if datProductName.State in [dsEdit, dsInsert] then datProductName.Cancel;
  if cdsMFGProductCollection.State in [dsEdit, dsInsert] then cdsMFGProductCollection.Post;
  if cdsMFGProductCollection.ChangeCount > 0 then cdsMFGProductCollection.CancelUpdates;
  if cdsMFGProductGroup.State in [dsEdit, dsInsert] then cdsMFGProductGroup.Post;
  if cdsMFGProductGroup.ChangeCount > 0 then cdsMFGProductGroup.CancelUpdates;
end;

procedure TfrmProductNameDEF.acNewExecute(Sender: TObject);
begin
  if cdsMFGProductCollection.State in [dsEdit, dsInsert] then cdsMFGProductCollection.Post;
  if cdsMFGProductCollection.ChangeCount > 0 then cdsMFGProductCollection.ApplyUpdates(0);
  if cdsMFGProductGroup.State in [dsEdit, dsInsert] then cdsMFGProductGroup.Post;
  if cdsMFGProductGroup.ChangeCount > 0 then cdsMFGProductGroup.ApplyUpdates(0);

  if datProductName.State in [dsEdit, dsInsert] then datProductName.Post;
  datProductName.Insert;
  edtProductType.SetFocus;
end;

procedure TfrmProductNameDEF.acSaveExecute(Sender: TObject);
begin
  if datProductName.State in [dsEdit, dsInsert] then datProductName.Post;
  if cdsMFGProductCollection.State in [dsEdit, dsInsert] then cdsMFGProductCollection.Post;
  if cdsMFGProductCollection.ChangeCount > 0 then cdsMFGProductCollection.ApplyUpdates(0);
  if cdsMFGProductGroup.State in [dsEdit, dsInsert] then cdsMFGProductGroup.Post;
  if cdsMFGProductGroup.ChangeCount > 0 then cdsMFGProductGroup.ApplyUpdates(0);
end;

procedure TfrmProductNameDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
    ((datProductName.Active) and (datProductName.State in [dsEdit, dsInsert])) or
      (cdsMFGProductCollection.Active and
        ((cdsMFGProductCollection.ChangeCount > 0) or (cdsMFGProductCollection.State in [dsEdit, dsInsert]))) or
      (cdsMFGProductGroup.Active and
        ((cdsMFGProductGroup.ChangeCount > 0) or (cdsMFGProductGroup.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
    ((datProductName.Active) and (datProductName.State in [dsEdit, dsInsert])) or
      (cdsMFGProductCollection.Active and
        ((cdsMFGProductCollection.ChangeCount > 0) or (cdsMFGProductCollection.State in [dsEdit, dsInsert]))) or
      (cdsMFGProductGroup.Active and
        ((cdsMFGProductGroup.ChangeCount > 0) or (cdsMFGProductGroup.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductNameDEF.btnGetBrochureClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    if not(datProductName.State in [dsEdit, dsInsert]) then datProductName.Edit;
    datProductName.FieldByName('Brochure').AsString := OpenDialog1.FileName;
  end;
end;

procedure TfrmProductNameDEF.cdsMFGProductCollectionNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductNameID').AsInteger := datProductName.FieldByName('ProductNameID').AsInteger;
end;

procedure TfrmProductNameDEF.cdsMFGProductGroupNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ManufacturerID').AsInteger := FManufacturerID;
  DataSet.FieldByName('ProductNameID').AsInteger := datProductName.FieldByName('ProductNameID').AsInteger;
end;

procedure TfrmProductNameDEF.cxDBLookupComboBox1PropertiesChange(
  Sender: TObject);
begin
  FManufacturerID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),-1);
  LoadCollections(FManufacturerID);
  LoadGroups(FManufacturerID);
end;

procedure TfrmProductNameDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsMFGProductCollection.State in [dsEdit,dsInsert] then cdsMFGProductCollection.Post;

  if (datProductName.State in [dsEdit, dsInsert]) or (cdsMFGProductCollection.ChangeCount > 0) then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProductName.Post;
      cdsMFGProductCollection.ApplyUpdates(0);
    end
    else
    begin
      datProductName.Cancel;
      cdsMFGProductCollection.CancelUpdates;
    end;
  end;
end;

procedure TfrmProductNameDEF.FormShow(Sender: TObject);
begin
  qryProductType.Close;
  qryProductType.Open;

  qryMFG.Close;
  qryMFG.Open;

  cdsMFGProductCollection.Close;
  datMFGProductCollection.Parameters.ParamByName('ProductNameID').Value := FProductNameID;
  cdsMFGProductCollection.Open;

  cdsMFGProductGroup.Close;
  datMFGProductGroup.Parameters.ParamByName('ProductNameID').Value := FProductNameID;
  cdsMFGProductGroup.Open;

  datProductName.Close;
  datProductName.Parameters.ParamByName('ProductNameID').Value := FProductNameID;
  datProductName.Open;
  edtProductType.SetFocus;
end;

procedure TfrmProductNameDEF.LoadCollections(const aManufacturerID: integer);
begin
  qryMFGCollection.Close;
  qryMFGCollection.Parameters.ParamByName('ManufacturerID').Value := aManufacturerID;
  qryMFGCollection.Open;
end;

procedure TfrmProductNameDEF.LoadGroups(const aManufacturerID: integer);
begin
  qryMFGGroup.Close;
  qryMFGGroup.Parameters.ParamByName('ManufacturerID').Value := aManufacturerID;
  qryMFGGroup.Open;
end;

procedure TfrmProductNameDEF.SetProductNameID(const Value: integer);
begin
  FProductNameID := Value;
end;

procedure TfrmProductNameDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmProductNameDEF.btnClearBrochureClick(Sender: TObject);
begin
  if Length(hlBrochure.Text) = 0 then exit;

  if not(datProductName.State in [dsEdit]) then
  begin
    datProductName.Edit;
    datProductName.FieldByName('Brochure').Clear;
  end;

end;

end.
