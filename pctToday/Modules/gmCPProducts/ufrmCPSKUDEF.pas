unit ufrmCPSKUDEF;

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
  TfrmCPSKUDEF = class(TForm)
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
    qryShapes: TFDQuery;
    dsShapes: TDataSource;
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
    edtProductName: TcxDBTextEdit;
    edtVendor: TcxDBTextEdit;
    edtMaterialType: TcxDBTextEdit;
    edtShape: TcxDBTextEdit;
    edtConstructionType: TcxDBTextEdit;
    pnlCPProducts: TJvCaptionPanel;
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
    edtWasteFactor: TcxDBCurrencyEdit;
    edtDiscontinued: TcxDBDateEdit;
    cbColorID: TcxDBLookupComboBox;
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
    cbShapeID: TcxDBLookupComboBox;
    qrySKUProductColors: TFDQuery;
    dsSKUProductColors: TDataSource;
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
      aProductID, aVendorID, aFinishID, aShapeID, aConstructionTypeID : integer;
      aLength, aWidth, aWasteFactor: real; aThickness, aComments: string;
      aDiscontinued: TDateTime): boolean;
    { Private declarations }
  public
    { Public declarations }
    property SKUID: integer read FSKUID write FSKUID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCPSKUDEF: TfrmCPSKUDEF;

implementation

uses udmCPProducts, ufrmCPSKUDiscontinued;

{$R *.dfm}

procedure TfrmCPSKUDEF.acCancelExecute(Sender: TObject);
begin
  datSKU.Cancel;
  datCosts.Cancel;
end;

procedure TfrmCPSKUDEF.acSaveExecute(Sender: TObject);
begin
  if datSKU.State in [dsEdit, dsInsert] then datSKU.Post;
  if datCosts.State in [dsEdit, dsInsert] then datCosts.Post;
end;

procedure TfrmCPSKUDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKU.Active and (datSKU.State in [dsEdit, dsInsert])) or (datCosts.Active and (datCosts.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCPSKUDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmCPSKUDEF.datCostsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SKUID').AsInteger := FSKUID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCPSKUDEF.datSKUAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount > 0  then
  begin
    datCosts.Close;
    datCosts.ParamByName('SKUID').AsInteger := FSKUID;
    datCosts.Open();
  end;
end;

procedure TfrmCPSKUDEF.datSKUAfterPost(DataSet: TDataSet);
begin
  FSKUID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmCPSKUDEF.datSKUBeforePost(DataSet: TDataSet);
begin
  if FSKUID = 0 then
  begin
    if SKUExists(
      DataSet.FieldByName('ProductID').AsInteger,
       DataSet.FieldByName('VendorID').AsInteger,
        DataSet.FieldByName('FinishID').AsInteger,
         DataSet.FieldByName('ShapeID').AsInteger,
          DataSet.FieldByName('ConstructionTypeID').AsInteger,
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
    MessageDlg('SKU must have a Waste Factor.', mtError, [mbYes], 0);
    Abort;
  end;
end;

procedure TfrmCPSKUDEF.datSKUNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCPSKUDEF.edtDiscontinuedEnter(Sender: TObject);
var
  frmCPSKUDiscontinued: TfrmCPSKUDiscontinued;
begin
  if datSKU.State in [dsEdit, dsinsert] then datSKU.Post;
  if datCosts.State in [dsEdit, dsinsert] then datCosts.Post;
  frmCPSKUDiscontinued := TfrmCPSKUDiscontinued.Create(Self);
  try
    frmCPSKUDiscontinued.SKUID := FSKUID;
    frmCPSKUDiscontinued.UserID := FUserID;
    frmCPSKUDiscontinued.ShowModal;
  finally
    frmCPSKUDiscontinued.Release;
    GetSKU(FSKUID);
  end;
end;

procedure TfrmCPSKUDEF.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmCPSKUDEF.FormShow(Sender: TObject);
begin
  GetSKU(FSKUID);
  GetLocations(FSKUID);

  qryShapes.Close;
  qryShapes.Open();

  qrySKUProductColors.Close;
  qrySKUProductColors.ParamByName('ProductID').AsInteger := FProductID;
  qrySKUProductColors.Open();
end;

procedure TfrmCPSKUDEF.GetLocations(const aSKUID: integer);
begin
  qryLocations.Close;
  qryLocations.ParamByName('SKUID').AsInteger := aSKUID;
  qryLocations.Open();
end;

procedure TfrmCPSKUDEF.GetProduct(const aProductID: integer);
begin
  qryProducts.Close;
  qryProducts.ParamByName('ProductID').Value := aProductID;
  qryProducts.Open;
end;

procedure TfrmCPSKUDEF.GetSKU(const aSKUID: integer);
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

function TfrmCPSKUDEF.SKUExists(const aProductID, aVendorID, aFinishID,
  aShapeID, aConstructionTypeID: integer; aLength, aWidth, aWasteFactor: real;
  aThickness, aComments: string; aDiscontinued: TDateTime): boolean;
begin
  Result := False;
  qrySKUExists.Close;
  qrySKUExists.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUExists.ParamByName('VendorID').AsInteger := aVendorID;
  qrySKUExists.ParamByName('FinishID').AsInteger := aFinishID;
  qrySKUExists.ParamByName('ShapeID').AsInteger := aShapeID;
  qrySKUExists.ParamByName('ConstructionTypeID').AsInteger := aConstructionTypeID;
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

procedure TfrmCPSKUDEF.tvCostsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvCostsLoggedBy) or (AItem = tvCostsLoggedDate) then AAllow := False;
end;

end.


