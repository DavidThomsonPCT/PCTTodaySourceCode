unit ufrmCityEditor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, ExtCtrls, cxGraphics,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLookAndFeelPainters,
  StdCtrls, cxButtons, cxLabel, dxSkinsCore, DB, ADODB, cxLookAndFeels,
  Vcl.AppEvnts, Vcl.ToolWin, System.Actions, Vcl.ActnList, cxMemo, cxDBEdit,
  cxCurrencyEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses;

type
  TfrmCityEditor = class(TForm)
    dsCities: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    acNew: TAction;
    ToolButton2: TToolButton;
    pnlCity: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtCity: TcxDBTextEdit;
    edtCounty: TcxDBTextEdit;
    edtSubRegion: TcxDBTextEdit;
    edtPDSRegion: TcxDBCurrencyEdit;
    edtMilesFromShop: TcxDBCurrencyEdit;
    edtDeliveryRegion: TcxDBCurrencyEdit;
    mNotes: TcxDBMemo;
    qryCityFound: TFDQuery;
    datCities: TFDQuery;
    cbRegion: TcxDBComboBox;
    qrySalesTerritories: TFDQuery;
    dsSalesTerritories: TDataSource;
    Label9: TLabel;
    cbSalesTerritories: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    function DuplicateCity(const aCity: string): boolean;
    procedure datCitiesBeforePost(DataSet: TDataSet);
  private
    FCity: String;
    { Private declarations }
  public
    { Public declarations }
    property City: String read FCity write FCity;
  end;

var
  frmCityEditor: TfrmCityEditor;

implementation

uses ufrmAbout, uHandleQuotes, udmCities, uImportFilters;

{$R *.dfm}

{ TfrmCityEditor }


procedure TfrmCityEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCities.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datCities.Post;
    end;
  end;
end;

procedure TfrmCityEditor.FormShow(Sender: TObject);
begin
  qrySalesTerritories.Close;
  qrySalesTerritories.Open();

  datCities.Close;
  datCities.ParamByName('City').AsString := FCity;
  datCities.Open;
end;

procedure TfrmCityEditor.acCancelExecute(Sender: TObject);
begin
  datCities.Cancel;
end;

procedure TfrmCityEditor.acNewExecute(Sender: TObject);
begin
  if datCities.State in [dsEdit, dsInsert] then datCities.Post;
  edtCity.SetFocus;
end;

procedure TfrmCityEditor.acSaveExecute(Sender: TObject);
begin
  if datCities.State in [dsEdit, dsInsert] then datCities.Post;
end;

procedure TfrmCityEditor.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datCities.Active and (datCities.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCityEditor.datCitiesBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State in [dsInsert]) and (DuplicateCity(DataSet.FieldByName('City').AsString)) then
  begin
    MessageDlg('City already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

function TfrmCityEditor.DuplicateCity(const aCity: string): boolean;
begin
  Result := False;
  qryCityFound.Close;
  qryCityFound.ParamByName('City').AsString := aCity;
  qryCityFound.Open;
  if qryCityFound.RecordCount = 1 then
  begin
    Result := qryCityFound.FieldByName('CityFound').AsInteger > 0;
  end;
  qryCityFound.Close;
end;

end.
