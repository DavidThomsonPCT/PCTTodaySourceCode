unit ufrmCalDoorProfilesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.DBCtrls, cxCurrencyEdit,
  cxDBEdit, cxTextEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxImage,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.UITypes, cxStyles, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid;

type
  TfrmCalDoorProfilesDEF = class(TForm)
    alDB: TActionList;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    pnlTop: TPanel;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    dsDoorProfile: TDataSource;
    datDoorProfile: TFDQuery;
    JvCaptionPanel1: TJvCaptionPanel;
    Label3: TLabel;
    edtDoorName: TcxDBTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edtGSeriesDoorNumber: TcxDBTextEdit;
    Label14: TLabel;
    edtDrawerStyle: TcxDBTextEdit;
    Label15: TLabel;
    edtMinimumDoorSizeWH: TcxDBTextEdit;
    Label16: TLabel;
    edtMinimumSolidDrawerFrontSizeWH: TcxDBTextEdit;
    Label17: TLabel;
    edtMinimumDB1RoutedDrawerFrontSizeWH: TcxDBTextEdit;
    Label18: TLabel;
    edtMinimumDB3RoutedDrawerFrontSizeWH: TcxDBTextEdit;
    Label19: TLabel;
    edtMinimum5PieceDrawerFrontSizeWH: TcxDBTextEdit;
    Label23: TLabel;
    cxDBImage1: TcxDBImage;
    qryAlreadyExists: TFDQuery;
    btnNew: TToolButton;
    cbConstructionID: TcxDBLookupComboBox;
    Label1: TLabel;
    qryConstructions: TFDQuery;
    dsConstructions: TDataSource;
    Label2: TLabel;
    cbPanelID: TcxDBLookupComboBox;
    qryPanels: TFDQuery;
    dsPanels: TDataSource;
    Label20: TLabel;
    cbPanelDetailID: TcxDBLookupComboBox;
    qryPanelDetails: TFDQuery;
    dsPanelDetails: TDataSource;
    cbStyleSizeID: TcxDBLookupComboBox;
    qryStyleSizes: TFDQuery;
    dsStyleSizes: TDataSource;
    Label7: TLabel;
    cbAppliedMoldingID: TcxDBLookupComboBox;
    qryAppliedMoldings: TFDQuery;
    dsAppliedMoldings: TDataSource;
    cbInsideEdgeID: TcxDBLookupComboBox;
    qryInsideEdges: TFDQuery;
    dsInsideEdges: TDataSource;
    qryOutsideEdges: TFDQuery;
    dsOutsideEdges: TDataSource;
    cbOutsideEdgeID: TcxDBLookupComboBox;
    cbStandardOverlayOutsideEdgeID: TcxDBLookupComboBox;
    cbFullOverlayFramelessOutsideEdgeID: TcxDBLookupComboBox;
    cbInsetOutsideEdgeID: TcxDBLookupComboBox;
    cbBeadedInsetOutsideEdgeID: TcxDBLookupComboBox;
    datPrices: TFDQuery;
    dsPrices: TDataSource;
    qryWoodTypes: TFDQuery;
    dsWoodTypes: TDataSource;
    tvPrices: TcxGridDBTableView;
    lvPrices: TcxGridLevel;
    grdPrices: TcxGrid;
    tvPricesProfileID: TcxGridDBColumn;
    tvPricesWoodTypeID: TcxGridDBColumn;
    tvPricesPrice: TcxGridDBColumn;
    Panel1: TPanel;
    Label8: TLabel;
    cbRailSizeID: TcxDBLookupComboBox;
    qryRailSizes: TFDQuery;
    dsRailSizes: TDataSource;
    Label21: TLabel;
    edtDoorNumber: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure datPricesNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datDoorProfileAfterOpen(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: string;
    procedure GetPricing(const aID: integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmCalDoorProfilesDEF: TfrmCalDoorProfilesDEF;

implementation

{$R *.dfm}

uses udmCalDoorProfiles;

procedure TfrmCalDoorProfilesDEF.acCancelExecute(Sender: TObject);
begin
  datDoorProfile.Cancel;
  datPrices.Cancel;
end;

procedure TfrmCalDoorProfilesDEF.acNewExecute(Sender: TObject);
begin
  if datDoorProfile.State in dsEditModes then datDoorProfile.Post;
  if datPrices.State in dsEditModes then datPrices.Post;
  datDoorProfile.Insert;
end;

procedure TfrmCalDoorProfilesDEF.acSaveExecute(Sender: TObject);
begin
  if datDoorProfile.State in dsEditModes then datDoorProfile.Post;
  if datPrices.State in dsEditModes then datPrices.Post;
end;

procedure TfrmCalDoorProfilesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datDoorProfile.Active and (datDoorProfile.State in dsEditModes)) or
      (datPrices.Active and (datPrices.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCalDoorProfilesDEF.datDoorProfileAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount > 0 then
  begin
    GetPricing(FID);
  end;
end;

procedure TfrmCalDoorProfilesDEF.datPricesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProfileID').AsInteger := FID;
end;

procedure TfrmCalDoorProfilesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datDoorProfile.State in dsEditModes) or (datPrices.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datDoorProfile.State in dsEditModes) then datDoorProfile.Post;
      if (datPrices.State in dsEditModes) then datPrices.Post;
    end
    else
    begin
      datDoorProfile.Cancel;
      datPrices.Cancel;
    end;
  end;
end;

procedure TfrmCalDoorProfilesDEF.FormShow(Sender: TObject);
begin
  for var I := 0 to ComponentCount - 1 do
  begin
    if (components[I] is TFDQuery) then
    begin
      if (TFDQuery(components[i]).UpdateOptions.ReadOnly = True) then
        TFDQuery(components[i]).Active := True;
    end;
  end;

  datDoorProfile.Close;
  datDoorProfile.ParamByName('ID').AsInteger := FID;
  datDoorProfile.Open();
end;

procedure TfrmCalDoorProfilesDEF.GetPricing(const aID: integer);
begin
  datPrices.Close;
  datPrices.ParamByName('ID').AsInteger := aID;
  datPrices.Open();
end;

end.
