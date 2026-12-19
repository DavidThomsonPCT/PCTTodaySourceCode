unit ufrmApplianceCatalogImport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, dxmdaset, Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxScrollbarAnnotations,
  cxContainer, cxMaskEdit, cxDropDownEdit, cxImageComboBox, cxDBEdit,
  System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, ShellAPI, cxCalendar,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.UITypes;

type
  TfrmApplianceCatalogImport = class(TForm)
    mImport: TdxMemData;
    dsImport: TDataSource;
    pnlCutPaste: TJvCaptionPanel;
    grdImport: TcxGrid;
    tvImport: TcxGridDBTableView;
    lvImport: TcxGridLevel;
    pnlMemo: TPanel;
    Memo1: TMemo;
    btnImport: TButton;
    pnlPOInfo: TJvCaptionPanel;
    Splitter1: TSplitter;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styHeader: TcxStyle;
    dsCatalog: TDataSource;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton1: TToolButton;
    qryCatalog: TFDQuery;
    Label3: TLabel;
    edtCostStart: TcxDBDateEdit;
    Label4: TLabel;
    edtCostEnd: TcxDBDateEdit;
    qryVendor: TFDQuery;
    dsVendor: TDataSource;
    qryBrand: TFDQuery;
    dsBrand: TDataSource;
    Label1: TLabel;
    cbVendorID: TcxDBLookupComboBox;
    Label2: TLabel;
    cbBrand: TcxDBLookupComboBox;
    mImportVendorID: TIntegerField;
    mImportBrandID: TIntegerField;
    mImportCostStart: TDateTimeField;
    mImportCostEnd: TDateTimeField;
    mImportModel: TStringField;
    mImportApplianceType: TStringField;
    mImportSize: TStringField;
    mImportDescription: TStringField;
    mImportUMRP: TStringField;
    mImportCost: TStringField;
    mImportFreight: TStringField;
    mImportLink: TStringField;
    mImportfSize: TFloatField;
    mImportfUMRP: TFloatField;
    mImportfCost: TFloatField;
    mImportfFreight: TFloatField;
    tvImportRecId: TcxGridDBColumn;
    tvImportVendorID: TcxGridDBColumn;
    tvImportBrandID: TcxGridDBColumn;
    tvImportCostStart: TcxGridDBColumn;
    tvImportCostEnd: TcxGridDBColumn;
    tvImportModel: TcxGridDBColumn;
    tvImportApplianceType: TcxGridDBColumn;
    tvImportSize: TcxGridDBColumn;
    tvImportDescription: TcxGridDBColumn;
    tvImportUMPR: TcxGridDBColumn;
    tvImportPrecisionCost: TcxGridDBColumn;
    tvImportFreight: TcxGridDBColumn;
    tvImportLink: TcxGridDBColumn;
    tvImportfSize: TcxGridDBColumn;
    tvImportfUMRP: TcxGridDBColumn;
    tvImportfCost: TcxGridDBColumn;
    tvImportfFreight: TcxGridDBColumn;
    updCatalog: TFDCommand;
    procedure btnImportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
    procedure CreateCatalogItems;
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmApplianceCatalogImport: TfrmApplianceCatalogImport;

implementation

{$R *.dfm}

uses udmApplianceCatalog;

procedure TfrmApplianceCatalogImport.btnImportClick(Sender: TObject);
var
  I, J: Integer;
  sl: TStringList;
  fn, tmpString: string;
begin
  if Memo1.Lines.Count = 0 then
  begin
    MessageDlg('Nothing to Import.', mtInformation, [mbOK], 0);
  end
  else
  begin
    mImport.Close;
    mImport.Open;
    sl := TStringList.Create;
    sl.Delimiter := CHR(9);
    sl.StrictDelimiter := True;

    for I := 0 to Memo1.Lines.Count - 1 do
    begin
      Memo1.Lines[I] :=  StringReplace(Memo1.Lines[I],CHR(9)+CHR(9)+CHR(9),CHR(9),[rfReplaceAll]);
      Memo1.Lines[I] :=  StringReplace(Memo1.Lines[I],CHR(9)+CHR(9),CHR(9),[rfReplaceAll]);
    end;


    for I := 0 to Memo1.Lines.Count - 1 do
    begin
      sl.DelimitedText := Memo1.Lines[I];
      if Length(Trim(sl.Strings[0])) = 0 then continue;

      mImport.Append;
      for J := 0 to sl.Count - 1 do
      begin
        if j > 8 then continue;

        fn := mImport.Fields[j].FieldName;
        mImport.Fields[j+5].AsString := sl.Strings[j];
      end;
      mImport.Post;
    end;
    sl.Free;
  end;

  if mImport.RecordCount > 0 then mImport.First;
  while not mImport.eof do
  begin
    mImport.Edit;
    mImport.FieldByName('VendorID').AsInteger := qryCatalog.FieldByName('VendorID').AsInteger;
    mImport.FieldByName('BrandID').AsInteger := qryCatalog.FieldByName('BrandID').AsInteger;
    mImport.FieldByName('CostStart').AsDateTime := qryCatalog.FieldByName('CostStart').AsDateTime;
    mImport.FieldByName('CostEnd').AsDateTime := qryCatalog.FieldByName('CostEnd').AsDateTime;
    mImport.FieldByName('fSize').AsFloat := StrToFloatDef(mImport.FieldByName('Size').AsString,0.0);

    tmpString := StringReplace(mImport.FieldByName('UMRP').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('fUMRP').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(mImport.FieldByName('Cost').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('fCost').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(mImport.FieldByName('Freight').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('fFreight').AsCurrency := StrToFloatDef(tmpString ,0.0);
    mImport.Post;
    mImport.Next;
  end;
end;

procedure TfrmApplianceCatalogImport.CreateCatalogItems;
begin
  mImport.DisableControls;

  mImport.First;
  while not mImport.eof do
  begin
    updCatalog.ParamByName('VendorID').AsInteger := mImport.FieldByName('VendorID').AsInteger;
    updCatalog.ParamByName('BrandID').AsInteger := mImport.FieldByName('BrandID').AsInteger;
    updCatalog.ParamByName('CostStart').AsDateTime := mImport.FieldByName('CostStart').AsDateTime;
    updCatalog.ParamByName('CostEnd').AsDateTime := mImport.FieldByName('CostEnd').AsDateTime;
    updCatalog.ParamByName('Model').AsString := mImport.FieldByName('Model').AsString;

    updCatalog.ParamByName('ApplianceType').AsString := mImport.FieldByName('ApplianceType').AsString;
    updCatalog.ParamByName('Size').AsFloat := mImport.FieldByName('fSize').AsFloat;
    updCatalog.ParamByName('Description').AsString := mImport.FieldByName('Description').AsString;
    updCatalog.ParamByName('UMRP').AsFloat := mImport.FieldByName('fUMRP').AsFloat;
    updCatalog.ParamByName('Cost').AsFloat := mImport.FieldByName('fCost').AsFloat;
    updCatalog.ParamByName('Freight').AsFloat := mImport.FieldByName('fFreight').AsFloat;
    updCatalog.ParamByName('Link').AsString := mImport.FieldByName('Link').AsString;
    updCatalog.ParamByName('LoggedBy').AsString := FUSerID;
    updCatalog.ParamByName('LoggedDate').AsDateTime := Now;
    updCatalog.Execute();
    mImport.Next;
  end;
  mImport.First;
  mImport.EnableControls;
  MessageDlg('Appliance Catalog Imported.', mtInformation, [mbOK], 0);
end;

procedure TfrmApplianceCatalogImport.acCancelExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to cancel the Appliance Catalogs Import?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    mImport.Close;
    Close;
  end;
end;

procedure TfrmApplianceCatalogImport.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Import Appliance Catalog Info?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreateCatalogItems;
    Close;
  end;
end;

procedure TfrmApplianceCatalogImport.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    mImport.Active and ((mImport.State in [dsInsert, dsEdit]) or (mImport.RecordCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmApplianceCatalogImport.FormShow(Sender: TObject);
begin
  Memo1.Lines.Clear;

  qryVendor.Close;
  qryVendor.Open();

  qryBrand.Close;
  qryBrand.Open();

  qryCatalog.Close;
  qryCatalog.Open();
end;

procedure TfrmApplianceCatalogImport.Memo1Change(Sender: TObject);
begin
  btnImport.Enabled := Memo1.Lines.Count > 0;
end;

end.
