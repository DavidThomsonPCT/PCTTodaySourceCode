unit ufrmJobFinishes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, DB, ADODB, ComCtrls, ToolWin, ExtCtrls, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxGraphics,
  dxSkinsCore, Grids, DBGrids, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxDBEdit, cxImageComboBox, StdCtrls, Provider, DBClient,
  dxSkinscxPCPainter, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxPC,
  cxLabel, ActnList, cxCheckBox, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions;

type
  TfrmJobFinishes = class(TPCTSecureForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    sep1: TToolButton;
    btnCancelTasks: TToolButton;
    sep2: TToolButton;
    pnlFinishes: TPanel;
    qryFinishes: TADODataSet;
    dsFinishes: TDataSource;
    qryWoodType: TADODataSet;
    cbFinishType: TcxComboBox;
    cbWoodType: TcxComboBox;
    cbFinishColor: TcxComboBox;
    qryFinishType: TADODataSet;
    qryFinishColor: TADODataSet;
    cdsFinishes: TClientDataSet;
    dspFinishes: TDataSetProvider;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    pnlPartsQty: TPanel;
    alDB: TActionList;
    acPostParts: TAction;
    acCancelParts: TAction;
    cmdInsertFinishColor: TADOCommand;
    qryFinishColorID: TADODataSet;
    btnAdd: TButton;
    tvJobFinishes: TcxGridDBTableView;
    lvJobFinishes: TcxGridLevel;
    grdJobFinishes: TcxGrid;
    datJobFinishes: TADODataSet;
    dspJobFinishes: TDataSetProvider;
    cdsJobFinishes: TClientDataSet;
    dsJobFinishes: TDataSource;
    tvJobFinishesJobID: TcxGridDBColumn;
    tvJobFinishesFinishesID: TcxGridDBColumn;
    btnPostTasks: TToolButton;
    dsWoodType: TDataSource;
    dsFinishType: TDataSource;
    dsFinishColor: TDataSource;
    cdsJobFinishesJobID: TIntegerField;
    cdsJobFinishesFinishesID: TIntegerField;
    cdsJobFinishesWoodTypeID: TIntegerField;
    cdsJobFinishesFinishTypeID: TIntegerField;
    cdsJobFinishesFinishColorID: TIntegerField;
    cdsJobFinishesWoodType: TWideStringField;
    cdsJobFinishesFinishType: TWideStringField;
    cdsJobFinishesFinishColor: TWideStringField;
    qryLKFinishes: TADODataSet;
    dsLKFinishes: TDataSource;
    tvJobFinishesLKFinishType: TcxGridDBColumn;
    tvJobFinishesLKFinishColor: TcxGridDBColumn;
    tvJobFinishesLKWoodType: TcxGridDBColumn;
    qryJDFinish: TADODataSet;
    dsJDFinish: TDataSource;
    edtJDFinish: TcxDBTextEdit;
    edtJDWoodType: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbWoodTypePropertiesChange(Sender: TObject);
    procedure cbFinishTypePropertiesChange(Sender: TObject);
    procedure cbFinishColorPropertiesChange(Sender: TObject);
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostPartsExecute(Sender: TObject);
    procedure acCancelPartsExecute(Sender: TObject);
    procedure cbFinishColorPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure cdsJobFinishesNewRecord(DataSet: TDataSet);
    procedure btnAddClick(Sender: TObject);
  private
    { Private declarations }
    tmpDescs: TStringList;
    FinishTypeCode: String;
    FinishTypeDescs: TStringList;
    FinishTypeCodes: TStringList;
    WoodTypeCode: String;
    WoodTypeDescs: TStringList;
    WoodTypeCodes: TStringList;
    FinishColorCode: String;
    FinishColorDescs: TStringList;
    FinishColorCodes: TStringList;
    slFinishesFilter: TStringList;
    FPartID, FJobID: Integer;
    FFinishesID: Integer;
    sNewFinishColorCode: String;
    procedure ApplyFilters;
    procedure OpenDataSets;
    procedure FillWoodTypeComboBox;
    procedure FillFinishTypeComboBox;
    procedure FillFinishColorComboBox;
    procedure SetJobID(const Value: Integer);
    procedure FilterFinishes;
    procedure ResetComboBoxes;
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
  end;

var
  frmJobFinishes: TfrmJobFinishes;

implementation

uses udmPartsQtyDataEntry, ufrmBridge;

{$R *.dfm}

const
  PARTTOP = -5;
  PARTLEFT = 160;
  PARTWIDTH = 75;
  PARTSPACING = 27;
  PARTSECONDCOLUMNLEFT = 242;

procedure TfrmJobFinishes.acCancelPartsExecute(Sender: TObject);
begin
  inherited;
  cdsJobFinishes.CancelUpdates;
end;

procedure TfrmJobFinishes.acPostPartsExecute(Sender: TObject);
begin
  inherited;
  tbPCT.setfocus;
  if cdsJobFinishes.State in [dsEdit, dsInsert] then cdsJobFinishes.Post;
  cdsJobFinishes.ApplyUpdates(0);
  cdsJobFinishes.Refresh;
end;

procedure TfrmJobFinishes.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  if (cdsJobFinishes.Active) then
  begin
    acCancelParts.Enabled :=
     ((cdsJobFinishes.ChangeCount > 0) or (cdsJobFinishes.State in [dsEdit,dsInsert]));

    acPostParts.Enabled :=
     ((cdsJobFinishes.ChangeCount > 0) or (cdsJobFinishes.State in [dsEdit,dsInsert]));
  end;
end;

procedure TfrmJobFinishes.ApplyFilters;
var
  sFilter: string;
begin
  slFinishesFilter.Clear;

  WoodTypeCode := '';
  FinishTypeCode := '';
  FinishColorCode := '';

  if cbWoodType.ItemIndex > 0 then
  begin
    WoodTypeCode := WoodTypeCodes[cbWoodType.ItemIndex];
    slFinishesFilter.Append('WoodTypeID = '+ WoodTypeCode);
  end;

  if cbFinishType.ItemIndex > 0 then
  begin
    FinishTypeCode := FinishTypeCodes[cbFinishType.ItemIndex];
    slFinishesFilter.Append('FinishTypeID = '+ FinishTypeCode);
  end;

  if Length(sNewFinishColorCode) <> 0 then
  begin
    FinishColorCode := sNewFinishColorCode;
  end;

  if cbFinishColor.ItemIndex > 0 then
  begin
    FinishColorCode := FinishColorCodes[cbFinishColor.ItemIndex];
    slFinishesFilter.Append('FinishColorID = '+ FinishColorCode);
  end;

  if slFinishesFilter.Count > 0 then
  begin
    sFilter := slFinishesFilter.DelimitedText;
    sFilter := StringReplace(sFilter,'|',' AND ',[rfReplaceAll]);
    sFilter := StringReplace(sFilter,'"','',[rfReplaceAll]);

    cdsFinishes.Filter := sFilter;
    cdsFinishes.Filtered := True;
  end
  else
  begin
    cdsFinishes.Filter := '';
    cdsFinishes.Filtered := False;
  end;

  if cdsFinishes.RecordCount = 1 then
    FFinishesID := cdsFinishes.FieldByName('FinishesID').AsInteger;
end;


procedure TfrmJobFinishes.btnAddClick(Sender: TObject);
begin
  inherited;
  if cdsJobFinishes.State in [dsEdit, dsInsert] then cdsJobFinishes.Post;

  cdsJobFinishes.Insert;
  cdsJobFinishes.FieldByName('FinishesID').AsInteger := FFinishesID;
  cdsJobFinishes.Post;

  cbWoodType.ItemIndex := 0;
  cbFinishType.ItemIndex := 0;
  cbFinishColor.ItemIndex := 0;
  FilterFinishes;
end;

procedure TfrmJobFinishes.cbFinishColorPropertiesChange(Sender: TObject);
begin
  inherited;
  FilterFinishes;
end;

procedure TfrmJobFinishes.cbFinishColorPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  inherited;

  // Check to see if Color already exists
  qryFinishColorID.Close;
  qryFinishColorID.Parameters.ParamByName('Description').Value := AText;
  qryFinishColorID.Open;
  if (qryFinishColorID.RecordCount = 1) and (Length(qryFinishColorID.Fields[0].AsString) > 0) then
      sNewFinishColorCode := qryFinishColorID.Fields[0].AsString
  else
  begin
    // INSERT new Color
    cmdInsertFinishColor.CommandText :=
      'INSERT INTO _MfgFinishColor VALUES ('+QuotedStr(AText)+')';
    cmdInsertFinishColor.Execute;

    // Get New Color ID
    qryFinishColorID.Close;
    qryFinishColorID.Parameters.ParamByName('Description').Value := AText;
    qryFinishColorID.Open;
    if qryFinishColorID.RecordCount = 1 then
        sNewFinishColorCode := qryFinishColorID.Fields[0].AsString
  end;

  // Create Finishes record
  cmdInsertFinishColor.CommandText :=
    'INSERT INTO _MfgFinishes VALUES ('+WoodTypeCode+','+FinishTypeCode+','+sNewFinishColorCode+')';
  cmdInsertFinishColor.Execute;

  cdsFinishes.Refresh;
  FillFinishColorComboBox;
  cbFinishColor.ItemIndex := cbFinishColor.Properties.Items.IndexOf(AText);

  qryLKFinishes.Close;
  qryLKFinishes.Open;

  ApplyFilters;
end;

procedure TfrmJobFinishes.cbFinishTypePropertiesChange(Sender: TObject);
begin
  inherited;
  FilterFinishes;
end;

procedure TfrmJobFinishes.cbWoodTypePropertiesChange(Sender: TObject);
begin
  inherited;
  FilterFinishes;
end;

procedure TfrmJobFinishes.cdsJobFinishesNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmJobFinishes.FillFinishColorComboBox;
var
  i: integer;
begin
  if FinishColorDescs = nil then FinishColorDescs := TStringList.Create;
  if FinishColorCodes = nil then FinishColorCodes := TStringList.Create;

  FinishColorDescs.Clear;
  FinishColorCodes.Clear;

  tmpDescs.Clear;

  cbFinishColor.Properties.Items.Clear;
  FinishColorDescs.Add('*** Select Color Finish ***');
  FinishColorCodes.Add('0');
  cdsFinishes.DisableControls;
  cdsFinishes.First;
  while not cdsFinishes.eof do
  begin
    tmpDescs.Add(cdsFinishes.FieldByName('FinishColor').AsString+'|'+cdsFinishes.FieldByName('FinishColorID').AsString);
    cdsFinishes.Next;
  end;

  for I := 0 to tmpDescs.Count - 1 do
  begin
    FinishColorDescs.Add(Copy(tmpDescs.Strings[i],1,Pos('|',tmpDescs.Strings[i])-1));
    FinishColorCodes.Add(Copy(tmpDescs.Strings[i],Pos('|',tmpDescs.Strings[i])+1,Length(tmpDescs.Strings[i])- Pos('|',tmpDescs.Strings[i])));
  end;

  cbFinishColor.Properties.Items := FinishColorDescs;
//  if cbFinishColor.Properties.Items.Count > 2 then
//    cbFinishColor.ItemIndex := 0
//  else
//    cbFinishColor.ItemIndex := 1;

  cdsFinishes.First;
  cdsFinishes.EnableControls;
end;

procedure TfrmJobFinishes.FillFinishTypeComboBox;
var
  i: integer;
begin
  if FinishTypeDescs = nil then FinishTypeDescs := TStringList.Create;
  if FinishTypeCodes = nil then FinishTypeCodes := TStringList.Create;

  FinishTypeDescs.Clear;
  FinishTypeCodes.Clear;

  tmpDescs.Clear;

  cbFinishType.Properties.Items.Clear;
  FinishTypeDescs.Add('*** Select Finish Type ***');
  FinishTypeCodes.Add('0');
  cdsFinishes.DisableControls;
  cdsFinishes.First;
  while not cdsFinishes.eof do
  begin
    tmpDescs.Add(cdsFinishes.FieldByName('FinishType').AsString+'|'+cdsFinishes.FieldByName('FinishTypeID').AsString);
    cdsFinishes.Next;
  end;

  for I := 0 to tmpDescs.Count - 1 do
  begin
    FinishTypeDescs.Add(Copy(tmpDescs.Strings[i],1,Pos('|',tmpDescs.Strings[i])-1));
    FinishTypeCodes.Add(Copy(tmpDescs.Strings[i],Pos('|',tmpDescs.Strings[i])+1,Length(tmpDescs.Strings[i])- Pos('|',tmpDescs.Strings[i])));
  end;

  cbFinishType.Properties.Items := FinishTypeDescs;
  if cbFinishType.Properties.Items.Count > 2 then
    cbFinishType.ItemIndex := 0
  else
    cbFinishType.ItemIndex := 1;

  if cbFinishType.Properties.Items.Count = 2 then
  begin
    FinishTypeCode := '';
    FinishTypeCode := FinishTypeCodes[1];
  end;

  cdsFinishes.First;
  cdsFinishes.EnableControls;
end;

procedure TfrmJobFinishes.FillWoodTypeComboBox;
var
  I: Integer;
begin
  if WoodTypeDescs = nil then WoodTypeDescs := TStringList.Create;
  if WoodTypeCodes = nil then WoodTypeCodes := TStringList.Create;

  WoodTypeDescs.Clear;
  WoodTypeCodes.Clear;

  tmpDescs.Clear;

  cbWoodType.Properties.Items.Clear;
  WoodTypeDescs.Add('*** Select Wood Type ***');
  WoodTypeCodes.Add('0');
  cdsFinishes.DisableControls;
  cdsFinishes.First;
  while not cdsFinishes.eof do
  begin
    tmpDescs.Add(cdsFinishes.FieldByName('WoodType').AsString+'|'+cdsFinishes.FieldByName('WoodTypeID').AsString);
    cdsFinishes.Next;
  end;

  for I := 0 to tmpDescs.Count - 1 do
  begin
    try
      WoodTypeDescs.Add(Copy(tmpDescs.Strings[i],1,Pos('|',tmpDescs.Strings[i])-1));
      WoodTypeCodes.Add(Copy(tmpDescs.Strings[i],Pos('|',tmpDescs.Strings[i])+1,Length(tmpDescs.Strings[i])- Pos('|',tmpDescs.Strings[i])));
    except on E: Exception do
      ShowMEssage(e.Message);
    end;
  end;

  cbWoodType.Properties.Items := WoodTypeDescs;
  if cbWoodType.Properties.Items.Count > 2 then
    cbWoodType.ItemIndex := 0
  else
    cbWoodType.ItemIndex := 1;

  cdsFinishes.First;
  cdsFinishes.EnableControls;
end;

procedure TfrmJobFinishes.FilterFinishes;
begin
  ApplyFilters;

  cbWoodType.Properties.OnChange := nil;
  FillWoodTypeComboBox;
  cbWoodType.Properties.OnChange := cbWoodTypePropertiesChange;

  cbFinishType.Properties.OnChange := nil;
  FillFinishTypeComboBox;
  cbFinishType.Properties.OnChange := cbFinishTypePropertiesChange;

  cbFinishColor.Properties.OnChange := nil;
  FillFinishColorComboBox;
  cbFinishColor.Properties.OnChange := cbFinishColorPropertiesChange;

  pnlPartsQty.Enabled := cdsFinishes.RecordCount = 1;
end;

procedure TfrmJobFinishes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  tbPCT.setfocus;
  slFinishesFilter.Free;
  tmpDescs.Free;
end;

procedure TfrmJobFinishes.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';

  inherited;
  slFinishesFilter := TStringList.Create;
  slFinishesFilter.Delimiter := '|';
  if tmpDescs = nil then tmpDescs := TStringList.Create;
  tmpDescs.Sorted := True;
  tmpDescs.Duplicates := dupIgnore;

  qryWoodType.Close;
  qryFinishType.Close;
  qryFinishColor.Close;
  qryLKFinishes.Close;
end;

procedure TfrmJobFinishes.FormShow(Sender: TObject);
begin
  inherited;

  OpenDataSets;

  ResetComboBoxes;
end;

procedure TfrmJobFinishes.KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Return then key := VK_Tab;
end;

procedure TfrmJobFinishes.OpenDataSets;
begin
  cdsFinishes.Close;
  qryFinishes.CommandText := 'SELECT * FROM _vMfgFinishes';
  cdsFinishes.Open;

  cdsJobFinishes.Close;
  datJobFinishes.Parameters.ParamByName('JobID').Value := FJobID;
  cdsJobFinishes.Open;

  qryWoodType.Open;
  qryFinishType.Open;
  qryFinishColor.Open;
  qryLKFinishes.Open;

  qryJDFinish.Close;
  qryJDFinish.Parameters.ParamByName('JobID').Value := FJobID;
  qryJDFinish.Open;

end;

procedure TfrmJobFinishes.ResetComboBoxes;
begin
  cbWoodType.Properties.OnChange    := nil;
  cbFinishType.Properties.OnChange  := nil;
  cbFinishColor.Properties.OnChange := nil;

  FillWoodTypeComboBox;
  FillFinishTypeComboBox;
  FillFinishColorComboBox;

  cbWoodType.Properties.OnChange    := cbWoodTypePropertiesChange;
  cbFinishType.Properties.OnChange  := cbFinishTypePropertiesChange;
  cbFinishColor.Properties.OnChange := cbFinishColorPropertiesChange;
end;

procedure TfrmJobFinishes.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;


end.