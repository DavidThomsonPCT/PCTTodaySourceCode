unit ufrmCPCreateSKUs;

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
  Datasnap.Provider, cxCalendar, cxCheckBox, System.UITypes, cxImageComboBox,
  dxUIAClasses;

type
  TfrmCPCreateSKUs = class(TForm)
    JvCaptionPanel4: TJvCaptionPanel;
    qryProduct: TFDQuery;
    dsProduct: TDataSource;
    qryProductColors: TFDQuery;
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
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtProductName: TcxDBTextEdit;
    mDescription: TcxDBMemo;
    edtBrochure: TcxDBHyperLinkEdit;
    edtWebSite: TcxDBHyperLinkEdit;
    pnlColors: TJvCaptionPanel;
    pnlSizes: TJvCaptionPanel;
    datSizes: TFDQuery;
    dsSizes: TDataSource;
    tvSizes: TcxGridDBTableView;
    lvSizes: TcxGridLevel;
    grdSizes: TcxGrid;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesLength: TcxGridDBColumn;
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
    tvSKUShape: TcxGridDBColumn;
    tvSKUComments: TcxGridDBColumn;
    tvSKULength: TcxGridDBColumn;
    tvSKUWidth: TcxGridDBColumn;
    tvSKUWasteFactor: TcxGridDBColumn;
    tvSKUDiscontinued: TcxGridDBColumn;
    acCreateSKUs: TAction;
    datSizesID: TFDAutoIncField;
    datSizesProductID: TIntegerField;
    datSizesLength: TBCDField;
    datSizesWidth: TBCDField;
    datSizesThisOne: TBooleanField;
    tvSizesThisOne: TcxGridDBColumn;
    edtVendor: TcxDBTextEdit;
    edtMatertialType: TcxDBTextEdit;
    edtCollection: TcxDBTextEdit;
    edtConstructionType: TcxDBTextEdit;
    tvSKUColorID: TcxGridDBColumn;
    tvSKUShapeID: TcxGridDBColumn;
    tvSKUConstructionTypeID: TcxGridDBColumn;
    qrySKUProductColors: TFDQuery;
    dsSKUProductColors: TDataSource;
    qryShapes: TFDQuery;
    dsShapes: TDataSource;
    datSizesShapeID: TIntegerField;
    ScrollBox1: TScrollBox;
    cgColors: TcxCheckGroup;
    tvSKUColorType: TcxGridDBColumn;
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
    procedure datSKUsNewRecord(DataSet: TDataSet);
  private
    FProductID, FVendorID, FConstructionTypeID: integer;
    FUserID: String;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetColors(const aProductID: integer);
    procedure GetSKUs(const aProductID: integer);
    procedure GetProductColors(const aProductID: integer);
    procedure SaveSKUs;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCPCreateSKUs: TfrmCPCreateSKUs;

implementation

{$R *.dfm}

uses udmCPProducts;

procedure TfrmCPCreateSKUs.acCancelExecute(Sender: TObject);
begin
  datSizes.Cancel;
  datSKUs.Cancel;
  if datSizes.ChangeCount > 0 then datSizes.CancelUpdates;
  if datSKUs.ChangeCount > 0 then datSKUs.CancelUpdates;
end;

procedure TfrmCPCreateSKUs.acCreateSKUsExecute(Sender: TObject);
var
  I, FColorID: Integer;
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  datSKUs.DisableControls;
  for I := 0 to cgColors.Properties.Items.Count - 1 do
  begin
    if cgColors.States[I] = cbsChecked then
    begin
      datSizes.First;
      while not datSizes.eof do
      begin
        if datSizes.FieldByName('ThisOne').AsBoolean then
        begin
          FColorID := cgColors.Properties.Items[I].Tag;
          if not(datSKUs.Locate('ProductID;VendorID;ColorID;Length;Width;ShapeID',
            VarArrayOf(
                  [FProductID,
                   FVendorID,
                   FColorID,
                   datSizes.FieldByName('Length').AsFloat,
                   datSizes.FieldByName('Width').AsFloat,
                   datSizes.FieldByName('ShapeID').AsInteger]),[])) then
          begin
            datSKUs.Insert;
            datSKUs.FieldByName('ProductID').AsInteger := FProductID;
            datSKUs.FieldByName('VendorID').AsInteger := FVendorID;
            datSKUs.FieldByName('ColorID').AsInteger := FColorID;
            datSKUs.FieldByName('Length').AsFloat := datSizes.FieldByName('Length').AsFloat;
            datSKUs.FieldByName('Width').AsFloat := datSizes.FieldByName('Width').AsFloat;
            datSKUs.FieldByName('ShapeID').AsInteger := datSizes.FieldByName('ShapeID').AsInteger;
            datSKUs.FieldByName('WasteFactor').AsFloat := 1.0;
            datSKUs.Post;
          end;
        end;
        datSizes.Next;
      end;

    end;
  end;
  datSKUS.First;
  datSKUs.EnableControls;
end;

procedure TfrmCPCreateSKUs.acNewExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmCPCreateSKUs.acSaveExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  SaveSKUs;
  GetProductColors(FProductID);
  GetColors(FProductID);
  GetProduct(FProductID);
end;

procedure TfrmCPCreateSKUs.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKUs.Active and (datSKUs.State in [dsEdit, dsInsert]) or (datSKUs.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
//  acCreateSKUs.Enabled := not(acSave.Enabled);
end;

procedure TfrmCPCreateSKUs.SaveSKUs;
var
  iErrors: integer;
  bWasteFactorGood: boolean;
begin
  if datSKUs.State in [dsEdit, dsInsert] then datSKUs.Post;
  bWasteFactorGood := True;

  datSKUs.First;
  while not datSKUs.eof do
  begin
    if datSKUs.FieldByName('WasteFactor').AsFloat = 0 then
    begin
      bWasteFactorGood := False;
    end;
    datSKUs.Next;
  end;

  if bWasteFactorGood then
  begin
    if datSKUs.ChangeCount > 0 then
    begin
      dmCPProducts.conMPCS.StartTransaction;
      iErrors := datSKUs.ApplyUpdates;
      if iErrors = 0 then
      begin
        datSKUs.CommitUpdates;
        dmCPProducts.conMPCS.Commit;
      end
      else
      dmCPProducts.conMPCS.Rollback;
    end;
  end
  else
  begin
    MessageDlg('Waste Factor cannot be 0.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmCPCreateSKUs.tvSKUEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if (AItem = tvSKUWasteFactor) or
      (AItem = tvSKUComments) or
       (AItem = tvSKUDiscontinued) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmCPCreateSKUs.qryProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  GetSizes(FProductID);
end;

procedure TfrmCPCreateSKUs.datSizesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmCPCreateSKUs.datSKUsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCPCreateSKUs.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmCPCreateSKUs.FormShow(Sender: TObject);
begin
  qryShapes.Close;
  qryShapes.Open();

  GetProductColors(FProductID);
  GetColors(FProductID);
  GetProduct(FProductID);
end;

procedure TfrmCPCreateSKUs.GetColors(const aProductID: integer);
var
  I: Integer;
begin
  qryProductColors.Close;
  qryProductColors.ParamByName('ProductID').AsInteger := aProductID;
  qryProductColors.Open();

  cgColors.Properties.Items.Clear;
  while not qryProductColors.eof do
  begin
    with cgColors.Properties.Items.Add do
    begin
      Tag := qryProductColors.FieldByName('ColorID').AsInteger;
      Caption :=  qryProductColors.FieldByName('Color').AsString;
    end;
    qryProductColors.Next;
  end;
  cgColors.Height := 50 +((cgColors.Properties.Items.Count - 1) * 21);
  qryProductColors.Close;
end;

procedure TfrmCPCreateSKUs.GetProduct(const aProductID: integer);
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

procedure TfrmCPCreateSKUs.GetProductColors(const aProductID: integer);
begin
  qrySKUProductColors.Close;
  qrySKUProductColors.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUProductColors.Open();
end;

procedure TfrmCPCreateSKUs.GetSizes(const aProductID: integer);
begin
  datSizes.Close;
  datSizes.ParamByName('ProductID').AsInteger := aProductID;
  datSizes.Open();
end;

procedure TfrmCPCreateSKUs.GetSKUs(const aProductID: integer);
begin
  datSKUs.Close;
  datSKUs.ParamByName('ProductID').AsInteger := aProductID;
  datSKUs.Open();
end;

end.
