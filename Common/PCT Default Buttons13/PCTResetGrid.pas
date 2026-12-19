unit PCTResetGrid;

interface

uses
  Windows, Messages, SysUtils, Classes, Controls, ToolWin, ComCtrls, cxGrid,
  cxGridCustomTableView, cxGridDBTableView, cxGridTableView, dialogs, DB,
  cxVariants, uPCTGridOperations;

type
  TResetKind = (rkNone, rkCollapseAll, rkExpandAll, rkSaveSettings);
  TStorageOption = (soFile, soRegistry);

  TPCTResetGrid = class(TToolButton)
  private
    { Private declarations }
    FcxGrid: TcxGrid;
    FFileLocation: String;
    FAfterReset: TResetKind;
    FStoredLocation: TStorageOption;
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    procedure Click; override;
  published
    { Published declarations }
    property GridLink: TcxGrid read FcxGrid write FcxGrid;
    property FileLocation: String read FFileLocation write FFileLocation;
    property AfterReset: TResetKind read FAfterReset write FAfterReset Default rkCollapseAll;
    property StoredLocation: TStorageOption read FStoredLocation write FStoredLocation Default soRegistry;
  end;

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

  TpctGridStatus = class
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

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PCT Components', [TPCTResetGrid]);
end;

{ PCTRefreshButton }

procedure TPCTResetGrid.Click;
var
  FGridStatus: TpctGridStatus;
begin
  FGridStatus := nil;

  if FcxGrid = nil then begin
    MessageDlg('No grid specified',mtError,[mbOK],0);
    exit;
  end;

  if FcxGrid.FocusedView = nil then
    exit;

  try
    FGridStatus:= TpctGridStatus.Create(TcxGridDBTableView(FcxGrid.FocusedView));

    with TcxGridDBTableView(FcxGrid.FocusedView).DataController.DataSet do begin
      if (State = dsEdit) or (State = dsInsert) then begin
        MessageDlg('Please finish making changes to the grid and post your data before restoring the grid''s default view.', mtError, [mbOK], 0);
        exit;
      end;
    end;


    LoadGridFromRegistry(TcxCustomGridTableView(FcxGrid.FocusedView));

    case FAfterReset of
      rkNone: exit;
      rkCollapseAll: TcxGridDBTableView(FcxGrid.FocusedView).ViewData.Collapse(True);
      rkExpandAll: TcxGridDBTableView(FcxGrid.FocusedView).ViewData.Expand(True);
      rkSaveSettings: FGridStatus.Restore(TcxGridDBTableView(FcxGrid.FocusedView));
    end;

  finally
    if FGridStatus <> nil then
      FGridStatus.Free;
  end;
  inherited;
end;

constructor TPCTResetGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ShowHint:= True;
  Hint:= 'Reset Grid to Default View';
  FAfterReset:= rkCollapseAll;  //defualt to collapse all groups.
  FStoredLocation:= soRegistry;
end;

{ TRecordInfos }

function TRecordInfos.GetItem(Index: Integer): TRecordInfo;
begin
  Result := TRecordInfo(inherited Items[Index]);
end;

procedure TRecordInfos.Notify(Ptr: Pointer; Action: TListNotification);
begin
  if Action in [lnExtracted, lnDeleted] then
    FreeAndNil(TRecordInfo(Ptr));
end;

{ TcxGridStatus }

constructor TpctGridStatus.Create(AGridView: TcxGridDBTableView);
begin
  GroupRecords := TRecordInfos.Create;
  SelectedRecords := TRecordInfos.Create;
  SaveGridViewSelection(AGridView);
  SaveGridViewExpanded(AGridView);
  SaveGridViewTopFocusedRecords(AGridView);
end;

destructor TpctGridStatus.Destroy;
begin
  FreeAndNil(GroupRecords);
  FreeAndNil(SelectedRecords);
  inherited;
end;

function TpctGridStatus.FindRecordEx(AView: TcxGridDBTableView;
  RecordInfo: TRecordInfo): TcxCustomGridRecord;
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

procedure TpctGridStatus.LoadGridViewExpanded(AView: TcxGridDBTableView);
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

procedure TpctGridStatus.LoadGridViewSelection(AView: TcxGridDBTableView);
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

procedure TpctGridStatus.LoadGridViewTopFocusedRecords(
  AView: TcxGridDBTableView);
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

procedure TpctGridStatus.Restore(AGridView: TcxGridDBTableView);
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

procedure TpctGridStatus.SaveGridViewExpanded(AView: TcxGridDBTableView);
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

procedure TpctGridStatus.SaveGridViewSelection(AView: TcxGridDBTableView);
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

procedure TpctGridStatus.SaveGridViewTopFocusedRecords(
  AView: TcxGridDBTableView);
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

function TpctGridStatus.SaveRecord(AView: TcxGridDBTableView;
  GridRecord: TcxCustomGridRecord): TRecordInfo;
begin
  Result := TRecordInfo.Create;
  Result.KeyValues :=
    AView.DataController.GetRecordId(GridRecord.RecordIndex);
  Result.ALevel := GridRecord.Level;
end;

end.
