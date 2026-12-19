unit ufrmApplianceImport;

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
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmApplianceImport = class(TForm)
    mImport: TdxMemData;
    dsImport: TDataSource;
    mImportQty: TStringField;
    mImportiQty: TIntegerField;
    pnlCutPaste: TJvCaptionPanel;
    grdImport: TcxGrid;
    tvImport: TcxGridDBTableView;
    lvImport: TcxGridLevel;
    pnlMemo: TPanel;
    Memo1: TMemo;
    btnImport: TButton;
    mImportRoom: TStringField;
    mImportBrand: TStringField;
    mImportDescription: TStringField;
    mImportModelNumber: TStringField;
    mImportPrice: TStringField;
    mImportInstall: TStringField;
    mImportFreight: TStringField;
    mImportcPrice: TCurrencyField;
    mImportcFreight: TCurrencyField;
    mImportcInstall: TCurrencyField;
    tvImportRecId: TcxGridDBColumn;
    tvImportRoom: TcxGridDBColumn;
    tvImportBrand: TcxGridDBColumn;
    tvImportModelNumber: TcxGridDBColumn;
    tvImportDescription: TcxGridDBColumn;
    tvImportPrice: TcxGridDBColumn;
    tvImportQty: TcxGridDBColumn;
    tvImportInstall: TcxGridDBColumn;
    tvImportFreight: TcxGridDBColumn;
    tvImportiQty: TcxGridDBColumn;
    tvImportcPrice: TcxGridDBColumn;
    tvImportcInstall: TcxGridDBColumn;
    tvImportcFreight: TcxGridDBColumn;
    pnlPOInfo: TJvCaptionPanel;
    Splitter1: TSplitter;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styHeader: TcxStyle;
    dsPO: TDataSource;
    Label10: TLabel;
    edtPONum: TcxDBTextEdit;
    Label1: TLabel;
    edtOrderRef: TcxDBTextEdit;
    Label2: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    Label4: TLabel;
    edtInstallPO: TcxDBImageComboBox;
    Label3: TLabel;
    edtProductLine: TcxDBTextEdit;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    btnJobFolderLink: TButton;
    ToolButton1: TToolButton;
    mImportScheduledDelivery: TDateTimeField;
    mImportAvailableFromFactory: TDateTimeField;
    mImportDeliveryDate: TDateTimeField;
    tvImportScheduledDelivery: TcxGridDBColumn;
    tvImportAvailableFromFactory: TcxGridDBColumn;
    tvImportDeliveryDate: TcxGridDBColumn;
    qryPO: TFDQuery;
    datPOItems: TFDQuery;
    procedure btnImportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
  private
    FPONum: Integer;
    FUserID: String;
    FVendorID: integer;
    { Private declarations }
    procedure CreatePOItems;
    procedure SetPONum(const Value: Integer);
    procedure SetUserID(const Value: String);
    procedure SetVendorID(const Value: integer);
  public
    { Public declarations }
    property PONum: Integer read FPONum write SetPONum;
    property VendorID: integer read FVendorID write SetVendorID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmApplianceImport: TfrmApplianceImport;

implementation

{$R *.dfm}

uses udmApplianceTracking;

procedure TfrmApplianceImport.btnImportClick(Sender: TObject);
var
  I, J, iQty: Integer;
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
      iQty := StrToIntDef(Trim(sl.Strings[4]),-1);
      if iQty = -1 then continue;

      mImport.Append;
      for J := 0 to sl.Count - 1 do
      begin
        if j > 8 then continue;
        if Length(Trim(sl.Strings[j])) = 0 then continue;

        fn := mImport.Fields[j].FieldName;
        mImport.Fields[j+1].AsString := sl.Strings[j];
      end;
      mImport.Post;
    end;
    sl.Free;
  end;

  if mImport.RecordCount > 0 then
  mImport.First;
  while not mImport.eof do
  begin
    mImport.Edit;
    mImport.FieldByName('iQty').AsInteger := StrToIntDef(mImport.FieldByName('Qty').AsString,0);

    tmpString := StringReplace(mImport.FieldByName('Price').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('cPrice').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(mImport.FieldByName('Install').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('cInstall').AsCurrency := StrToFloatDef(tmpString ,0.0);

    tmpString := StringReplace(mImport.FieldByName('Freight').AsString,'$','',[rfReplaceAll]);
    tmpString := StringReplace(tmpString,',','',[rfReplaceAll]);
    mImport.FieldByName('cFreight').AsCurrency := StrToFloatDef(tmpString ,0.0);
    mImport.Post;
    mImport.Next;
  end;
end;

procedure TfrmApplianceImport.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryPO.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmApplianceImport.CreatePOItems;
begin
  if mImport.State in [dsInsert, dsEdit] then mImport.Post;

  datPOItems.Close;
  datPOItems.ParamByName('PONum').AsInteger := FPONum;
  datPOItems.Open;

  mImport.DisableControls;

  mImport.First;
  while not mImport.eof do
  begin
    if mImport.FieldByName('iQty').AsInteger > 0 then
    begin
        datPOItems.Insert;
        datPOItems.FieldByName('PO_Num').AsInteger := FPONum;
        datPOItems.FieldByName('VendorID').AsInteger := FVendorID;
        datPOItems.FieldByName('ModelNumber').AsString := mImport.FieldByName('ModelNumber').AsString;
        datPOItems.FieldByName('POPrice').AsCurrency := mImport.FieldByName('cPrice').AsCurrency;
        datPOItems.FieldByName('OrderQuantity').AsInteger := mImport.FieldByName('iQty').AsInteger;
        datPOItems.FieldByName('PartDescription').AsString := mImport.FieldByName('Description').AsString;
        datPOItems.FieldByName('InstallPrice').AsCurrency := mImport.FieldByName('cInstall').AsCurrency;
        datPOItems.FieldByName('FreightPrice').AsCurrency := mImport.FieldByName('cFreight').AsCurrency;
        datPOItems.FieldByName('Room').AsString := mImport.FieldByName('Room').AsString;
        datPOItems.FieldByName('Brand').AsString := mImport.FieldByName('Brand').AsString;
        datPOItems.FieldByName('LoginDate').AsDateTime := Now;
        datPOItems.FieldByName('LoginBy').AsString := FUserID;

        if not(mImport.FieldByName('AvailableFromFactory').IsNull) then
          datPOItems.FieldByName('AvailableFromFactory').AsDateTime := mImport.FieldByName('AvailableFromFactory').AsDateTime;

        if not(mImport.FieldByName('ScheduledDelivery').IsNull) then
          datPOItems.FieldByName('ScheduledDelivery').AsDateTime := mImport.FieldByName('ScheduledDelivery').AsDateTime;

        if not(mImport.FieldByName('DeliveryDate').IsNull) then
          datPOItems.FieldByName('DeliveryDate').AsDateTime := mImport.FieldByName('DeliveryDate').AsDateTime;
        datPOItems.Post;
    end;
    mImport.Next;
  end;
  mImport.First;
  mImport.EnableControls;
  MessageDlg('PO Items created.', mtInformation, [mbOK], 0);
end;

procedure TfrmApplianceImport.acCancelExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to cancel these PO Items?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    mImport.Close;
    Close;
  end;
end;

procedure TfrmApplianceImport.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to create PO Items for this PO?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreatePOItems;
    Close;
  end;
end;

procedure TfrmApplianceImport.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    mImport.Active and ((mImport.State in [dsInsert, dsEdit]) or (mImport.RecordCount > 0));
  acCancel.Enabled :=
    mImport.Active and ((mImport.State in [dsInsert, dsEdit]) or (mImport.RecordCount > 0));
end;

procedure TfrmApplianceImport.FormShow(Sender: TObject);
begin
  Memo1.Lines.Clear;
  qryPO.Close;
  qryPO.ParamByName('PONum').AsInteger := FPONum;
  qryPO.Open;
  btnJobFolderLink.Enabled := Length(qryPO.FieldByName('JobFolderLink').AsString) > 0;
end;

procedure TfrmApplianceImport.Memo1Change(Sender: TObject);
begin
  btnImport.Enabled := Memo1.Lines.Count > 0;
end;

procedure TfrmApplianceImport.SetPONum(const Value: Integer);
begin
  FPONum := Value;
end;

procedure TfrmApplianceImport.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmApplianceImport.SetVendorID(const Value: integer);
begin
  FVendorID := Value;
end;

end.
