unit uPCTGridOperations;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, ADODB, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, StdCtrls, cxGridBandedTableView,
  cxGridDBBandedTableView, cxVariants, StrUtils, Registry;

const PCT_REGISTRY_ROOT: String = 'Software\PCT Software\'; //grids automatically add HKEY_CURRENT_USER to the beginning of the key names

// view expansion/collapse
procedure ExpandParentGroups(AView: TcxGridDBTableView; NumToExpand: Integer);
procedure ExpandViewGroups(AView: TcxGridTableView; ALevel: Integer);

// save/load grid configuration (file and registry)
procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView); overload;
procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView; sPath: String); overload;
procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView; sPath, sName: String); overload;
procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView); overload;
procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView; sPath: String); overload;
procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView; sPath, sName: String); overload;
procedure SaveGridToRegistry(SentGridView: TcxCustomGridTableView);
procedure LoadGridFromRegistry(SentGridView: TcxCustomGridTableView);
procedure DeleteGridFromRegistry(SentGridView: TcxCustomGridTableView);

function RetrieveNetworkPath: String;

type
  TRecordInfo = class
    KeyValues: Variant;
    ALevel: Integer;
  end;

  TRecordInfos = class(TList)
  private
    function GetItem(Index: Integer): TRecordInfo;
  protected
    procedure Notify(Ptr: Pointer; Action: TListNotification); override;
  public
    property Items[Index: Integer]: TRecordInfo read GetItem; Default;
  end;

  TcxGridStatus = class
  protected
    GroupRecords: TRecordInfos;
    SelectedRecords: TRecordInfos;
    SelStartItem: Integer;
    SelEndItem: Integer;
    AFocusedRow: TRecordInfo;
    TopRow: TRecordInfo;

    function SaveRecord(AView: TcxGridDBTableView; GridRecord:
      TcxCustomGridRecord): TRecordInfo;
    function FindRecordEx(AView: TcxGridDBTableView; RecordInfo:
      TRecordInfo): TcxCustomGridRecord;

    procedure SaveGridViewSelection(AView: TcxGridDBTableView);
    procedure LoadGridViewSelection(AView: TcxGridDBTableView);
    procedure SaveGridViewTopFocusedRecords(AView: TcxGridDBTableView);
    procedure LoadGridViewTopFocusedRecords(AView: TcxGridDBTableView);
    procedure SaveGridViewExpanded(AView: TcxGridDBTableView);
    procedure LoadGridViewExpanded(AView: TcxGridDBTableView);
  public
    constructor Create(AGridView: TcxGridDBTableView);
    destructor Destroy; override;
    procedure Restore(AGridView: TcxGridDBTableView);
  end;

implementation

function RetrieveNetworkPath: String;
begin
//  Result := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\File Streams\';
  Result := '\\pct-fs1\fs01$\Applications\File Streams';
end;

procedure TRecordInfos.Notify(Ptr: Pointer; Action: TListNotification);
begin
  if Action in [lnExtracted, lnDeleted] then
    FreeAndNil(TRecordInfo(Ptr));
end;

function TRecordInfos.GetItem(Index: Integer): TRecordInfo;
begin
  Result := TRecordInfo(inherited Items[Index]);
end;

function TcxGridStatus.SaveRecord(AView: TcxGridDBTableView;
  GridRecord: TcxCustomGridRecord): TRecordInfo;
begin
  Result := TRecordInfo.Create;
  Result.KeyValues :=
    AView.DataController.GetRecordId(GridRecord.RecordIndex);
  Result.ALevel := GridRecord.Level;
end;

function TcxGridStatus.FindRecordEx(AView: TcxGridDBTableView; RecordInfo:
  TRecordInfo): TcxCustomGridRecord;
var
  I, ARecordIndex: Integer;
  AList: TList;
  AKeyValue: Variant;
begin
  I := 0;
  Result := nil;
  AList := TList.Create;

  if AView.DataController.KeyFieldNames = '' then begin
    MessageDlg('                                     No key field specified.  '+#13+#10+'Enter a key fied into GridView.DataController.KeyFieldNames property.', mtError, [mbOK], 0);
    Result:= nil;
    exit;
  end;

  if RecordInfo = nil then
    exit;

  ARecordIndex := AView.DataController.FindRecordIndexByKey(RecordInfo.KeyValues);
  try
    while I < AView.ViewData.RowCount do begin
      if AView.ViewData.Rows[I] is TcxGridGroupRow then begin
        AList.Clear;
        AView.DataController.Groups.LoadRecordIndexesByRowIndex(AList, I);
        if AList.IndexOf(Pointer(ARecordIndex)) <> -1 then begin
          if AView.ViewData.Rows[I].Level < RecordInfo.ALevel then
            AView.ViewData.Rows[I].Expand(False)
          else begin
            Result := AView.ViewData.Rows[I];
            Break;
          end;
        end;
      end
      else begin
        AKeyValue := AView.DataController.GetRecordId(AView.ViewData.Rows[I].RecordIndex);
        if VarEquals(AKeyValue, RecordInfo.KeyValues) then begin
          Result := AView.ViewData.Rows[I];
          Break;
        end;
      end;
      Inc(I);
    end;
  finally
    FreeAndNil(AList);
  end;
end;

procedure TcxGridStatus.SaveGridViewSelection(AView: TcxGridDBTableView);
var
  i: Integer;
  SelectRecordInfo: TRecordInfo;
begin
  with AView.DataController, AView.Controller do begin
    for i := 0 To SelectedRecordCount - 1 do begin
      SelectRecordInfo := SaveRecord(AView, SelectedRecords[i]);
      Self.SelectedRecords.Add(SelectRecordInfo);
    end;
    if SelectedColumnCount = 0 then begin
      SelStartItem := -1;
      SelEndItem := -1;
    end
    else begin
      SelStartItem := SelectedColumns[0].Index;
      SelEndItem := SelectedColumns[SelectedColumnCount - 1].Index;
    end;
  end;
end;

procedure TcxGridStatus.LoadGridViewSelection(
  AView: TcxGridDBTableView);
var
  i: Integer;
  ARecord: TcxCustomGridRecord;
begin
  AView.Controller.ClearSelection;

  for i := 0 To SelectedRecords.Count - 1 do begin
    ARecord := FindRecordEx(AView, SelectedRecords[i]);
    if Assigned(ARecord) then
      ARecord.Selected := True;
  end;

  if SelStartItem <> -1 then
    AView.Controller.SelectColumns(AView.Columns[SelStartItem],
      AView.Columns[SelEndItem]);
end;

procedure TcxGridStatus.SaveGridViewTopFocusedRecords(AView: TcxGridDBTableView);
begin
  if AView.Controller.FocusedRow = nil then
    AFocusedRow := nil
  else
    AFocusedRow := SaveRecord(AView, AView.Controller.FocusedRow);
  TopRow := nil;
  if (AView.Controller.TopRowIndex <> -1) and
    (AView.Controller.TopRowIndex < AView.ViewData.RecordCount) then
      TopRow := SaveRecord(AView, AView.ViewData.Records[AView.Controller.TopRowIndex]);
end;

procedure TcxGridStatus.LoadGridViewTopFocusedRecords(AView: TcxGridDBTableView);
var
  ARecord: TcxCustomGridRecord;
begin
  ARecord := FindRecordEx(AView, AFocusedRow);
  if Assigned(ARecord) then
    ARecord.Focused := True;
  ARecord := FindRecordEx(AView, TopRow);
  if Assigned(ARecord) then
    AView.Controller.TopRowIndex := ARecord.Index;
end;

type
  TcxDataControllerGroupsAccess = class(TcxDataControllerGroups);
  TcxDataGroupsAccess = class(TcxDataGroups);

procedure TcxGridStatus.SaveGridViewExpanded(
  AView: TcxGridDBTableView);
var
  i: Integer;
  GroupRecordInfo: TRecordInfo;
begin
  for i := 0 To AView.DataController.RowCount - 1 do
    with AView.ViewData.Records[i] do
      if Expanded then begin
        GroupRecordInfo := SaveRecord(AView, AView.ViewData.Records[i]);
        GroupRecords.Add(GroupRecordInfo);
      end;
end;

procedure TcxGridStatus.LoadGridViewExpanded(
  AView: TcxGridDBTableView);
var
  i: Integer;
  ARecord: TcxCustomGridRecord;
begin
  for i := 0 to GroupRecords.Count - 1 do
  begin
    ARecord := FindRecordEx(AView, GroupRecords[i]);
    if Assigned(ARecord) then
      ARecord.Expand(False);
  end;
end;

constructor TcxGridStatus.Create(AGridView: TcxGridDBTableView);
begin
  GroupRecords := TRecordInfos.Create;
  SelectedRecords := TRecordInfos.Create;
  SaveGridViewSelection(AGridView);
  SaveGridViewExpanded(AGridView);
  SaveGridViewTopFocusedRecords(AGridView);
end;

destructor TcxGridStatus.Destroy;
begin
  FreeAndNil(GroupRecords);
  FreeAndNil(SelectedRecords);
  inherited;
end;

procedure TcxGridStatus.Restore(AGridView: TcxGridDBTableView);
begin
  SendMessage(AGridView.Site.Handle, WM_SETREDRAW, 0, 0);
  try
      AGridView.ViewData.Collapse(True);
      LoadGridViewExpanded(AGridView);
      LoadGridViewSelection(AGridView);
      LoadGridViewTopFocusedRecords(AGridView);
  finally
    SendMessage(AGridView.Site.Handle, WM_SETREDRAW, 1, 0);
    RedrawWindow(AGridView.Site.Handle, Nil, 0, RDW_FRAME Or RDW_NOFRAME Or
      RDW_ALLCHILDREN Or RDW_INVALIDATE);
  end;
end;


//*****************************************************************************
//procedure ExpandParentGroups
//This procedure will expand all parent groups on a grid view to a specified number
//of levels.
//
//Paramaters: Aview: TcxGridDBTableView  - sent grid view to process
//            NumToExpand: Integer       - Number of levels to expand
//***************************************************************************** 
procedure ExpandParentGroups (AView: TcxGridDBTableView; NumToExpand: Integer);
var
  I: Integer;
  J: Integer;
  iParentIndex,
  iItemIndex: Integer;
  bChanged,
  bCanExpand: Boolean;
begin
  repeat
    bChanged:= False;
    for I := 0 to AView.ViewData.RowCount - 1 do begin
      bCanExpand:= False;
      with AView.DataController.Groups do begin
        iItemIndex:= DataGroupIndexByRowIndex[I];
        for J := 0 to NumToExpand - 1 do begin
          iParentIndex:= ParentDataGroupIndex[iItemIndex];
          if iParentIndex = -1 then begin
            bCanExpand:= True;
            break;
          end;
          iItemIndex:= iParentIndex;
        end;
      end;
      if bCanExpand then begin
        if not AView.ViewData.Rows[I].Expanded then begin
          if AView.ViewData.Rows[I].Expandable then begin
            AView.ViewData.Rows[I].Expand(False);
            bChanged:= True;
          end;
        end;
      end;
    end;
  until not bChanged;
end;

//*****************************************************************************
// expand group level ALevel... collapse all other levels.
// AView: View to modify
// ALevel: Level to expand
// expands all levels, then contracts all levels except ALevel
//*****************************************************************************
procedure ExpandViewGroups(AView: TcxGridTableView; ALevel: Integer);
var
  I: Integer;
begin
  AView.BeginUpdate;
  try
    AView.DataController.Groups.FullExpand;
    for I := AView.DataController.RowCount - 1 downto 0 do
      if AView.DataController.GetRowInfo(I).Level > ALevel then
        AView.DataController.Groups.ChangeExpanding(I, False, True);
  finally
    AView.EndUpdate;
  end;
end;


procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView);
var
  fsGridStream: TFileStream;
begin
  fsGridStream:= TFileStream.Create(RetrieveNetworkPath + SentGridView.Name + '.dat', fmCreate);
  SentGridView.StoreToStream(fsGridStream, [gsoUseFilter, gsoUseSummary]);
  FreeAndNil(fsGridStream);
end;

procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView; sPath: String);
var
  fsGridStream: TFileStream;
begin
  if sPath = '' then begin
    SaveGridConfiguration(SentGridView);
    exit;
  end;
  if RightStr(sPath, 1) <> '\' then
    sPath:= sPath + '\';

  fsGridStream:= TFileStream.Create(sPath + SentGridView.Name + '.dat', fmCreate);
  SentGridView.StoreToStream(fsGridStream, [gsoUseFilter, gsoUseSummary]);
  FreeAndNil(fsGridStream);
end;

procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView; sPath, sName: String);
var
  fsGridStream: TFileStream;
begin
  if sName = '' then begin
    SaveGridConfiguration(SentGridView, sPath);
    exit;
  end;
  sName:= ExtractFileName(sName);
  if ExtractFileExt(sName) = '' then
    sName:= sName + '.dat';  //default file extension.
  if RightStr(sPath, 1) <> '\' then
    sPath:= sPath + '\';

  fsGridStream:= TFileStream.Create(sPath + sName, fmCreate);
  SentGridView.StoreToStream(fsGridStream, [gsoUseFilter, gsoUseSummary]);
  FreeAndNil(fsGridStream);
end;

procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView); overload;
var
  fsGridStream: TFileStream;
begin
  SentGridView.DataController.Filter.Clear;
  try
    fsGridStream := TFileStream.Create(RetrieveNetworkPath + SentGridView.Name + '.dat', fmOpenRead);
    SentGridView.RestoreFromStream(fsGridStream, True, True, [gsoUseFilter, gsoUseSummary]);
    FreeAndNil(fsGridStream);
  except
    on EFOpenError do begin
      MessageDlg('Error opening grid configuration file.  This grid cannot be ' +
                'loaded.  Please report this error to the IT department for ' +
                'repair.', mtError, [mbOK],0);
    end;
  end;
end;

procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView; sPath: String); overload;
var
  fsGridStream: TFileStream;
begin
  if RightStr(sPath, 1) <> '\' then
    sPath:= sPath + '\';
  SentGridView.DataController.Filter.Clear;
  try
    fsGridStream := TFileStream.Create(sPath + SentGridView.Name + '.dat', fmOpenRead);
    SentGridView.RestoreFromStream(fsGridStream, True, True, [gsoUseFilter, gsoUseSummary]);
    FreeAndNil(fsGridStream);
  except
    on EFOpenError do begin
      MessageDlg('Error opening grid configuration file.  This grid cannot be ' +
                'loaded.  Please report this error to the IT department for ' +
                'repair.', mtError, [mbOK],0);
    end;
  end;
end;

procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView; sPath, sName: String);
var
  fsGridStream: TFileStream;
begin
  if sName = '' then begin
    LoadGridConfiguration(SentGridView, sPath);
    exit;
  end;

  sName:= ExtractFileName(sName);

  if RightStr(sPath, 1) <> '\' then
    sPath:= sPath + '\';
  SentGridView.DataController.Filter.Clear;
  try
    fsGridStream := TFileStream.Create(sPath + sName, fmOpenRead);
    SentGridView.RestoreFromStream(fsGridStream, True, True, [gsoUseFilter, gsoUseSummary]);
    FreeAndNil(fsGridStream);
  except
    on EFOpenError do begin
      MessageDlg('Error opening grid configuration file.  This grid cannot be ' +
                'loaded.  Please report this error to the IT department for ' +
                'repair.', mtError, [mbOK],0);
    end;
  end;
end;

procedure SaveGridToRegistry(SentGridView: TcxCustomGridTableView);
var
  sFormName,     //parent form's name
  sKey: String;  //registry key
  TempComponent: TComponent;
begin
  TempComponent:= SentGridView.Owner;
  while not (TempComponent is TForm) do
    TempComponent:= TempComponent.Owner;

  sFormName:= TempComponent.Name;

  sKey:= PCT_REGISTRY_ROOT + ExtractFileName(Application.ExeName) + '\' + sFormName + '\' +  SentGridView.Name;
  SentGridView.StoreToRegistry(skey, True, [gsoUseFilter, gsoUseSummary], SentGridView.Name);
end;

procedure LoadGridFromRegistry(SentGridView: TcxCustomGridTableView);
var
  sFormName,     //parent form's name
  sKey: String;  //registry key
  TempComponent: TComponent;
  RegKey: TRegistry;
begin
  TempComponent:= SentGridView.Owner;
  while not (TempComponent is TForm) do
    TempComponent:= TempComponent.Owner;

  sFormName:= TempComponent.Name;

  sKey:= PCT_REGISTRY_ROOT + ExtractFileName(Application.ExeName) + '\' + sFormName + '\' +  SentGridView.Name;
  //SentGridView.StoreToRegistry(skey, True, [gsoUseFilter, gsoUseSummary], 'Grid Info');
  RegKey:= TRegistry.Create;
  if RegKey.KeyExists(sKey) then
    SentGridView.RestoreFromRegistry(sKey, True, True,[gsoUseFilter, gsoUseSummary], SentGridView.Name)
  else
    MessageDlg('Cannot find grid configuration information.'+#13+#10+'Please restart your application to restore these settings.'+#13+#10+'If after restarting you continue to get this error, please'+#13+#10+'call the helpdesk at X 265 for assistance.', mtError, [mbOK], 0);

  RegKey.Free;
end;

procedure DeleteGridFromRegistry(SentGridView: TcxCustomGridTableView);
var
  sFormName,     //parent form's name
  sKey: String;  //registry key
  TempComponent: TComponent;
  RegKey: TRegistry;
begin
  TempComponent:= SentGridView.Owner;
  while not (TempComponent is TForm) do
    TempComponent:= TempComponent.Owner;

  sFormName:= TempComponent.Name;

  sKey:= PCT_REGISTRY_ROOT + ExtractFileName(Application.ExeName) + '\' + sFormName + '\' +  SentGridView.Name;
  RegKey:= TRegistry.Create;
  if RegKey.KeyExists(sKey) then
    RegKey.DeleteKey(sKey)
  else
    MessageDlg('Cannot find grid configuration information.'+#13+#10+'Please restart your application to restore these settings.'+#13+#10+'If after restarting you continue to get this error, please'+#13+#10+'call the helpdesk at X 265 for assistance.', mtError, [mbOK], 0);

  RegKey.Free;
end;


end.
