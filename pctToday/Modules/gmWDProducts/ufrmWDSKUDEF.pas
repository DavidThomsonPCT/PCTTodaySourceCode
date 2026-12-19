unit ufrmWDSKUDEF;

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
  TfrmWDSKUDEF = class(TForm)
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
    Label16: TLabel;
    edtProductName: TcxDBTextEdit;
    edtVendor: TcxDBTextEdit;
    edtMFGProcess: TcxDBTextEdit;
    pnlWDProducts: TJvCaptionPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    mComments: TcxDBMemo;
    edtMinLength: TcxDBCurrencyEdit;
    edtWidth: TcxDBCurrencyEdit;
    edtWasteFactor: TcxDBCurrencyEdit;
    edtDiscontinued: TcxDBDateEdit;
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
    tvCostsEffectiveDate: TcxGridDBColumn;
    tvCostsComments: TcxGridDBColumn;
    tvCostsBoxSize: TcxGridDBColumn;
    Label2: TLabel;
    edtMaxLength: TcxDBCurrencyEdit;
    cbSizing: TcxDBComboBox;
    Label3: TLabel;
    Label1: TLabel;
    edtThickness: TcxDBCurrencyEdit;
    Label4: TLabel;
    edtSpecies: TcxDBTextEdit;
    qryProductFinishes: TFDQuery;
    dsProductFinishes: TDataSource;
    pnlFinishes: TJvCaptionPanel;
    grdFinishes: TcxGrid;
    tvFinishes: TcxGridDBTableView;
    tvFinishesProductID: TcxGridDBColumn;
    tvFinishesFinishID: TcxGridDBColumn;
    tvFinishesFinishAttribute: TcxGridDBColumn;
    lvFinishes: TcxGridLevel;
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
    function SKUExists(const
      aProductID, aVendorID: integer; aSizing: String;
      aMinLength, aMaxLength, aWidth, aWasteFactor: real; aThickness, aComments: string;
      aDiscontinued: TDateTime): boolean;
    { Private declarations }
  public
    { Public declarations }
    property SKUID: integer read FSKUID write FSKUID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmWDSKUDEF: TfrmWDSKUDEF;

implementation

uses udmWDProducts, ufrmWDSKUDiscontinued;

{$R *.dfm}

procedure TfrmWDSKUDEF.acCancelExecute(Sender: TObject);
begin
  datSKU.Cancel;
  datCosts.Cancel;
end;

procedure TfrmWDSKUDEF.acSaveExecute(Sender: TObject);
begin
  if datSKU.State in [dsEdit, dsInsert] then datSKU.Post;
  if datCosts.State in [dsEdit, dsInsert] then datCosts.Post;
end;

procedure TfrmWDSKUDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSKU.Active and (datSKU.State in [dsEdit, dsInsert])) or (datCosts.Active and (datCosts.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWDSKUDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmWDSKUDEF.datCostsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SKUID').AsInteger := FSKUID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmWDSKUDEF.datSKUAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount > 0  then
  begin
    datCosts.Close;
    datCosts.ParamByName('SKUID').AsInteger := FSKUID;
    datCosts.Open();
  end;
end;

procedure TfrmWDSKUDEF.datSKUAfterPost(DataSet: TDataSet);
begin
  FSKUID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmWDSKUDEF.datSKUBeforePost(DataSet: TDataSet);
begin
  if SKUExists(
    DataSet.FieldByName('ProductID').AsInteger,
     DataSet.FieldByName('VendorID').AsInteger,
      DataSet.FieldByName('Sizing').AsString,
       DataSet.FieldByName('MinLength').AsFloat,
        DataSet.FieldByName('MaxLength').AsFloat,
         DataSet.FieldByName('Width').AsFloat,
          DataSet.FieldByName('WasteFactor').AsFloat,
           DataSet.FieldByName('Thickness').AsString,
            DataSet.FieldByName('Comments').AsString,
             DataSet.FieldByName('Discontinued').AsDateTime) then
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

procedure TfrmWDSKUDEF.datSKUNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmWDSKUDEF.edtDiscontinuedEnter(Sender: TObject);
var
  frmWDSKUDiscontinued: TfrmWDSKUDiscontinued;
begin
  if datSKU.State in [dsEdit, dsinsert] then datSKU.Post;
  if datCosts.State in [dsEdit, dsinsert] then datCosts.Post;
  frmWDSKUDiscontinued := TfrmWDSKUDiscontinued.Create(Self);
  try
    frmWDSKUDiscontinued.SKUID := FSKUID;
    frmWDSKUDiscontinued.UserID := FUserID;
    frmWDSKUDiscontinued.ShowModal;
  finally
    frmWDSKUDiscontinued.Release;
    GetSKU(FSKUID);
  end;
end;

procedure TfrmWDSKUDEF.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmWDSKUDEF.FormShow(Sender: TObject);
begin
  GetSKU(FSKUID);
  GetLocations(FSKUID);
end;

procedure TfrmWDSKUDEF.GetLocations(const aSKUID: integer);
begin
  qryLocations.Close;
  qryLocations.ParamByName('SKUID').AsInteger := aSKUID;
  qryLocations.Open();
end;

procedure TfrmWDSKUDEF.GetProduct(const aProductID: integer);
begin
  qryProducts.Close;
  qryProducts.ParamByName('ProductID').AsInteger := aProductID;
  qryProducts.Open;

  qryProductFinishes.Close;
  qryProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  qryProductFinishes.Open();
end;

procedure TfrmWDSKUDEF.GetSKU(const aSKUID: integer);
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

function TfrmWDSKUDEF.SKUExists(const aProductID, aVendorID: integer;
  aSizing: String; aMinLength, AmaxLength, aWidth, aWasteFactor: real;
  aThickness, aComments: string; aDiscontinued: TDateTime): boolean;
begin
  Result := False;
  qrySKUExists.Close;
  qrySKUExists.ParamByName('ProductID').AsInteger := aProductID;
  qrySKUExists.ParamByName('VendorID').AsInteger := aVendorID;
  qrySKUExists.ParamByName('Sizing').AsString := aSizing;
  qrySKUExists.ParamByName('MinLength').AsFloat := aMinLength;
  qrySKUExists.ParamByName('MaxLength').AsFloat := aMaxLength;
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

procedure TfrmWDSKUDEF.tvCostsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvCostsLoggedBy) or (AItem = tvCostsLoggedDate) then AAllow := False;
end;

end.


