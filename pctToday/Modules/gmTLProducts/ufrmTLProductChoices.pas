unit ufrmTLProductChoices;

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
  System.UITypes, cxDBLookupComboBox, cxDropDownEdit, Vcl.Menus, dxUIAClasses;

type
  TfrmTLProductChoices = class(TForm)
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
    datProductFinishes: TFDQuery;
    datSizes: TFDQuery;
    dsProduct: TDataSource;
    dsProductFinishes: TDataSource;
    dsSizes: TDataSource;
    Label2: TLabel;
    edtProductName: TcxDBTextEdit;
    Label1: TLabel;
    edtVendor: TcxDBTextEdit;
    Label3: TLabel;
    edtMaterialType: TcxDBTextEdit;
    Label5: TLabel;
    edtWallOnly: TcxDBTextEdit;
    grdSizes: TcxGrid;
    tvSizes: TcxGridDBTableView;
    tvSizesID: TcxGridDBColumn;
    tvSizesProductID: TcxGridDBColumn;
    tvSizesLength: TcxGridDBColumn;
    tvSizesWidth: TcxGridDBColumn;
    tvSizesThickness: TcxGridDBColumn;
    lvSizes: TcxGridLevel;
    tvProductFinishes: TcxGridDBTableView;
    lvProductFinishes: TcxGridLevel;
    grdProductFinishes: TcxGrid;
    tvProductFinishesFinishID: TcxGridDBColumn;
    tvProductFinishesFinish: TcxGridDBColumn;
    tvProductFinishesHasFinish: TcxGridDBColumn;
    datProductFinishesFinishID: TFDAutoIncField;
    datProductFinishesFinish: TStringField;
    datProductFinishesHasFinish: TBooleanField;
    cmdSaveProductFinishes: TFDCommand;
    qrySizeExists: TFDQuery;
    datProductColors: TFDQuery;
    dsProductColors: TDataSource;
    JvCaptionPanel4: TJvCaptionPanel;
    grdColors: TcxGrid;
    tvColors: TcxGridDBTableView;
    lvColors: TcxGridLevel;
    datProductColorsColorID: TFDAutoIncField;
    datProductColorsColor: TStringField;
    datProductColorsHasColor: TBooleanField;
    tvColorsColorID: TcxGridDBColumn;
    tvColorsColor: TcxGridDBColumn;
    tvColorsHasColor: TcxGridDBColumn;
    cmdSaveProductColors: TFDCommand;
    tvSizesShapeID: TcxGridDBColumn;
    qryShapes: TFDQuery;
    dsShapes: TDataSource;
    tvColorsColorType: TcxGridDBColumn;
    tvSizesMosaic: TcxGridDBColumn;
    datProductColorsColorType: TStringField;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Finishes1: TMenuItem;
    Finishes2: TMenuItem;
    Colors1: TMenuItem;
    tvSizesShapeDescription: TcxGridDBColumn;
    qryShapeAbnormal: TFDQuery;
    qryShapeDescriptionExists: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datSizesNewRecord(DataSet: TDataSet);
    procedure datSizesBeforePost(DataSet: TDataSet);
    procedure Finishes1Click(Sender: TObject);
    procedure Finishes2Click(Sender: TObject);
    procedure Colors1Click(Sender: TObject);
  private
    FUserID: String;
    FProductID: integer;
    procedure GetProduct(const aProductID: integer);
    procedure GetSizes(const aProductID: integer);
    procedure GetFinishes(const aProductID: integer);
    procedure SaveProductFinishes;
    procedure GetColors(const aProductID: integer);
    procedure SaveProductColors;
    function SizeAlreadyExists(const aProductID: integer; aLength,
      aWidth: real; aShapeID: Integer): boolean;
    function ShapeAbnormal(const aShapeID: integer): boolean;
    function ShapeDescriptionExists(const aProductID, aShapeID: integer; aShapeDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTLProductChoices: TfrmTLProductChoices;

implementation

{$R *.dfm}

uses udmTLProducts, ufrmTLFinishes, ufrmTLColors, ufrmTLShapes;

{ TfrmTLProductChoices }

procedure TfrmTLProductChoices.acCancelExecute(Sender: TObject);
begin
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
  datProductFinishes.CancelUpdates;

  if datProductColors.State in [dsEdit, dsInsert] then datProductColors.Post;
  datProductColors.CancelUpdates;

  datSizes.Cancel;
end;

procedure TfrmTLProductChoices.acSaveExecute(Sender: TObject);
begin
  if datSizes.State in [dsEdit, dsInsert] then datSizes.Post;
  if datProductFinishes.State in [dsEdit, dsInsert] then datProductFinishes.Post;
  if datProductColors.State in [dsEdit, dsInsert] then datProductColors.Post;
  SaveProductFinishes;
  SaveProductColors;
end;

procedure TfrmTLProductChoices.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datSizes.Active) and (datSizes.State in [dsEdit, dsinsert])) or
    ((datProductFinishes.Active) and
      (datProductFinishes.State in [dsEdit, dsinsert]) or (datProductFinishes.ChangeCount > 0)) or

    ((datProductColors.Active) and
      (datProductColors.State in [dsEdit, dsinsert]) or (datProductColors.ChangeCount > 0));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTLProductChoices.Colors1Click(Sender: TObject);
var
  frmTLColors: TfrmTLColors;
begin
  if acSave.Enabled then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      acSave.Execute
    else
      acCancel.Execute;
  end;
  frmTLColors := TfrmTLColors.Create(Self);
  try
    frmTLColors.ShowModal;
  finally
    frmTLColors.Release;
    GetColors(FProductID);
  end;
end;

procedure TfrmTLProductChoices.datSizesBeforePost(DataSet: TDataSet);
begin
  if ShapeAbnormal(DataSet.FieldByName('ShapeID').AsInteger) then
  begin
    if Length(DataSet.FieldByName('ShapeDescription').AsString) = 0 then
    begin
      MessageDlg('Shape Description is Required.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if DataSet.State = dsInsert then
  begin
    if Length(DataSet.FieldByName('ShapeDescription').AsString) = 0 then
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
    end
    else
    begin
      if ShapeDescriptionExists(
        DataSet.FieldByName('ProductID').AsInteger,
         DataSet.FieldByName('ShapeID').AsInteger,
          DataSet.FieldByName('ShapeDescription').AsString) then
      begin
        MessageDlg('Shape and Shape Description already exists for this Product.', mtError, [mbOK], 0);
        Abort;
      end;
    end;
  end;

  if (DataSet.FieldByName('Length').IsNull) and
      (DataSet.FieldByName('Width').IsNull) and
        (DataSet.FieldByName('ShapeID').IsNull) then
  begin
    MessageDlg('Dimensions cannot be Empty.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTLProductChoices.datSizesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FProductID;
end;

procedure TfrmTLProductChoices.Finishes1Click(Sender: TObject);
var
  frmTLFinishes: TfrmTLFinishes;
begin
  if acSave.Enabled then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      acSave.Execute
    else
      acCancel.Execute;
  end;
  frmTLFinishes := TfrmTLFinishes.Create(Self);
  try
    frmTLFinishes.ShowModal;
  finally
    frmTLFinishes.Release;
    GetFinishes(FProductID);
  end;
end;

procedure TfrmTLProductChoices.Finishes2Click(Sender: TObject);
var
  frmTLShapes: TfrmTLShapes;
begin
  if acSave.Enabled then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      acSave.Execute
    else
      acCancel.Execute;
  end;
  frmTLShapes := TfrmTLShapes.Create(Self);
  try
    frmTLShapes.ShowModal;
  finally
    frmTLShapes.Release;
    GetSizes(FProductID);
  end;
end;

procedure TfrmTLProductChoices.FormShow(Sender: TObject);
begin
  GetProduct(FProductID);
  GetSizes(FProductID);
  GetFinishes(FProductID);
  GetColors(FProductID);
end;

procedure TfrmTLProductChoices.GetFinishes(const aProductID: integer);
begin
  datProductFinishes.Close;
  datProductFinishes.ParamByName('ProductID').AsInteger := aProductID;
  datProductFinishes.Open();
end;

procedure TfrmTLProductChoices.GetProduct(const aProductID: integer);
begin
  qryProduct.Close;
  qryProduct.ParamByName('ProductID').AsInteger := aProductID;
  qryProduct.Open();
end;

procedure TfrmTLProductChoices.GetColors(const aProductID: integer);
begin
  datProductColors.Close;
  datProductColors.ParamByName('ProductID').AsInteger := aProductID;
  datProductColors.Open();
end;

procedure TfrmTLProductChoices.GetSizes(const aProductID: integer);
begin
  datSizes.Close;
  datSizes.ParamByName('ProductID').AsInteger := aProductID;
  datSizes.Open();

  qryShapes.Close;
  qryShapes.Open();
end;

procedure TfrmTLProductChoices.SaveProductFinishes;
begin
  datProductFinishes.DisableControls;
  datProductFinishes.First;
  while not datProductFinishes.eof do
  begin
    cmdSaveProductFinishes.ParamByName('ProductID').AsInteger := FProductID;
    cmdSaveProductFinishes.ParamByName('FinishID').AsInteger := datProductFinishes.FieldByName('FinishID').AsInteger;
    cmdSaveProductFinishes.ParamByName('Checked').AsBoolean := datProductFinishes.FieldByName('HasFinish').AsBoolean;
    cmdSaveProductFinishes.Execute();
    datProductFinishes.Next;
  end;
  datProductFinishes.EnableControls;
  GetFinishes(FProductID)
end;

function TfrmTLProductChoices.ShapeAbnormal(const aShapeID: integer): boolean;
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

function TfrmTLProductChoices.ShapeDescriptionExists(const aProductID, aShapeID: integer;
  aShapeDescription: String): boolean;
begin
  Result := false;
  qryShapeDescriptionExists.Close;
  qryShapeDescriptionExists.ParamByName('ProductID').AsInteger := aProductID;
  qryShapeDescriptionExists.ParamByName('ShapeID').AsInteger := aShapeID;
  qryShapeDescriptionExists.ParamByName('ShapeDescription').AsString := aShapeDescription;
  qryShapeDescriptionExists.Open();
  if qryShapeDescriptionExists.RecordCount = 1 then
  begin
    Result := qryShapeDescriptionExists.FieldByName('Found').AsInteger > 0;
  end;
  qryShapeDescriptionExists.Close;
end;

procedure TfrmTLProductChoices.SaveProductColors;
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

function TfrmTLProductChoices.SizeAlreadyExists(const aProductID: integer;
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
