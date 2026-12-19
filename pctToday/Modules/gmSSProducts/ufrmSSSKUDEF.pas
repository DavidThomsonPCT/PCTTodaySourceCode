unit ufrmSSSKUDEF;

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
  cxClasses, cxGridCustomView, cxGrid, cxImageComboBox, dxUIAClasses;

type
  TfrmSSSKUDEF = class(TForm)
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
    qryPatternTypes: TFDQuery;
    dsPatternTypes: TDataSource;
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
    tvCostsSlabCost: TcxGridDBColumn;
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
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtProductName: TcxDBTextEdit;
    edtVendor: TcxDBTextEdit;
    edtMaterialType: TcxDBTextEdit;
    edtPatternType: TcxDBTextEdit;
    edtBookMatch: TcxDBTextEdit;
    edtDimension: TcxDBTextEdit;
    pnlSSProducts: TJvCaptionPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label3: TLabel;
    mComments: TcxDBMemo;
    edtLength: TcxDBCurrencyEdit;
    edtWidth: TcxDBCurrencyEdit;
    edtThickness: TcxDBTextEdit;
    edtWasteFactor: TcxDBCurrencyEdit;
    edtDiscontinued: TcxDBDateEdit;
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
    Label1: TLabel;
    cbCustom: TcxDBImageComboBox;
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
    FSKUID, FProductID, FSaveSKUID: integer;
    FUserID: String;
    procedure GetSKU(const aSKUID: integer);
    procedure GetProduct(const aProductID: integer);
    procedure GetLocations(const aSKUID: integer);
    function SKUExists(const
      aProductID, aVendorID, aFinishID, aPatternTypeID, aBookMatchID : integer;
      aLength, aWidth, aWasteFactor: real; aThickness, aComments: string;
      aDiscontinued: TDateTime): boolean;
    { Private declarations }
  public
    { Public declarations }
    property SKUID: integer read FSKUID write FSKUID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSSSKUDEF: TfrmSSSKUDEF;

implementation

uses udmSSProducts, ufrmSSSKUDiscontinued;

{$R *.dfm}

procedure TfrmSSSKUDEF.acCancelExecute(Sender: TObject);
begin
  datSKU.Cancel;
  datCosts.Cancel;
end;

procedure TfrmSSSKUDEF.acSaveExecute(Sender: TObject);
begin
  if datSKU.State in [dsEdit, dsInsert] then datSKU.Post;
  if datCosts.State in [dsEdit, dsInsert] then datCosts.Post;
end;

procedure TfrmSSSKUDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKU.Active and (datSKU.State in [dsEdit, dsInsert])) or (datCosts.Active and (datCosts.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSSSKUDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmSSSKUDEF.datCostsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SKUID').AsInteger := FSKUID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmSSSKUDEF.datSKUAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount > 0  then
  begin
    datCosts.Close;
    datCosts.ParamByName('SKUID').AsInteger := FSKUID;
    datCosts.Open();
  end;
end;

procedure TfrmSSSKUDEF.datSKUAfterPost(DataSet: TDataSet);
begin
  FSKUID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmSSSKUDEF.datSKUBeforePost(DataSet: TDataSet);
begin
  if FSKUID = 0 then
  begin
    if SKUExists(
      DataSet.FieldByName('ProductID').AsInteger,
       DataSet.FieldByName('VendorID').AsInteger,
        DataSet.FieldByName('FinishID').AsInteger,
         DataSet.FieldByName('PatternTypeID').AsInteger,
          DataSet.FieldByName('BookMatchID').AsInteger,
           DataSet.FieldByName('Length').AsFloat,
            DataSet.FieldByName('Width').AsFloat,
             DataSet.FieldByName('WasteFactor').AsFloat,
              DataSet.FieldByName('Thickness').AsString,
               DataSet.FieldByName('Comments').AsString,
                DataSet.FieldByName('Discontinued').AsDateTime) then
    begin
      MessageDlg('SKU already Exists.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if DataSet.FieldByName('WasteFactor').AsFloat = 0 then
  begin
    DataSet.FieldByName('WasteFactor').AsFloat := 1.54;
  end;
end;

procedure TfrmSSSKUDEF.datSKUNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmSSSKUDEF.edtDiscontinuedEnter(Sender: TObject);
var
  frmSSSKUDiscontinued: TfrmSSSKUDiscontinued;
begin
  if datSKU.State in [dsEdit, dsinsert] then datSKU.Post;
  if datCosts.State in [dsEdit, dsinsert] then datCosts.Post;
  frmSSSKUDiscontinued := TfrmSSSKUDiscontinued.Create(Self);
  try
    frmSSSKUDiscontinued.SKUID := FSKUID;
    frmSSSKUDiscontinued.UserID := FUserID;
    frmSSSKUDiscontinued.ShowModal;
  finally
    frmSSSKUDiscontinued.Release;
    GetSKU(FSKUID);
  end;
end;

procedure TfrmSSSKUDEF.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmSSSKUDEF.FormShow(Sender: TObject);
begin
  GetSKU(FSKUID);
  GetLocations(FSKUID);
  qryFinishes.Close;
  qryFinishes.ParamByName('ProductID').AsInteger := FProductID;
  qryFinishes.Open();

  qryPatternTypes.Close;
  qryPatternTypes.Open();
end;

procedure TfrmSSSKUDEF.GetLocations(const aSKUID: integer);
begin
  qryLocations.Close;
  qryLocations.ParamByName('SKUID').AsInteger := aSKUID;
  qryLocations.Open();
end;

procedure TfrmSSSKUDEF.GetProduct(const aProductID: integer);
begin
  qryProducts.Close;
  qryProducts.ParamByName('ProductID').Value := aProductID;
  qryProducts.Open;
end;

procedure TfrmSSSKUDEF.GetSKU(const aSKUID: integer);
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

function TfrmSSSKUDEF.SKUExists(const aProductID, aVendorID, aFinishID,
  aPatternTypeID, aBookMatchID: integer; aLength, aWidth, aWasteFactor: real;
  aThickness, aComments: string; aDiscontinued: TDateTime): boolean;
begin
  Result := False;
  qrySKUExists.Close;
  qrySKUExists.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUExists.ParamByName('VendorID').AsInteger := aVendorID;
  qrySKUExists.ParamByName('FinishID').AsInteger := aFinishID;
  qrySKUExists.ParamByName('PatternTypeID').AsInteger := aPatternTypeID;
  qrySKUExists.ParamByName('BookMatchID').AsInteger := aBookMatchID;
  qrySKUExists.ParamByName('Length').AsFloat := aLength;
  qrySKUExists.ParamByName('Width').AsFloat := aWidth;
  qrySKUExists.ParamByName('WasteFactor').AsFloat := aWasteFactor;
  qrySKUExists.ParamByName('Thickness').AsString := aThickness;
  qrySKUExists.ParamByName('Comments').AsString := aComments;
  if not(qrySKUExists.ParamByName('Discontinued').IsNull) then
    qrySKUExists.ParamByName('Discontinued').AsDateTime := aDiscontinued;

  qrySKUExists.Open();
  Result :=
    (qrySKUExists.RecordCount > 0) and (qrySKUExists.FieldByName('SKUCount').AsInteger > 0);
  qrySKUExists.Close;
end;

procedure TfrmSSSKUDEF.tvCostsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvCostsLoggedBy) or (AItem = tvCostsLoggedDate) then AAllow := False;
end;

end.


