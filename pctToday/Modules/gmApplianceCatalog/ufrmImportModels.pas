unit ufrmImportModels;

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
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.UITypes, dxUIAClasses;

type
  TfrmImportModels = class(TForm)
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
    mImportSize: TStringField;
    mImportDescription: TStringField;
    mImportUMRP: TStringField;
    mImportFreight: TStringField;
    mImportLink: TStringField;
    mImportfSize: TFloatField;
    mImportfUMRP: TFloatField;
    mImportfDealerCost: TFloatField;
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
    cbType: TcxDBLookupComboBox;
    Label5: TLabel;
    qryType: TFDQuery;
    dsType: TDataSource;
    mImportTypeID: TIntegerField;
    mImportDelivery: TStringField;
    mImportInstall: TStringField;
    mImportDealerCost: TStringField;
    mImportfInstall: TFloatField;
    tvImportfInstall: TcxGridDBColumn;
    tvImportfDelivery: TcxGridDBColumn;
    mImportfDelivery: TFloatField;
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
  frmImportModels: TfrmImportModels;

implementation

{$R *.dfm}

uses udmApplianceCatalog;

procedure TfrmImportModels.btnImportClick(Sender: TObject);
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
        if j > 9 then continue;

        fn := mImport.Fields[j].FieldName;
        mImport.Fields[j+6].AsString := sl.Strings[j];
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
    mImport.FieldByName('TypeID').AsInteger := qryCatalog.FieldByName('TypeID').AsInteger;
    mImport.FieldByName('CostStart').AsDateTime := qryCatalog.FieldByName('CostStart').AsDateTime;
    mImport.FieldByName('CostEnd').AsDateTime := qryCatalog.FieldByName('CostEnd').AsDateTime;
    mImport.FieldByName('fSize').AsFloat := StrToFloatDef(mImport.FieldByName('Size').AsString,0.0);

    tmpString := StringReplace(mImport.FieldByName('UMRP').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('fUMRP').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(mImport.FieldByName('DealerCost').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('fDealerCost').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(mImport.FieldByName('Install').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('fInstall').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(mImport.FieldByName('Freight').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('fFreight').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(mImport.FieldByName('Delivery').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('fDelivery').AsCurrency := StrToFloatDef(tmpString ,0.0);

    mImport.Post;
    mImport.Next;
  end;
end;

procedure TfrmImportModels.CreateCatalogItems;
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
    updCatalog.ParamByName('TypeID').AsString := mImport.FieldByName('TypeID').AsString;

    updCatalog.ParamByName('Size').AsFloat := mImport.FieldByName('fSize').AsFloat;
    updCatalog.ParamByName('Description').AsString := mImport.FieldByName('Description').AsString;
    updCatalog.ParamByName('UMRP').AsFloat := mImport.FieldByName('fUMRP').AsFloat;
    updCatalog.ParamByName('DealerCost').AsFloat := mImport.FieldByName('fDealerCost').AsFloat;
    updCatalog.ParamByName('Freight').AsFloat := mImport.FieldByName('fFreight').AsFloat;
    updCatalog.ParamByName('Install').AsFloat := mImport.FieldByName('fInstall').AsFloat;
    updCatalog.ParamByName('Delivery').AsFloat := mImport.FieldByName('fDelivery').AsFloat;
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

procedure TfrmImportModels.acCancelExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to cancel the Appliance Catalogs Import?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    mImport.Close;
    Close;
  end;
end;

procedure TfrmImportModels.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Import Appliance Catalog Info?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreateCatalogItems;
    Close;
  end;
end;

procedure TfrmImportModels.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    mImport.Active and ((mImport.State in [dsInsert, dsEdit]) or (mImport.RecordCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmImportModels.FormShow(Sender: TObject);
begin
  Memo1.Lines.Clear;

  qryVendor.Close;
  qryVendor.Open();

  qryBrand.Close;
  qryBrand.Open();

  qryCatalog.Close;
  qryCatalog.Open();

  qryType.Close;
  qryType.Open();
end;

procedure TfrmImportModels.Memo1Change(Sender: TObject);
begin
  btnImport.Enabled := Memo1.Lines.Count > 0;
end;

end.
