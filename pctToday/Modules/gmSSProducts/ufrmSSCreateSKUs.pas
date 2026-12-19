unit ufrmSSCreateSKUs;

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
  TfrmSSCreateSKUs = class(TForm)
    JvCaptionPanel4: TJvCaptionPanel;
    qryProduct: TFDQuery;
    dsProduct: TDataSource;
    qryProductFinishes: TFDQuery;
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
    pnlFinishes: TJvCaptionPanel;
    cgFinishes: TcxCheckGroup;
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
    tvSKUPatternType: TcxGridDBColumn;
    tvSKUBookMatch: TcxGridDBColumn;
    tvSKUComments: TcxGridDBColumn;
    tvSKULength: TcxGridDBColumn;
    tvSKUWidth: TcxGridDBColumn;
    tvSKUThickness: TcxGridDBColumn;
    tvSKUWasteFactor: TcxGridDBColumn;
    tvSKUDiscontinued: TcxGridDBColumn;
    acCreateSKUs: TAction;
    datSizesID: TFDAutoIncField;
    datSizesProductID: TIntegerField;
    datSizesLength: TBCDField;
    datSizesWidth: TBCDField;
    datSizesThickness: TStringField;
    datSizesThisOne: TBooleanField;
    tvSizesThisOne: TcxGridDBColumn;
    Label9: TLabel;
    edtVendor: TcxDBTextEdit;
    edtMatertialType: TcxDBTextEdit;
    edtPatternType: TcxDBTextEdit;
    edtBookMatch: TcxDBTextEdit;
    edtDimension: TcxDBTextEdit;
    tvSKUFinishID: TcxGridDBColumn;
    tvSKUPatternTypeID: TcxGridDBColumn;
    tvSKUBookMatchID: TcxGridDBColumn;
    qryFinishes: TFDQuery;
    dsFinishes: TDataSource;
    qryPatternTypes: TFDQuery;
    dsPatternTypes: TDataSource;
    qryBookMatches: TFDQuery;
    dsBookMatches: TDataSource;
    qryWasteFactor: TFDQuery;
    tvSKUCustom: TcxGridDBColumn;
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
    FProductID, FVendorID, FPatternTypeID, FBookMatchID: integer;
    FUserID: String;
    FWasteFactor: real;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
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
  frmSSCreateSKUs: TfrmSSCreateSKUs;

implementation

{$R *.dfm}

uses udmSSProducts;

procedure TfrmSSCreateSKUs.acCancelExecute(Sender: TObject);
begin
  datSizes.Cancel;
  datSKUs.Cancel;
  if datSizes.ChangeCount > 0 then datSizes.CancelUpdates;
  if datSKUs.ChangeCount > 0 then datSKUs.CancelUpdates;
end;

procedure TfrmSSCreateSKUs.acCreateSKUsExecute(Sender: TObject);
var
  I, FFinishID: Integer;
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  datSKUs.DisableControls;
  for I := 0 to cgFinishes.Properties.Items.Count - 1 do
  begin
    if cgFinishes.States[I] = cbsChecked then
    begin
      datSizes.First;
      while not datSizes.eof do
      begin
        if datSizes.FieldByName('ThisOne').AsBoolean then
        begin
          FFinishID := cgFinishes.Properties.Items[I].Tag;
          if not(datSKUs.Locate('ProductID;VendorID;FinishID;Thickness;Length;Width;PatternTypeID;BookMatchID',
            VarArrayOf(
                  [FProductID,
                   FVendorID,
                   FFinishID,datSizes.FieldByName('Thickness').AsString,
                   datSizes.FieldByName('Length').AsFloat,
                   datSizes.FieldByName('Width').AsFloat,
                   FPatternTypeID,
                   FBookMatchID]),[])) then
          begin
            datSKUs.Insert;
            datSKUs.FieldByName('ProductID').AsInteger := FProductID;
            datSKUs.FieldByName('VendorID').AsInteger := FVendorID;
            datSKUs.FieldByName('FinishID').AsInteger := FFinishID;
            datSKUs.FieldByName('PatternTypeID').AsInteger := FPatternTypeID;
            datSKUs.FieldByName('BookMatchID').AsInteger := FBookMatchID;
            datSKUs.FieldByName('Length').AsFloat := datSizes.FieldByName('Length').AsFloat;
            datSKUs.FieldByName('Width').AsFloat := datSizes.FieldByName('Width').AsFloat;
            datSKUs.FieldByName('Thickness').AsString := datSizes.FieldByName('Thickness').AsString;
            datSKUs.FieldByName('WasteFactor').AsFloat := FWasteFactor;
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

procedure TfrmSSCreateSKUs.acNewExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmSSCreateSKUs.acSaveExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  SaveSKUs;
end;

procedure TfrmSSCreateSKUs.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKUs.Active and (datSKUs.State in [dsEdit, dsInsert]) or (datSKUs.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
//  acCreateSKUs.Enabled := not(acSave.Enabled);
end;

procedure TfrmSSCreateSKUs.SaveSKUs;
var
  iErrors: integer;
begin
  if datSKUs.State in [dsEdit, dsInsert] then datSKUs.Post;
  if datSKUs.ChangeCount > 0 then
  begin
    dmSSProducts.conMPCS.StartTransaction;
    iErrors := datSKUs.ApplyUpdates;
    if iErrors = 0 then
    begin
      datSKUs.CommitUpdates;
      dmSSProducts.conMPCS.Commit;
    end
    else
    dmSSProducts.conMPCS.Rollback;
  end;
end;

procedure TfrmSSCreateSKUs.tvSKUEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if (AItem = tvSKUWasteFactor) or
      (AItem = tvSKUComments) or
       (AItem = tvSKUDiscontinued) or
        (AItem = tvSKUCustom) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmSSCreateSKUs.qryProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  GetSizes(FProductID);
end;

procedure TfrmSSCreateSKUs.datSizesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmSSCreateSKUs.datSKUsBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('WasteFactor').AsFloat = 0 then
    DataSet.FieldByName('WasteFactor').AsFloat := 1.54;
end;

procedure TfrmSSCreateSKUs.datSKUsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmSSCreateSKUs.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmSSCreateSKUs.FormShow(Sender: TObject);
begin
  qryBookMatches.Close;
  qryBookMatches.Open();
  qryPatternTypes.Close;
  qryPatternTypes.Open();
  GetFinishes(FProductID);
  GetProduct(FProductID);
  FWasteFactor := GetWasteFactor(FProductID);
end;

procedure TfrmSSCreateSKUs.GetFinishes(const aProductID: integer);
var
  I: Integer;
begin
  qryFinishes.Close;
  qryFinishes.Open();

  qryProductFinishes.Close;
  qryProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  qryProductFinishes.Open();

  cgFinishes.Properties.Items.Clear;
  while not qryProductFinishes.eof do
  begin
    with cgFinishes.Properties.Items.Add do
    begin
      Tag := qryProductFinishes.FieldByName('FinishID').AsInteger;
      Caption :=  qryProductFinishes.FieldByName('Finish').AsString;
    end;
    qryProductFinishes.Next;
  end;
  cgFinishes.Height := 50 +((cgFinishes.Properties.Items.Count - 1) * 21);
  qryProductFinishes.Close;
end;

procedure TfrmSSCreateSKUs.GetProduct(const aProductID: integer);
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

procedure TfrmSSCreateSKUs.GetSizes(const aProductID: integer);
begin
  datSizes.Close;
  datSizes.ParamByName('ProductID').AsInteger := aProductID;
  datSizes.Open();
end;

procedure TfrmSSCreateSKUs.GetSKUs(const aProductID: integer);
begin
  datSKUs.Close;
  datSKUs.ParamByName('ProductID').AsInteger := aProductID;
  datSKUs.Open();
end;

function TfrmSSCreateSKUs.GetWasteFactor(const aProductID: integer): real;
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
