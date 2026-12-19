unit ufrmFinishesQty;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, DB, ADODB, ComCtrls, ToolWin, ExtCtrls, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxGraphics,
  dxSkinsCore, Grids, DBGrids, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxDBEdit, cxImageComboBox, StdCtrls, Provider, DBClient,
  dxSkinscxPCPainter, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxPC,
  cxLabel, ActnList, cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters,
  System.Actions, Vcl.AppEvnts, dxUIAClasses, cxCalendar, System.StrUtils;

type
  TfrmFinishesQty = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    ToolButton1: TToolButton;
    btnPostTasks: TToolButton;
    ToolButton2: TToolButton;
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
    qryFinishParts: TADODataSet;
    dsFinishParts: TDataSource;
    pnlPartsQty: TPanel;
    alDB: TActionList;
    acPostParts: TAction;
    acCancelParts: TAction;
    qryPartCalc: TADODataSet;
    qryMasterPart: TADODataSet;
    dsSearch1: TDataSource;
    qrySearch1: TADOQuery;
    cmdFinishes: TADOCommand;
    lbDelay: TLabel;
    edtMfg_Delay: TcxDBDateEdit;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    updPaintCans: TADOCommand;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EditValueChange(Sender: TObject);
    procedure EnterPartID(Sender: TObject);
    procedure CalcOnExit(Sender: TObject);
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostPartsExecute(Sender: TObject);
    procedure acCancelPartsExecute(Sender: TObject);
    procedure GetBridgeInfo(Sender: TObject);
    procedure cbFinishTypePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cbFinishColorPropertiesEditValueChanged(Sender: TObject);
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
    FConstructionTypeID: Integer;
    FPartID, FJobID: Integer;
    TextEditCount: integer;
    PartCount, CreatedCount, iPartLeft: integer;
    SecondColumn: boolean;
    FcdsPartsQty: TClientDataSet;
    FFinishesID: Integer;
    procedure ApplyFilters;
    procedure BuildEntryPanel;
    procedure CreateEdit(const aPartName: String; const aID: integer;
      const aCalc, aPaintCan: boolean; const aParent: TWinControl);
    procedure ResetEntryPanel;
    procedure OpenDataSets;
    procedure FillWoodTypeComboBox;
    procedure FillFinishTypeComboBox;
    procedure FillFinishColorComboBox;
    procedure GetFinishParts;
    function GetMasterPart(const aPartID: integer): integer;
    procedure SaveValue(const aPartID, aFinishesID: integer; const aQty: String);
    procedure SyncFPartsToTextEdits;
    function TotalQty(const aPartID: integer): real;
    procedure AssignPartsToSum(const aMasterPartID: integer);
    procedure SetMasterPartValue(const aMasterPartID: integer; const aTotalQty: real);
    procedure ShowBridge(const aPartID: Integer);
    procedure FilterFinishes;
  public
    { Public declarations }
    property JobID: Integer read FJobID write FJobID;
    property FinishesID: Integer read FFinishesID write FFinishesID;
    property ConstructionTypeID: Integer read FConstructionTypeID write FConstructionTypeID;
    property cdsPartsQty: TClientDataSet read FcdsPartsQty write FcdsPartsQty;
  end;

var
  frmFinishesQty: TfrmFinishesQty;

implementation

uses udmPartsQtyDataEntry, ufrmBridge;

{$R *.dfm}

const
  PARTTOP = -5;
  PARTLEFT = 160;
  PARTWIDTH = 65;
  PARTSPACING = 27;
  PARTSECONDCOLUMNLEFT = 290;

procedure TfrmFinishesQty.acCancelPartsExecute(Sender: TObject);
begin
  cdsPartsQty.CancelUpdates;
  SyncFPartsToTextEdits
end;

procedure TfrmFinishesQty.acPostPartsExecute(Sender: TObject);
begin
  tbPCT.setfocus;
  if cdsPartsQty.State in [dsEdit, dsInsert] then cdsPartsQty.Post;
end;

procedure TfrmFinishesQty.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (cdsPartsQty.Active) then
  begin
    acPostParts.Enabled :=
     ((cdsPartsQty.ChangeCount > 0) or (cdsPartsQty.State in [dsEdit,dsInsert]));

    acCancelParts.Enabled := acPostParts.Enabled;
  end;
end;

procedure TfrmFinishesQty.ApplyFilters;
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
  end;

  if cbFinishType.ItemIndex > 0 then
  begin
    FinishTypeCode := FinishTypeCodes[cbFinishType.ItemIndex];
  end;

  if cbFinishColor.ItemIndex > 0 then
  begin
    FinishColorCode := FinishColorCodes[cbFinishColor.ItemIndex];
  end;

end;

procedure TfrmFinishesQty.BuildEntryPanel;
begin
  ResetEntryPanel;
  //only show edit boxes when all combo boxes selected
  if (cbWoodType.ItemIndex = 0) or (cbFinishType.ItemIndex = 0) or (cbFinishColor.ItemIndex = 0) then exit;

  PartCount := qryFinishParts.RecordCount;
  CreatedCount := 0;
  qryFinishParts.First;
  TextEditCount := 0;
  while not qryFinishParts.eof do
  begin
    Inc(TextEditCount);
    CreateEdit(qryFinishParts.FieldByName('Part').AsString,
      qryFinishParts.FieldByName('PartID').AsInteger,
      qryFinishParts.FieldByName('Calculated').AsBoolean,
      qryFinishParts.FieldByName('IsPaintCan').AsBoolean,
	  pnlPartsQty);
    qryFinishParts.Next;
  end;
end;

procedure TfrmFinishesQty.CalcOnExit(Sender: TObject);
var
  MasterPartID : integer;
  Total: real;
begin
  MasterPartID := GetMasterPart(TcxTextEdit(Sender).Tag);
  if MasterPartID <> 0 then
  begin
    Total := TotalQty(MasterPartID)
  end;
  SetMasterPartValue(MasterPartID, Total);
end;

procedure TfrmFinishesQty.AssignPartsToSum(const aMasterPartID: integer);
var
  i: integer;
begin
  qryPartCalc.Close;
  qryPartCalc.Parameters.ParamByName('PartID').Value := aMasterPartID;
  qryPartCalc.Open;
  while not qryPartCalc.eof do
  begin
    for I := 0 to ComponentCount - 1 do
    begin
      if (components[i] is TcxTextEdit) then
      begin
        if TcxTextEdit(components[i]).Tag = qryPartCalc.FieldByName('PartID').AsInteger then
        begin
          TcxTextEdit(components[i]).OnExit := CalcOnExit;
        end;
      end;
    end;
    qryPartCalc.Next;
  end;
end;

procedure TfrmFinishesQty.cbFinishColorPropertiesEditValueChanged(
  Sender: TObject);
var
  sFinishColorID : string;
begin
  ApplyFilters;
  
  if (cbWoodType.ItemIndex = 0) or (cbFinishType.ItemIndex = 0) or (cbFinishColor.ItemIndex = 0) then exit;
  //if finish color doesn't exist insert into table
  if cbFinishColor.ItemIndex = -1 then begin
    with cmdFinishes do
    begin
      CommandText := 'INSERT INTO _MfgFinishColor (Description) VALUES ('''+cbFinishColor.Text+''') ';
      Execute;
      with qrySearch1 do
      begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM _MfgFinishColor WHERE Description LIKE '''+cbFinishColor.Text+''' ');
        Open;
        sFinishColorID := FieldValues['FinishColorID'];
      end;
    end;
  end
  else sFinishColorID := FinishColorCodes[cbFinishColor.ItemIndex];
  with qrySearch1 do
  begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM _MfgFinishes  ');
      Sql.Add('WHERE WoodTypeID = '+WoodTypeCodes[cbWoodType.ItemIndex]+' AND ');
      Sql.Add('FinishTypeID = '+FinishTypeCodes[cbFinishType.ItemIndex]+' AND FinishColorID = '+sFinishColorID+' ');
      Open;
    if qrysearch1.Recordcount = 0 then
    begin
      Insert;
      FieldValues['WoodtypeID'] := WoodTypeCodes[cbWoodType.ItemIndex];
      FieldValues['FinishTypeID'] := FinishTypeCodes[cbFinishType.ItemIndex];
      FieldValues['FinishColorID'] := sFinishColorID;
      Post;
    end;
      FFinishesID := FieldValues['FinishesID'];
  end;
  BuildEntryPanel;
end;

procedure TfrmFinishesQty.cbFinishTypePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  ApplyFilters;
  GetFinishParts;
  BuildEntryPanel;
end;

procedure TfrmFinishesQty.CreateEdit(const aPartName: String;
  const aID: integer; const aCalc, aPaintCan: boolean; const aParent: TWinControl);
var
  edt: TcxTextEdit;
  lbl: TcxLabel;
begin
  if not(SecondColumn) then iPartLeft := PARTLEFT;
  if not(SecondColumn) and (CreatedCount >= (PartCount / 2)) then
  begin
    iPartLeft := PARTLEFT + PARTSECONDCOLUMNLEFT;
    SecondColumn := True;
    TextEditCount := 1;
  end;

  lbl := TcxLabel.Create(frmFinishesQty);
  lbl.Parent := aParent;
  lbl.Properties.Alignment.Horz := taRightJustify;

  lbl.Top := PARTTOP + (PARTSPACING * TextEditCount) + 1;
  lbl.Left := iPartLeft - 6;
  if not(aPaintCan) then
    lbl.Caption := StringReplace(aPartName,'&','&&',[rfReplaceAll])+':'
  else
    lbl.Caption := StringReplace(aPartName,'&','&&',[rfReplaceAll])+':  1';

  lbl.Tag := aID;

  lbl.OnDblClick := GetBridgeInfo;


  if not(aPaintCan) then
  begin
    edt := TcxTextEdit.Create(frmFinishesQty);
    edt.Parent := aParent;
    edt.Name := 'ed'+IntToStr(aID); //sComponentName;
    edt.Left := iPartLeft;
    edt.Top := PARTTOP + (PARTSPACING * TextEditCount);
    edt.Width := PARTWIDTH;
    edt.Tag := aID;
  //  edt.ShowHint := True;
  //  edt.Hint := IntToStr(aID);

    edt.Text := '';

    if aPaintCan then
    begin
      edt.Style.Color := clBtnFace;
      edt.Properties.ReadOnly := True;
      edt.TabStop := False;
    end;

    edt.Properties.Alignment.Horz := taRightJustify;

    if aCalc then
    begin
      edt.Style.Color := clBtnFace;
      edt.Properties.ReadOnly := True;
      edt.TabStop := False;
      AssignPartsToSum(aID);
    end;

    edt.Properties.OnEditValueChanged := EditValueChange;
    edt.OnEnter := EnterPartID;
    edt.OnKeyDown := KeyDown;
  end;
  Inc(CreatedCount);
end;

procedure TfrmFinishesQty.ResetEntryPanel;
var
  I: integer;
begin
  TextEditCount := 0;
  PartCount := 0;
  CreatedCount := 0;
  iPartLeft := 0;
  SecondColumn := false;

  for I := ComponentCount - 1 downto 0 do
  begin
    if (components[i] is TcxTextEdit) then
    begin
      if (TcxTextEdit(components[i]).Tag <> 0) then
      begin
        TcxTextEdit(components[i]).Free;
      end;
    end;
  end;

  for I := ComponentCount - 1 downto 0 do
  begin
    if (components[i] is TcxLabel) then
    begin
      if (TcxLabel(components[i]).Tag <> 0) then
      begin
        TcxLabel(components[i]).Free;
      end;
    end;
  end;
end;

procedure TfrmFinishesQty.EditValueChange(Sender: TObject);
begin
  SaveValue(TcxTextEdit(Sender).Tag, FFinishesID, TcxTextEdit(Sender).Text);
end;

procedure TfrmFinishesQty.EnterPartID(Sender: TObject);
begin
  FPartID := TcxTextEdit(Sender).Tag;
end;

procedure TfrmFinishesQty.FillFinishColorComboBox;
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
  if cbFinishColor.Properties.Items.Count > 2 then
    cbFinishColor.ItemIndex := 0
  else
    cbFinishColor.ItemIndex := 1;

  cdsFinishes.First;
  cdsFinishes.EnableControls;
end;

procedure TfrmFinishesQty.FillFinishTypeComboBox;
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
    GetFinishParts;
    BuildEntryPanel;
    SyncFPartsToTextEdits;
  end;

  cdsFinishes.First;
  cdsFinishes.EnableControls;
end;

procedure TfrmFinishesQty.FillWoodTypeComboBox;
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

procedure TfrmFinishesQty.FilterFinishes;
begin
  ApplyFilters;

  cbWoodType.Properties.OnChange := nil;
  FillWoodTypeComboBox;

  cbFinishType.Properties.OnChange := nil;
  FillFinishTypeComboBox;

  cbFinishColor.Properties.OnChange := nil;
  FillFinishColorComboBox;

  pnlPartsQty.Enabled := cdsFinishes.RecordCount = 1;
end;

procedure TfrmFinishesQty.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datJobInfo.State in [dsEdit] then datJobInfo.Post;

  tbPCT.setfocus;
  slFinishesFilter.Free;
  tmpDescs.Free;
end;

procedure TfrmFinishesQty.FormCreate(Sender: TObject);
begin
  slFinishesFilter := TStringList.Create;
  slFinishesFilter.Delimiter := '|';
  if tmpDescs = nil then tmpDescs := TStringList.Create;
  tmpDescs.Sorted := True;
  tmpDescs.Duplicates := dupIgnore;
end;

procedure TfrmFinishesQty.FormShow(Sender: TObject);
begin
  updPaintCans.Parameters.ParamByName('JobID').Value := FJoBID;
  updPaintCans.Execute;

  OpenDataSets;

  FillWoodTypeComboBox;
  FillFinishTypeComboBox;
  FillFinishColorComboBox;

  GetFinishParts;
  BuildEntryPanel;
  SyncFPartsToTextEdits;

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

  lbDelay.Visible := FConstructionTypeID = 6;
  edtMfg_Delay.Visible := FConstructionTypeID = 6;
end;

procedure TfrmFinishesQty.GetBridgeInfo(Sender: TObject);
begin
  ShowBridge(TLabel(Sender).Tag);
end;

procedure TfrmFinishesQty.GetFinishParts;
begin
  if FinishTypeCode = '' then exit;

  qryFinishParts.Close;
  qryFinishParts.Parameters.ParamByName('ConstructionTypeID').Value := FConstructionTypeID;
  qryFinishParts.Parameters.ParamByName('FinishTypeID').Value := FinishTypeCode;
  qryFinishParts.Parameters.ParamByName('JobID').Value := FJobID;
  qryFinishParts.Open;
end;

function TfrmFinishesQty.GetMasterPart(const aPartID: integer): integer;
begin
  qryMasterPart.Close;
  qryMasterPart.Parameters.ParamByName('PartIDA').Value := aPartID;
  qryMasterPart.Parameters.ParamByName('PartIDB').Value := aPartID;
  qryMasterPart.Open;

  if qryMasterPart.RecordCount = 1 then
    Result := qryMasterPart.Fields[0].AsInteger
  else
    Result := 0;

end;

procedure TfrmFinishesQty.KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Return then key := VK_Tab;
end;

procedure TfrmFinishesQty.OpenDataSets;
begin
  cdsFinishes.Close;
  if FFinishesID = -1 then

    qryFinishes.CommandText :=
      'SELECT * '+
      'FROM _vMfgFinishes '
  else
    qryFinishes.CommandText := 'SELECT * FROM _vMfgFinishes WHERE FinishesID = ' + IntToStr(FinishesID);

  cdsFinishes.Open;
end;

procedure TfrmFinishesQty.SaveValue(const aPartID, aFinishesID: integer; const aQty: String);
var
  iQty : real;
begin
  iQty := StrToFloatDef(aQty,-1);
  if iQty = -1 then exit;

  if cdsPartsQty.Locate('PartID;FinishesID',VarArrayOf([aPartID,aFinishesID]),[loCaseInsensitive]) then
  begin
    cdsPartsQty.Edit;
    cdsPartsQty.FieldByName('TotalPartQty').AsFloat := iQty;
    cdsPartsQty.FieldByName('FinishesID').AsInteger := FFinishesID;
  end
  else
  begin
    cdsPartsQty.Insert;
    cdsPartsQty.FieldByName('PartID').AsInteger := aPartID;
    cdsPartsQty.FieldByName('TotalPartQty').AsFloat := iQty;
    cdsPartsQty.FieldByName('FinishesID').AsInteger := FFinishesID;
  end;
  cdsPartsQty.Post;
end;

procedure TfrmFinishesQty.SetMasterPartValue(const aMasterPartID: integer;
  const aTotalQty: real);
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxTextEdit) then
    begin
      if TcxTextEdit(components[i]).Tag = aMasterPartID then
      begin
        TcxTextEdit(components[i]).Text := FloatToStr(aTotalQty);
      end;
    end;
  end;
end;

procedure TfrmFinishesQty.ShowBridge(const aPartID: Integer);
begin
  try
    if frmBridge = nil then Application.CreateForm(TfrmBridge, frmBridge);
    with frmBridge do
    begin
      frmBridge.PartID := aPartID;
      frmBridge.ShowModal;
    end;
  finally
    FreeAndNil(frmBridge);
  end;
end;

procedure TfrmFinishesQty.SyncFPartsToTextEdits;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxTextEdit) then
    begin
      if TcxTextEdit(components[i]).Tag <> 0 then
      begin
        if cdsPartsQty.Locate('PartID;FinishesID',VarArrayOf([TcxTextEdit(components[i]).Tag,FFinishesID]),[]) then
          TcxTextEdit(components[i]).Text := cdsPartsQty.FieldByName('TotalPartQty').AsString
        else
          TcxTextEdit(components[i]).Text := '';
      end;
    end;
  end;
end;

function TfrmFinishesQty.TotalQty(const aPartID: integer): real;
var
  rTotal: real;
  I: Integer;
begin
  rTotal := 0;
  qryPartCalc.Close;
  qryPartCalc.Parameters.ParamByName('PartID').Value := aPartID;
  qryPartCalc.Open;
  while not qryPartCalc.eof do
  begin
    for I := 0 to ComponentCount - 1 do
    begin
      if (components[i] is TcxTextEdit) then
      begin
        if TcxTextEdit(components[i]).Tag = qryPartCalc.FieldByName('PartID').AsInteger then
        begin
          rTotal := rTotal + StrToFloatDef(TcxTextEdit(components[i]).Text,0);
        end;
      end;
    end;
    qryPartCalc.Next;
  end;
  Result := rTotal;
end;

end.
