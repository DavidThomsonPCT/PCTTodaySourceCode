unit ufrmImportModelAccessories;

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
  TfrmImportModelAccessories = class(TForm)
    mImport: TdxMemData;
    dsImport: TDataSource;
    pnlCutPaste: TJvCaptionPanel;
    grdImport: TcxGrid;
    tvImport: TcxGridDBTableView;
    lvImport: TcxGridLevel;
    pnlMemo: TPanel;
    Memo1: TMemo;
    btnImport: TButton;
    Splitter1: TSplitter;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styHeader: TcxStyle;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton1: TToolButton;
    mImportModel: TStringField;
    tvImportRecId: TcxGridDBColumn;
    tvImportModel: TcxGridDBColumn;
    updAccessory: TFDCommand;
    mImportAccessory: TStringField;
    tvImportAccessory: TcxGridDBColumn;
    qryModelFound: TFDQuery;
    tvImportModelFound: TcxGridDBColumn;
    tvImportAccessoryFound: TcxGridDBColumn;
    mImportModelFound: TBooleanField;
    mImportAccessoryFound: TBooleanField;
    styFound: TcxStyle;
    styNotFound: TcxStyle;
    procedure btnImportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure mImportCalcFields(DataSet: TDataSet);
    procedure tvImportModelStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvImportAccessoryStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FUserID: String;
    { Private declarations }
    procedure CreateCatalogItems;
    function ModelFound(const aModel, aMorA: String): boolean;
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmImportModelAccessories: TfrmImportModelAccessories;

implementation

{$R *.dfm}

uses udmApplianceCatalog;

procedure TfrmImportModelAccessories.btnImportClick(Sender: TObject);
var
  I, J: Integer;
  sl: TStringList;
  fn: string;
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
        if j > 2 then continue;

        fn := mImport.Fields[j].FieldName;
        mImport.Fields[j+1].AsString := sl.Strings[j];
      end;
      mImport.Post;
    end;
    sl.Free;
  end;
  tvImport.Controller.FocusedRowIndex := 0
end;

procedure TfrmImportModelAccessories.CreateCatalogItems;
begin
  mImport.DisableControls;

  mImport.First;
  while not mImport.eof do
  begin
    updAccessory.ParamByName('Model').AsString := mImport.FieldByName('Model').AsString;
    updAccessory.ParamByName('Accessory').AsString := mImport.FieldByName('Accessory').AsString;
    updAccessory.Execute();
    mImport.Next;
  end;
  mImport.First;
  mImport.EnableControls;
  MessageDlg('Model Accessories Imported.', mtInformation, [mbOK], 0);
end;

procedure TfrmImportModelAccessories.acCancelExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to cancel the Import?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    mImport.Close;
    Close;
  end;
end;

procedure TfrmImportModelAccessories.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Import Model Accessories?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreateCatalogItems;
    Close;
  end;
end;

procedure TfrmImportModelAccessories.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    mImport.Active and ((mImport.State in [dsInsert, dsEdit]) or (mImport.RecordCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmImportModelAccessories.FormShow(Sender: TObject);
begin
  Memo1.Lines.Clear;
end;

procedure TfrmImportModelAccessories.Memo1Change(Sender: TObject);
begin
  btnImport.Enabled := Memo1.Lines.Count > 0;
end;

procedure TfrmImportModelAccessories.mImportCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('ModelFound').AsBoolean := ModelFound(DataSet.FieldByName('Model').AsString, 'M');
  DataSet.FieldByName('AccessoryFound').AsBoolean := ModelFound(DataSet.FieldByName('Accessory').AsString,'A');
end;

function TfrmImportModelAccessories.ModelFound(const aModel, aMorA: String): boolean;
begin
  Result  := False;
  qryModelFound.Close;
  qryModelFound.ParamByName('Model').AsString := aModel;
  qryModelFound.ParamByName('MorA').AsString := aMorA;
  qryModelFound.Open();
  if qryModelFound.RecordCount = 1 then
  begin
    Result := qryModelFound.FieldByName('ModelFound').AsInteger > 0;
  end;
  qryModelFound.Close;
end;

procedure TfrmImportModelAccessories.tvImportAccessoryStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('AccessoryFound');

  if (UhOhColumn <> nil) and
     (VarToStr(ARecord.Values[UhOhColumn.Index]) = 'True') then
    aStyle := styFound
  else
    aStyle := styNotFound;

end;

procedure TfrmImportModelAccessories.tvImportModelStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('ModelFound');

  if (UhOhColumn <> nil) and
     (VarToStr(ARecord.Values[UhOhColumn.Index]) = 'True') then
    aStyle := styFound
  else
    aStyle := styNotFound;
end;

end.
