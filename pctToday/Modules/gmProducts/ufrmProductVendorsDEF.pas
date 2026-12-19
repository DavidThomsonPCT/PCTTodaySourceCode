unit ufrmProductVendorsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls,
  Vcl.ToolWin, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.StdCtrls, Data.DB,
  Data.Win.ADODB, cxImageComboBox, Datasnap.DBClient, Datasnap.Provider,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit,
  cxCalendar, cxCurrencyEdit;

type
  TfrmProductVendorsDEF = class(TForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datProductVendor: TADODataSet;
    dsProductVendor: TDataSource;
    pnlProduct: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edtProductID: TcxDBTextEdit;
    edtPCTProductDesc: TcxDBTextEdit;
    qryVendors: TADODataSet;
    dsVendors: TDataSource;
    qryProduct: TADODataSet;
    dsProduct: TDataSource;
    Label3: TLabel;
    Label5: TLabel;
    edtCost: TcxDBCurrencyEdit;
    Label6: TLabel;
    edtEffectiveDate: TcxDBDateEdit;
    Label8: TLabel;
    edtVendorSKU: TcxDBTextEdit;
    Label10: TLabel;
    edtDiscontinuedDate: TcxDBDateEdit;
    Label11: TLabel;
    qryVendorGroup: TADODataSet;
    dspVendorGroup: TDataSetProvider;
    cdsVendorGroup: TClientDataSet;
    dsVendorGroup: TDataSource;
    cbVendorGroup: TcxDBImageComboBox;
    cbVendor: TcxDBImageComboBox;
    procedure FormShow(Sender: TObject);
    procedure datProductVendorNewRecord(DataSet: TDataSet);
    procedure cbVendorGroupPropertiesInitPopup(Sender: TObject);
    procedure cbVendorPropertiesCloseUp(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProductID: integer;
    FVendorID: integer;
    FisNew: boolean;
    procedure SetProductID(const Value: integer);
    procedure SetisNew(const Value: boolean);
    { Private declarations }
  public
    { Public declarations }
    property isNew: boolean read FisNew write SetisNew;
    property ProductID: integer read FProductID write SetProductID;
  end;

var
  frmProductVendorsDEF: TfrmProductVendorsDEF;

implementation

{$R *.dfm}

uses udmProducts;

{ TfrmProductVendorsDEF }

procedure TfrmProductVendorsDEF.acCancelExecute(Sender: TObject);
begin
  if datProductVendor.State in [dsEdit, dsInsert] then datProductVendor.Cancel;
end;

procedure TfrmProductVendorsDEF.acSaveExecute(Sender: TObject);
begin
  if datProductVendor.State in [dsEdit, dsInsert] then datProductVendor.Post;
end;

procedure TfrmProductVendorsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acCancel.Enabled :=
      ((datProductVendor.Active) and (datProductVendor.State in [dsEdit, dsInsert]));

  acSave.Enabled :=
      ((datProductVendor.Active) and (datProductVendor.State in [dsEdit, dsInsert]));
end;

procedure TfrmProductVendorsDEF.cbVendorGroupPropertiesInitPopup(
  Sender: TObject);
begin
  cbVendorGroup.Properties.Items.Clear;
  cdsVendorGroup.First;
  while not cdsVendorGroup.eof do
  begin
    with cbVendorGroup.Properties.Items.Add do
    begin
      Value := cdsVendorGroup.FieldByName('VendorGroupID').AsString;
      Description := cdsVendorGroup.FieldByName('VendorGroupName').AsString;
    end;
    cdsVendorGroup.Next;
  end;
  cdsVendorGroup.First;
end;

procedure TfrmProductVendorsDEF.cbVendorPropertiesCloseUp(Sender: TObject);
begin
  FVendorID :=  cbVendor.Properties.Items[cbVendor.ItemIndex].Value;
  cdsVendorGroup.Filter := 'VendorID = '+IntToStr(FVendorID);
  cdsVendorGroup.Filtered := True;
end;

procedure TfrmProductVendorsDEF.datProductVendorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmProductVendorsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProductVendor.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save changes?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProductVendor.Post;
    end
    else
    begin
      datProductVendor.Cancel;
    end;
  end;
end;

procedure TfrmProductVendorsDEF.FormShow(Sender: TObject);
begin
  datProductVendor.Close;

  qryVendors.Close;
  qryVendors.Open;

  qryVendors.First;
  while not qryVendors.eof do
  begin
    with cbVendor.Properties.Items.Add do
    begin
      Value := qryVendors.FieldByName('VendorID').AsString;
      Description := qryVendors.FieldByName('CompanyName').AsString;
    end;
    qryVendors.Next;
  end;
  qryVendors.Close;

  qryProduct.Close;
  qryProduct.Parameters.ParamByName('ProductID').Value := FProductID;
  qryProduct.Open;

  cdsVendorGroup.Close;
  cdsVendorGroup.Open;

  if FisNew then
  begin
    datProductVendor.Open;
    datProductVendor.Insert;
  end
  else
  begin
    datProductVendor.Parameters.ParamByName('ProductID').Value := FProductID;
    datProductVendor.Open;

    FVendorID := cbVendor.Properties.Items[cbVendor.ItemIndex].Value;
    cdsVendorGroup.Filter := 'VendorID = '+IntToStr(FVendorID);
    cdsVendorGroup.Filtered := True;

    cbVendorGroup.Properties.Items.Clear;
    cdsVendorGroup.First;
    while not cdsVendorGroup.eof do
    begin
      with cbVendorGroup.Properties.Items.Add do
      begin
        Value := cdsVendorGroup.FieldByName('VendorGroupID').AsString;
        Description := cdsVendorGroup.FieldByName('VendorGroupName').AsString;
      end;
      cdsVendorGroup.Next;
    end;
    cdsVendorGroup.First;
  end;
end;

procedure TfrmProductVendorsDEF.SetisNew(const Value: boolean);
begin
  FisNew := Value;
end;

procedure TfrmProductVendorsDEF.SetProductID(const Value: integer);
begin
  FProductID := Value;
end;

end.
