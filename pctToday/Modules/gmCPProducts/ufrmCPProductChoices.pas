unit ufrmCPProductChoices;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxCheckBox,
  System.UITypes, cxDBLookupComboBox, dxUIAClasses, Vcl.Menus;

type
  TfrmCPProductChoices = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryProduct: TFDQuery;
    datProductColors: TFDQuery;
    datSizes: TFDQuery;
    dsProduct: TDataSource;
    dsProductColors: TDataSource;
    dsSizes: TDataSource;
    Label2: TLabel;
    edtProductName: TcxDBTextEdit;
    Label1: TLabel;
    edtVendor: TcxDBTextEdit;
    Label3: TLabel;
    edtMaterialType: TcxDBTextEdit;
    Label4: TLabel;
    edtCollection: TcxDBTextEdit;
    Label5: TLabel;
    edtConstructionType: TcxDBTextEdit;
    grdSizes: TcxGrid;
    tvSizes: TcxGridDBTableView;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesLength: TcxGridDBColumn;
    tvSizesWidth: TcxGridDBColumn;
    tvSizesShapeID: TcxGridDBColumn;
    lvSizes: TcxGridLevel;
    tvProductFinishes: TcxGridDBTableView;
    lvProductFinishes: TcxGridLevel;
    grdProductFinishes: TcxGrid;
    tvProductFinishesColorID: TcxGridDBColumn;
    tvProductFinishesColor: TcxGridDBColumn;
    tvProductFinishesHasFinish: TcxGridDBColumn;
    cmdSaveProductColors: TFDCommand;
    qrySizeExists: TFDQuery;
    datProductColorsColorID: TFDAutoIncField;
    datProductColorsColor: TStringField;
    datProductColorsHasColor: TBooleanField;
    qryShapes: TFDQuery;
    dsShapes: TDataSource;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    ColorTypes1: TMenuItem;
    Color1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datSizesNewRecord(DataSet: TDataSet);
    procedure datSizesBeforePost(DataSet: TDataSet);
    procedure ColorTypes1Click(Sender: TObject);
    procedure Color1Click(Sender: TObject);
  private
    FUserID: String;
    FProductID: integer;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetColors(const aProductID: integer);
    procedure SaveProductFinishes;
    function SizeAlreadyExists(const aProductID: integer; aLength,
      aWidth: real; aShapeID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCPProductChoices: TfrmCPProductChoices;

implementation

{$R *.dfm}

uses udmCPProducts, ufrmCPColorTypes, ufrmCPColors;

{ TfrmCPProductChoices }

procedure TfrmCPProductChoices.acCancelExecute(Sender: TObject);
begin
  if datProductColors.State in [dsEdit, dsInsert] then datProductColors.Post;
  datProductColors.CancelUpdates;
  datSizes.Cancel;
end;

procedure TfrmCPProductChoices.acSaveExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  if datProductColors.State in [dsEdit, dsInsert] then datProductColors.Post;
  SaveProductFinishes;
end;

procedure TfrmCPProductChoices.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datSizes.Active) and (datSizes.State in [dsEdit, dsinsert])) or
    ((datProductColors.Active) and
      (datProductColors.State in [dsEdit, dsinsert]) or (datProductColors.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCPProductChoices.Color1Click(Sender: TObject);
var
  frmCPColors: TfrmCPColors;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmCPColors := TfrmCPColors.Create(Self);
  try
    frmCPColors.ShowModal;
  finally
    frmCPColors.Release;
    GetColors(FProductID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCPProductChoices.ColorTypes1Click(Sender: TObject);
var
  frmCPColorTypes: TfrmCPColorTypes;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmCPColorTypes := TfrmCPColorTypes.Create(Self);
  try
    frmCPColorTypes.ShowModal;
  finally
    frmCPColorTypes.Release;
    GetColors(FProductID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCPProductChoices.datSizesBeforePost(DataSet: TDataSet);
begin
  if SizeAlreadyExists(
    DataSet.FieldByName('ProductID').AsInteger,
      Dataset.FieldByName('Length').AsFloat,
        DataSet.FieldByName('Width').AsFloat,
          DataSet.FieldByName('ShapeID').AsInteger) then
  begin
    MessageDlg('These Dimensions already exist.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('Length').IsNull) and
      (DataSet.FieldByName('Width').IsNull) and
       (DataSet.FieldByName('ShapeID').IsNull) then
  begin
    MessageDlg('Dimensions cannot be Empty.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCPProductChoices.datSizesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmCPProductChoices.FormShow(Sender: TObject);
begin
  qryShapes.Close;
  qryShapes.Open();
  GetProduct(FProductID);
  GetSizes(FProductID);
  GetColors(FProductID);
end;

procedure TfrmCPProductChoices.GetColors(const aProductID: integer);
begin
  datProductColors.Close;
  datProductColors.ParamByName('ProductID').AsInteger := aProductID;
  datProductColors.Open();
end;

procedure TfrmCPProductChoices.GetProduct(const aProductID: integer);
begin
  qryProduct.Close;
  qryProduct.ParamByName('ProductID').AsInteger := aProductID;
  qryProduct.Open();
end;

procedure TfrmCPProductChoices.GetSizes(const aProductID: integer);
begin
  datSizes.Close;
  datSizes.ParamByName('ProductID').AsInteger := aProductID;
  datSizes.Open();
end;

procedure TfrmCPProductChoices.SaveProductFinishes;
begin
  datProductColors.DisableControls;
  datProductColors.First;
  while not datProductColors.eof do
  begin
    cmdSaveProductColors.ParamByName('ProductID').AsInteger := FProductID;
    cmdSaveProductColors.ParamByName('ColorID').AsInteger := datProductColors.FieldByName('ColorID').AsInteger;
    cmdSaveProductColors.ParamByName('Checked').AsBoolean := datProductColors.FieldByName('HasColor').AsBoolean;
    cmdSaveProductColors.Execute();
    datProductColors.Next;
  end;
  datProductColors.EnableControls;
  GetColors(FProductID)
end;

function TfrmCPProductChoices.SizeAlreadyExists(const aProductID: integer;
  aLength, aWidth: real; aShapeID: Integer): boolean;
begin
  Result := False;
  qrySizeExists.Close;
  qrySizeExists.ParamByName('ProductID').AsInteger := aProductID;
  qrySizeExists.ParamByName('Length').AsFloat := aLength;
  qrySizeExists.ParamByName('Width').AsFloat := aWidth;
  qrySizeExists.ParamByName('ShapeID').AsInteger := aShapeID;
  qrySizeExists.Open();
  Result :=
    (qrySizeExists.RecordCount > 0) and
      (qrySizeExists.FieldByName('AlreadyExists').AsInteger > 0);
  begin

  end;
  qrySizeExists.Close;
end;

end.
