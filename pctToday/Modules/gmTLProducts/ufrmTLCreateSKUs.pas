unit ufrmTLCreateSKUs;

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
  TfrmTLCreateSKUs = class(TForm)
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
    tvSKUWallOnly: TcxGridDBColumn;
    tvSKUComments: TcxGridDBColumn;
    tvSKULength: TcxGridDBColumn;
    tvSKUWidth: TcxGridDBColumn;
    tvSKUThickness: TcxGridDBColumn;
    tvSKUWasteFactor: TcxGridDBColumn;
    tvSKUDiscontinued: TcxGridDBColumn;
    acCreateSKUs: TAction;
    datSizesThisOne: TBooleanField;
    tvSizesThisOne: TcxGridDBColumn;
    edtVendor: TcxDBTextEdit;
    edtMatertialType: TcxDBTextEdit;
    edtWallOnly: TcxDBTextEdit;
    tvSKUFinishID: TcxGridDBColumn;
    tvSKUWallOnlyID: TcxGridDBColumn;
    qryFinishes: TFDQuery;
    dsFinishes: TDataSource;
    qryWallOnlyes: TFDQuery;
    dsWallOnlyes: TDataSource;
    qryWasteFactor: TFDQuery;
    qryProductColors: TFDQuery;
    pnlColors: TJvCaptionPanel;
    tvSKUColorID: TcxGridDBColumn;
    qryColors: TFDQuery;
    dsColors: TDataSource;
    qryShapes: TFDQuery;
    dsShapes: TDataSource;
    tvSizesShapeID: TcxGridDBColumn;
    tvSKUShapeID: TcxGridDBColumn;
    tvSizesMosaic: TcxGridDBColumn;
    tvSKUMosaic: TcxGridDBColumn;
    tvSizesShapeDescription: TcxGridDBColumn;
    tvSKUShapeDescription: TcxGridDBColumn;
    qryShapeAbnormal: TFDQuery;
    datSizesID: TFDAutoIncField;
    datSizesProductID: TIntegerField;
    datSizesThickness: TStringField;
    datSizesShapeID: TIntegerField;
    datSizesMosaic: TStringField;
    datSizesShapeDescription: TStringField;
    tvSizesLength: TcxGridDBColumn;
    tvSizesWidth: TcxGridDBColumn;
    datSizesLength: TCurrencyField;
    datSizesWidth: TCurrencyField;
    ScrollBox1: TScrollBox;
    cgColors: TcxCheckGroup;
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
    procedure datSizesBeforePost(DataSet: TDataSet);
  private
    FProductID, FVendorID, FWallOnlyID: integer;
    FUserID: String;
    FWasteFactor: real;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
    procedure GetColors(const aProductID: integer);
    procedure GetSKUs(const aProductID: integer);
    procedure SaveSKUs;
    function GetWasteFactor(const aProductID: integer): real;
    function ShapeAbnormal(const aShapeID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTLCreateSKUs: TfrmTLCreateSKUs;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmTLCreateSKUs.acCancelExecute(Sender: TObject);
begin
  datSizes.Cancel;
  datSKUs.Cancel;
  if datSizes.ChangeCount > 0 then datSizes.CancelUpdates;
  if datSKUs.ChangeCount > 0 then datSKUs.CancelUpdates;
end;

procedure TfrmTLCreateSKUs.acCreateSKUsExecute(Sender: TObject);
var
  I, J, FColorID, FFinishID: Integer;
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;

  if FWasteFactor = 0 then
  begin
    MessageDlg('Waste Factor cannot be 0.', mtError, [mbOK], 0);
    Exit;
  end;
  datSKUs.DisableControls;

  for I := 0 to cgColors.Properties.Items.Count - 1 do
  begin
    if cgColors.States[I] = cbsChecked then
    begin
      FColorID := cgColors.Properties.Items[I].Tag;
      for J := 0 to cgFinishes.Properties.Items.Count - 1 do
      begin
        if cgFinishes.States[J] = cbsChecked then
        begin
          datSizes.First;
          while not datSizes.eof do
          begin
            if datSizes.FieldByName('ThisOne').AsBoolean then
            begin
              FFinishID := cgFinishes.Properties.Items[J].Tag;
              if not(datSKUs.Locate('ProductID;ColorID;FinishID;ShapeID;Length;Width;ShapeDescription;',
                VarArrayOf(
                      [FProductID,
                       FColorID,
                       FFinishID,
                       datSizes.FieldByName('ShapeID').AsInteger,
                       datSizes.FieldByName('Length').AsFloat,
                       datSizes.FieldByName('Width').AsFloat,
                       datSizes.FieldByName('ShapeDescription').AsString]),[])) then
              begin
                datSKUs.Insert;
                datSKUs.FieldByName('ProductID').AsInteger := FProductID;
                datSKUs.FieldByName('VendorID').AsInteger := FVendorID;
                datSKUs.FieldByName('ColorID').AsInteger := FColorID;
                datSKUs.FieldByName('FinishID').AsInteger := FFinishID;
                datSKUs.FieldByName('WallOnlyID').AsInteger := FWallOnlyID;
                datSKUs.FieldByName('Length').AsFloat := datSizes.FieldByName('Length').AsFloat;
                datSKUs.FieldByName('Width').AsFloat := datSizes.FieldByName('Width').AsFloat;
                datSKUs.FieldByName('Thickness').AsString := datSizes.FieldByName('Thickness').AsString;
                datSKUs.FieldByName('Mosaic').AsString := datSizes.FieldByName('Mosaic').AsString;
                datSKUs.FieldByName('ShapeID').AsInteger := datSizes.FieldByName('ShapeID').AsInteger;
                datSKUs.FieldByName('ShapeDescription').AsString := datSizes.FieldByName('ShapeDescription').AsString;
                datSKUs.FieldByName('WasteFactor').AsFloat := FWasteFactor;
                datSKUs.FieldByName('LoggedBy').AsString := FUserID;
                datSKUs.FieldByName('LoggedDate').AsDateTime := Now;
                datSKUs.Post;
              end;
            end;
            datSizes.Next;
          end;
        end;
      end;
    end;
  end;
  datSKUS.First;
  datSKUs.EnableControls;
end;

procedure TfrmTLCreateSKUs.acNewExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  FProductID := 0;
  GetProduct(FProductID);
end;

procedure TfrmTLCreateSKUs.acSaveExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  SaveSKUs;
end;

procedure TfrmTLCreateSKUs.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKUs.Active and (datSKUs.State in [dsEdit, dsInsert]) or (datSKUs.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
//  acCreateSKUs.Enabled := not(acSave.Enabled);
end;

procedure TfrmTLCreateSKUs.SaveSKUs;
var
  iErrors: integer;
begin
  if datSKUs.State in [dsEdit, dsInsert] then datSKUs.Post;
  if datSKUs.ChangeCount > 0 then
  begin
    dmTLProducts.conMPCS.StartTransaction;
    iErrors := datSKUs.ApplyUpdates;
    if iErrors = 0 then
    begin
      datSKUs.CommitUpdates;
      dmTLProducts.conMPCS.Commit;
    end
    else
    dmTLProducts.conMPCS.Rollback;
  end;
end;

function TfrmTLCreateSKUs.ShapeAbnormal(const aShapeID: integer): boolean;
begin
  Result := False;
  qryShapeAbnormal.Close;
  qryShapeAbnormal.ParamByName('ShapeID').AsInteger := aShapeID;
  qryShapeAbnormal.Open();
  if qryShapeAbnormal.RecordCount = 1 then
  begin
    Result := qryShapeAbnormal.FieldByName('ShapeAbnormal').AsBoolean;
  end;
  qryShapeAbnormal.Close;
end;

procedure TfrmTLCreateSKUs.tvSKUEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if (AItem = tvSKUWasteFactor) or
      (AItem = tvSKUComments) or
       (AItem = tvSKUDiscontinued) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmTLCreateSKUs.qryProductAfterPost(DataSet: TDataSet);
begin
  FProductID := DataSet.FieldByName('ID').AsInteger;
  GetSizes(FProductID);
end;

procedure TfrmTLCreateSKUs.datSizesBeforePost(DataSet: TDataSet);
begin
  if ShapeAbnormal(DataSet.FieldByName('ShapeID').AsInteger) then
  begin
    if Length(DataSet.FieldByName('ShapeDescription').AsString) = 0 then
    begin
      MessageDlg('Shape Description is Required.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmTLCreateSKUs.datSizesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmTLCreateSKUs.datSKUsBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('WasteFactor').AsFloat = 0 then
  begin
    MessageDlg('Waste Factor cannot be 0.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTLCreateSKUs.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmTLCreateSKUs.FormShow(Sender: TObject);
begin
  qryWallOnlyes.Close;
  qryWallOnlyes.Open();
  GetFinishes(FProductID);
  GetColors(FProductID);
  GetProduct(FProductID);
  FWasteFactor := GetWasteFactor(FProductID);
end;

procedure TfrmTLCreateSKUs.GetFinishes(const aProductID: integer);
begin
  qryFinishes.Close;
  qryFinishes.Open();

  qryColors.Close;
  qryColors.Open();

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

procedure TfrmTLCreateSKUs.GetProduct(const aProductID: integer);
begin
  qryProduct.Close;
  qryProduct.ParamByName('ProductID').AsInteger := aProductID;
  qryProduct.Open();
  FVendorID := qryProduct.FieldByName('VendorID').AsInteger;

  datSizes.Close;
  if qryProduct.RecordCount = 1 then GetSizes(aProductID);

  datSKUs.Close;
  if qryProduct.RecordCount = 1 then GetSKUs(aProductID);

  FWallOnlyID := qryProduct.FieldByName('WallOnlyID').AsInteger;
end;

procedure TfrmTLCreateSKUs.GetColors(const aProductID: integer);
begin
  qryColors.Close;
  qryColors.Open();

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

procedure TfrmTLCreateSKUs.GetSizes(const aProductID: integer);
begin
  datSizes.Close;
  datSizes.ParamByName('ProductID').AsInteger := aProductID;
  datSizes.Open();

  qryShapes.Close;
  qryShapes.Open();
end;

procedure TfrmTLCreateSKUs.GetSKUs(const aProductID: integer);
begin
  datSKUs.Close;
  datSKUs.ParamByName('ProductID').AsInteger := aProductID;
  datSKUs.Open();
end;

function TfrmTLCreateSKUs.GetWasteFactor(const aProductID: integer): real;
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
