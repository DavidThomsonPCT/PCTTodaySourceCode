unit ufrmWDCreateSKUs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxHyperLinkEdit, cxDBEdit, cxMemo,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxTextEdit, Vcl.StdCtrls, cxGroupBox, cxCheckGroup, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, Datasnap.DBClient,
  Datasnap.Provider, cxCalendar, cxCheckBox, System.UITypes, dxUIAClasses;

type
  TfrmWDCreateSKUs = class(TForm)
    JvCaptionPanel4: TJvCaptionPanel;
    qryProduct: TFDQuery;
    dsProduct: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlTop: TPanel;
    pnlProductInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtProductName: TcxDBTextEdit;
    mDescription: TcxDBMemo;
    edtBrochure: TcxDBHyperLinkEdit;
    edtWebSite: TcxDBHyperLinkEdit;
    pnlSizes: TJvCaptionPanel;
    datSizes: TFDQuery;
    dsSizes: TDataSource;
    tvSizes: TcxGridDBTableView;
    lvSizes: TcxGridLevel;
    grdSizes: TcxGrid;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesWidth: TcxGridDBColumn;
    tvSizesThickness: TcxGridDBColumn;
    btnCreateSKUs: TButton;
    dsSKU: TDataSource;
    datSKUs: TFDQuery;
    tvSKU: TcxGridDBTableView;
    lvSKU: TcxGridLevel;
    grdSKU: TcxGrid;
    tvSKUID: TcxGridDBColumn;
    tvSKUProductID: TcxGridDBColumn;
    tvSKUVendorID: TcxGridDBColumn;
    tvSKUComments: TcxGridDBColumn;
    tvSKUWidth: TcxGridDBColumn;
    tvSKUThickness: TcxGridDBColumn;
    tvSKUWasteFactor: TcxGridDBColumn;
    tvSKUDiscontinued: TcxGridDBColumn;
    acCreateSKUs: TAction;
    datSizesID: TFDAutoIncField;
    datSizesProductID: TIntegerField;
    datSizesThickness: TStringField;
    datSizesThisOne: TBooleanField;
    tvSizesThisOne: TcxGridDBColumn;
    edtVendor: TcxDBTextEdit;
    qryWasteFactor: TFDQuery;
    Label10: TLabel;
    edtMfgProcess: TcxDBTextEdit;
    datSizesSizing: TStringField;
    tvSizesMinLength: TcxGridDBColumn;
    tvSizesMaxLength: TcxGridDBColumn;
    tvSizesSizing: TcxGridDBColumn;
    tvSKUSizing: TcxGridDBColumn;
    tvSKUMinLength: TcxGridDBColumn;
    tvSKUMaxLength: TcxGridDBColumn;
    Label3: TLabel;
    edtCollection: TcxDBTextEdit;
    Label4: TLabel;
    edtSpecies: TcxDBTextEdit;
    datSizesMinLength: TCurrencyField;
    datSizesMaxLength: TCurrencyField;
    datSizesWidth: TCurrencyField;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure qryProductAfterPost(DataSet: TDataSet);
    procedure datSizesNewRecord(DataSet: TDataSet);
    procedure acCreateSKUsExecute(Sender: TObject);
    procedure tvSKUEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datSKUsBeforePost(DataSet: TDataSet);
    procedure datSKUsNewRecord(DataSet: TDataSet);
  private
    FProductID, FVendorID: integer;
    FUserID: String;
    FWasteFactor: real;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetSKUs(const aProductID: integer);
    procedure SaveSKUs;
    function GetWasteFactor(const aProductID: integer): real;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmWDCreateSKUs: TfrmWDCreateSKUs;

implementation

{$R *.dfm}

uses udmWDProducts;

procedure TfrmWDCreateSKUs.acCancelExecute(Sender: TObject);
begin
  datSizes.Cancel;
  datSKUs.Cancel;
  if datSizes.ChangeCount > 0 then datSizes.CancelUpdates;
  if datSKUs.ChangeCount > 0 then datSKUs.CancelUpdates;
end;

procedure TfrmWDCreateSKUs.acCreateSKUsExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  datSKUs.DisableControls;
  datSizes.First;
  while not datSizes.eof do
  begin
    if datSizes.FieldByName('ThisOne').AsBoolean then
    begin
      if not(datSKUs.Locate('ProductID;VendorID;Thickness;Sizing;MinLength;MaxLength;Width',
        VarArrayOf(
              [FProductID,
               FVendorID,
               datSizes.FieldByName('Thickness').AsString,
               datSizes.FieldByName('Sizing').AsString,
               datSizes.FieldByName('MinLength').AsFloat,
               datSizes.FieldByName('MaxLength').AsFloat,
               datSizes.FieldByName('Width').AsFloat]),[])) then
      begin
        datSKUs.Insert;
        datSKUs.FieldByName('ProductID').AsInteger := FProductID;
        datSKUs.FieldByName('VendorID').AsInteger := FVendorID;
        datSKUs.FieldByName('Sizing').AsString := datSizes.FieldByName('Sizing').AsString;
        datSKUs.FieldByName('MinLength').AsFloat := datSizes.FieldByName('MinLength').AsFloat;
        datSKUs.FieldByName('MaxLength').AsFloat := datSizes.FieldByName('MaxLength').AsFloat;
        datSKUs.FieldByName('Width').AsFloat := datSizes.FieldByName('Width').AsFloat;
        datSKUs.FieldByName('Thickness').AsString := datSizes.FieldByName('Thickness').AsString;
        datSKUs.FieldByName('WasteFactor').AsFloat := FWasteFactor;
        datSKUs.Post;
      end;
    end;
    datSizes.Next;
  end;

  datSKUS.First;
  datSKUs.EnableControls;
end;

procedure TfrmWDCreateSKUs.acNewExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmWDCreateSKUs.acSaveExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  SaveSKUs;
end;

procedure TfrmWDCreateSKUs.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKUs.Active and (datSKUs.State in [dsEdit, dsInsert]) or (datSKUs.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmWDCreateSKUs.SaveSKUs;
var
  iErrors: integer;
begin
  if datSKUs.State in [dsEdit, dsInsert] then datSKUs.Post;
  if datSKUs.ChangeCount > 0 then
  begin
    dmWDProducts.conMPCS.StartTransaction;
    iErrors := datSKUs.ApplyUpdates;
    if iErrors = 0 then
    begin
      datSKUs.CommitUpdates;
      dmWDProducts.conMPCS.Commit;
    end
    else
    dmWDProducts.conMPCS.Rollback;
  end;
end;

procedure TfrmWDCreateSKUs.tvSKUEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if (AItem = tvSKUWasteFactor) or
      (AItem = tvSKUComments) or
       (AItem = tvSKUDiscontinued) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmWDCreateSKUs.qryProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  GetSizes(FProductID);
end;

procedure TfrmWDCreateSKUs.datSizesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmWDCreateSKUs.datSKUsBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('WasteFactor').AsFloat = 0 then
  begin
    MessageDlg('Waste Factor cannot be 0.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmWDCreateSKUs.datSKUsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmWDCreateSKUs.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datSKUs.State in [dsEdit, dsInsert]) then datSKUs.Post;
  if (datSKUs.ChangeCount > 0) or
      (datSizes.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveSKUs;
      if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
    end
    else
    begin
      datSKUs.Cancel;
    end;
  end;
end;

procedure TfrmWDCreateSKUs.FormShow(Sender: TObject);
begin
  GetProduct(FProductID);
  FWasteFactor := GetWasteFactor(FProductID);
end;

procedure TfrmWDCreateSKUs.GetProduct(const aProductID: integer);
begin
  qryProduct.Close;
  qryProduct.ParamByName('ProductID').AsInteger := aProductID;
  qryProduct.Open();
  FVendorID := qryProduct.FieldByName('VendorID').AsInteger;

  datSizes.Close;
  if qryProduct.RecordCount = 1 then GetSizes(aProductID);

  datSKUs.Close;
  if qryProduct.RecordCount = 1 then GetSKUs(aProductID);
end;

procedure TfrmWDCreateSKUs.GetSizes(const aProductID: integer);
begin
  datSizes.Close;
  datSizes.ParamByName('ProductID').AsInteger := aProductID;
  datSizes.Open();
end;

procedure TfrmWDCreateSKUs.GetSKUs(const aProductID: integer);
begin
  datSKUs.Close;
  datSKUs.ParamByName('ProductID').AsInteger := aProductID;
  datSKUs.Open();
end;

function TfrmWDCreateSKUs.GetWasteFactor(const aProductID: integer): real;
begin
  Result := 0;
  qryWasteFactor.Close;
  qryWasteFactor.ParamByName('ProductID').AsInteger := aProductID;
  qryWasteFactor.Open();
  if qryWasteFactor.RecordCount = 1 then
    Result := qryWasteFactor.FieldByName('WasteFactor').AsFloat;
  qryWasteFactor.Close;
end;

end.
