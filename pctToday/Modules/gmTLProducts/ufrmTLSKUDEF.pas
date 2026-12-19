unit ufrmTLSKUDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, cxDBLabel, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxCurrencyEdit, cxSpinEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxUIAClasses;

type
  TfrmTLSKUDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsSKU: TDataSource;
    ToolButton1: TToolButton;
    datSKU: TFDQuery;
    qryProducts: TFDQuery;
    dsProducts: TDataSource;
    qryFinishes: TFDQuery;
    dsFinishes: TDataSource;
    datCosts: TFDQuery;
    dsCosts: TDataSource;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    pnlRight: TPanel;
    pnlSKUCost: TJvCaptionPanel;
    grdCosts: TcxGrid;
    tvCosts: TcxGridDBTableView;
    tvCostsID: TcxGridDBColumn;
    tvCostsSKUID: TcxGridDBColumn;
    tvCostsSQFTCost: TcxGridDBColumn;
    tvCostsExpireDate: TcxGridDBColumn;
    tvCostsLoggedBy: TcxGridDBColumn;
    tvCostsLoggedDate: TcxGridDBColumn;
    lvCosts: TcxGridLevel;
    pnlMain: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    edtProductName: TcxDBTextEdit;
    edtVendor: TcxDBTextEdit;
    edtMaterialType: TcxDBTextEdit;
    edtWallOnly: TcxDBTextEdit;
    pnlTLProducts: TJvCaptionPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label3: TLabel;
    mComments: TcxDBMemo;
    edtLength: TcxDBCurrencyEdit;
    edtWidth: TcxDBCurrencyEdit;
    edtWasteFactor: TcxDBCurrencyEdit;
    cbFinishID: TcxDBLookupComboBox;
    pnlLocation: TJvCaptionPanel;
    grdLocations: TcxGrid;
    tvLocations: TcxGridDBTableView;
    tvLocationsID: TcxGridDBColumn;
    tvLocationsRoom: TcxGridDBColumn;
    tvLocationsWall: TcxGridDBColumn;
    tvLocationsSection: TcxGridDBColumn;
    tvLocationsDesignation: TcxGridDBColumn;
    tvLocationsSlot: TcxGridDBColumn;
    lvLocations: TcxGridLevel;
    qrySKUExists: TFDQuery;
    Splitter1: TSplitter;
    tvCostsEffectiveDate: TcxGridDBColumn;
    tvCostsComments: TcxGridDBColumn;
    tvCostsBoxSize: TcxGridDBColumn;
    cbShapeID: TcxDBLookupComboBox;
    Label1: TLabel;
    qryShapes: TFDQuery;
    dsShapes: TDataSource;
    qryColors: TFDQuery;
    dsColors: TDataSource;
    Label2: TLabel;
    cbColorID: TcxDBLookupComboBox;
    Label4: TLabel;
    cbMosaic: TcxDBComboBox;
    Label5: TLabel;
    edtShapeDescription: TcxDBTextEdit;
    Label11: TLabel;
    edtDiscontinued: TcxDBDateEdit;
    qryShapeAbnormal: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datBeforePost(DataSet: TDataSet);
    procedure datCostsNewRecord(DataSet: TDataSet);
    procedure datSKUAfterOpen(DataSet: TDataSet);
    procedure datSKUAfterPost(DataSet: TDataSet);
    procedure tvCostsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datSKUNewRecord(DataSet: TDataSet);
    procedure datSKUBeforePost(DataSet: TDataSet);
    procedure edtDiscontinuedEnter(Sender: TObject);
  private
    FSKUID, FProductID: integer;
    FUserID: String;
    procedure GetSKU(const aSKUID: integer);
    procedure GetProduct(const aProductID: integer);
    procedure GetLocations(const aSKUID: integer);
    function SKUExists(const aProductID, aShapeID, aColorID, aFinishID : integer;
      aLength, aWidth : real; aShapeDescription, aMosaic, aComments: string): boolean;
    function ShapeAbnormal(const aShapeID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property SKUID: integer read FSKUID write FSKUID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTLSKUDEF: TfrmTLSKUDEF;

implementation

uses udmTLProducts, ufrmTLSKUDiscontinued;

{$R *.dfm}

procedure TfrmTLSKUDEF.acCancelExecute(Sender: TObject);
begin
  datSKU.Cancel;
  datCosts.Cancel;
end;

procedure TfrmTLSKUDEF.acSaveExecute(Sender: TObject);
begin
  if datSKU.State in [dsEdit, dsInsert] then datSKU.Post;
  if datCosts.State in [dsEdit, dsInsert] then datCosts.Post;
end;

procedure TfrmTLSKUDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKU.Active and (datSKU.State in [dsEdit, dsInsert])) or (datCosts.Active and (datCosts.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTLSKUDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmTLSKUDEF.datCostsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SKUID').AsInteger := FSKUID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmTLSKUDEF.datSKUAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount > 0  then
  begin
    datCosts.Close;
    datCosts.ParamByName('SKUID').AsInteger := FSKUID;
    datCosts.Open();
  end;
end;

procedure TfrmTLSKUDEF.datSKUAfterPost(DataSet: TDataSet);
begin
  FSKUID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmTLSKUDEF.datSKUBeforePost(DataSet: TDataSet);
begin
  if ShapeAbnormal(DataSet.FieldByName('ShapeID').AsInteger) then
  begin
    if Length(DataSet.FieldByName('ShapeDescription').AsString) = 0 then
    begin
      MessageDlg('Shape Description is Required.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if SKUExists(
    DataSet.FieldByName('ProductID').AsInteger,
     DataSet.FieldByName('ShapeID').AsInteger,
      DataSet.FieldByName('ColorID').AsInteger,
       DataSet.FieldByName('FinishID').AsInteger,
        DataSet.FieldByName('Length').AsFloat,
         DataSet.FieldByName('Width').AsFloat,
          DataSet.FieldByName('ShapeDescription').AsString,
           DataSet.FieldByName('Mosaic').AsString,
            DataSet.FieldByName('Comments').AsString) then
  begin
    MessageDlg('SKU already Exists.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('WasteFactor').AsFloat = 0 then
  begin
    MessageDlg('Waste Factor cannot be 0.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTLSKUDEF.datSKUNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmTLSKUDEF.edtDiscontinuedEnter(Sender: TObject);
var
  frmTLSKUDiscontinued: TfrmTLSKUDiscontinued;
begin
  if datSKU.State in [dsEdit, dsinsert] then datSKU.Post;
  if datCosts.State in [dsEdit, dsinsert] then datCosts.Post;
  frmTLSKUDiscontinued := TfrmTLSKUDiscontinued.Create(Self);
  try
    frmTLSKUDiscontinued.SKUID := FSKUID;
    frmTLSKUDiscontinued.UserID := FUserID;
    frmTLSKUDiscontinued.ShowModal;
  finally
    frmTLSKUDiscontinued.Release;
    GetSKU(FSKUID);
  end;
end;

procedure TfrmTLSKUDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datSKU.State in [dsEdit, dsinsert]) or (datCosts.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datSKU.Post;
      datCosts.Post;
    end
    else
    begin
      datSKU.Cancel;
      datCosts.Cancel;
    end;
  end;
end;

procedure TfrmTLSKUDEF.FormShow(Sender: TObject);
begin
  GetSKU(FSKUID);
  GetLocations(FSKUID);

  qryShapes.Close;
  qryShapes.Open();

  qryColors.Close;
  qryColors.Open();

  qryFinishes.Close;
  qryFinishes.ParamByName('ProductID').AsInteger := FProductID;
  qryFinishes.Open();
  ToolBar1.SetFocus;
end;

procedure TfrmTLSKUDEF.GetLocations(const aSKUID: integer);
begin
  qryLocations.Close;
  qryLocations.ParamByName('SKUID').AsInteger := aSKUID;
  qryLocations.Open();
end;

procedure TfrmTLSKUDEF.GetProduct(const aProductID: integer);
begin
  qryProducts.Close;
  qryProducts.ParamByName('ProductID').Value := aProductID;
  qryProducts.Open;
end;

procedure TfrmTLSKUDEF.GetSKU(const aSKUID: integer);
begin
  FProductID := 0;

  datSKU.Close;
  datSKU.ParamByName('SKUID').Value := aSKUID;
  datSKU.Open;
  if datSKU.RecordCount = 1 then
  begin
    FProductID := datSKU.FieldByName('ProductID').AsInteger;
    GetProduct(FProductID);
  end;
end;

function TfrmTLSKUDEF.ShapeAbnormal(const aShapeID: integer): boolean;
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

function TfrmTLSKUDEF.SKUExists(const aProductID, aShapeID, aColorID,
  aFinishID: integer; aLength, aWidth: real;
  aShapeDescription, aMosaic, aComments: string): boolean;
begin
  Result := False;
  qrySKUExists.Close;
  qrySKUExists.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUExists.ParamByName('ShapeID').AsInteger := aShapeID;
  qrySKUExists.ParamByName('ColorID').AsInteger := aColorID;
  qrySKUExists.ParamByName('FinishID').AsInteger := aFinishID;
  qrySKUExists.ParamByName('Length').AsFloat := aLength;
  qrySKUExists.ParamByName('Width').AsFloat := aWidth;
  qrySKUExists.ParamByName('ShapeDescription').AsString := aShapeDescription;
  qrySKUExists.ParamByName('Mosaic').AsString := aMosaic;
  qrySKUExists.ParamByName('Comments').AsString := aComments;
  qrySKUExists.Open();
  Result :=
    (qrySKUExists.RecordCount > 0) and (qrySKUExists.FieldByName('SKUCount').AsInteger > 0);
  qrySKUExists.Close;
end;

procedure TfrmTLSKUDEF.tvCostsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvCostsLoggedBy) or (AItem = tvCostsLoggedDate) then AAllow := False;
end;

end.


