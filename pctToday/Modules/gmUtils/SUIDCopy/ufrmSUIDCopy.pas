unit ufrmSUIDCopy;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData,
  cxTextEdit, cxClasses, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.StrUtils, dxScrollbarAnnotations,
  Vcl.Menus;

type
  TfmSUIDCopy = class(TForm)
    qryFrom: TFDQuery;
    dsFrom: TDataSource;
    qryTo: TFDQuery;
    dsTo: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    pnlTo: TJvCaptionPanel;
    Splitter1: TSplitter;
    grdTo: TcxGrid;
    tvTo: TcxGridDBTableView;
    tvToSiteID: TcxGridDBColumn;
    tvToUserID: TcxGridDBColumn;
    tvToAppID: TcxGridDBColumn;
    tvToFormID: TcxGridDBColumn;
    tvToFormVer: TcxGridDBColumn;
    tvToUserSUID: TcxGridDBColumn;
    tvToLastChangeDt: TcxGridDBColumn;
    tvToLastChangeBy: TcxGridDBColumn;
    lvTo: TcxGridLevel;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtFromUser: TEdit;
    edtFromApp: TEdit;
    edtFromForm: TEdit;
    grdFrom: TcxGrid;
    tvFrom: TcxGridDBTableView;
    tvFromSiteID: TcxGridDBColumn;
    tvFromUserID: TcxGridDBColumn;
    tvFromAppID: TcxGridDBColumn;
    tvFromFormID: TcxGridDBColumn;
    tvFromFormVer: TcxGridDBColumn;
    tvFromUserSUID: TcxGridDBColumn;
    tvFromLastChangeDt: TcxGridDBColumn;
    tvFromLastChangeBy: TcxGridDBColumn;
    lvFrom: TcxGridLevel;
    FDCommand1: TFDCommand;
    MainMenu1: TMainMenu;
    Data1: TMenuItem;
    Refresh1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtToUserChange(Sender: TObject);
    procedure tvToUserSUIDStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvFromCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure edtFromAppKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtFromFormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtFromUserKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvToDblClick(Sender: TObject);
    procedure edtFromUserExit(Sender: TObject);
    procedure edtFromAppExit(Sender: TObject);
    procedure tvFromEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvToEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtFromFormExit(Sender: TObject);
    procedure Refresh1Click(Sender: TObject);
  private
    { Private declarations }
    slFromFilter, slToFilter: TStringList;
    sSUID: String;
    procedure FilterFromBinderMap(const aUser, aApp, aForm: String);
    procedure FilterToBinderMap(const aUser, aApp, aForm: String);
  public
    { Public declarations }
  end;

var
  fmSUIDCopy: TfmSUIDCopy;

implementation

{$R *.dfm}

uses udmSUID, ufrmCompareSUID;

procedure TfmSUIDCopy.edtFromAppExit(Sender: TObject);
begin
  if (Length(edtFromApp.Text) > 0) then
  begin
    FilterFromBinderMap(edtFromUser.Text, edtFromApp.Text, edtFromForm.Text);
  end;
end;

procedure TfmSUIDCopy.edtFromAppKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtFromApp.Text) > 0) then
  begin
    FilterFromBinderMap(edtFromUser.Text, edtFromApp.Text, edtFromForm.Text);
//    edtFromForm.SetFocus
  end;
end;

procedure TfmSUIDCopy.edtFromFormExit(Sender: TObject);
begin
  if (Length(edtFromForm.Text) > 0) then
  begin
    FilterFromBinderMap(edtFromUser.Text, edtFromApp.Text, edtFromForm.Text);
  end;
end;

procedure TfmSUIDCopy.edtFromFormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtFromForm.Text) > 0) then
    FilterFromBinderMap(edtFromUser.Text, edtFromApp.Text, edtFromForm.Text);
end;

procedure TfmSUIDCopy.edtFromUserExit(Sender: TObject);
begin
  if (Length(edtFromUser.Text) > 0) then
  begin
    FilterFromBinderMap(edtFromUser.Text, edtFromApp.Text, edtFromForm.Text);
  end;
end;

procedure TfmSUIDCopy.edtFromUserKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtFromUser.Text) > 0) then
  begin
    FilterFromBinderMap(edtFromUser.Text, edtFromApp.Text, edtFromForm.Text);
//    edtFromApp.SetFocus;
  end;
end;

procedure TfmSUIDCopy.edtToUserChange(Sender: TObject);
begin
  FilterToBinderMap(edtFromUser.Text, edtFromApp.Text, edtFromForm.Text);
end;

procedure TfmSUIDCopy.FilterFromBinderMap(const aUser, aApp, aForm: String);
var
  sFilter: String;
  I, iRecordID: Integer;
begin
  Screen.Cursor := crSQLWait;
  sFilter := '';
  sSUID := '';
  slFromFilter.Clear;
  if Length(Trim(aUser)) > 0 then slFromFilter.Append('Upper(UserID) LIKE '+UpperCase(QuotedStr(aUser+'%')));
  if Length(Trim(aApp)) > 0 then slFromFilter.Append('Upper(AppID) LIKE '+UpperCase(QuotedStr(aApp+'%')));
  if Length(Trim(aForm)) > 0 then slFromFilter.Append('Upper(FormID) LIKE '+UpperCase(QuotedStr(aForm+'%')));

  for I := 0 to slFromFilter.Count - 1 do
  begin
    sFilter := sFilter + slFromFilter.Strings[I] + ' AND ';
  end;
  qryFrom.Filter := Copy(sFilter,1, Length(sFilter) - 5);
  qryFrom.Filtered := Length(Trim(qryFrom.Filter)) > 0;

  if qryFrom.RecordCount = 1 then
  begin
    iRecordID := tvFrom.Controller.SelectedRecords[0].RecordIndex;
    FilterToBinderMap('', edtFromApp.Text, edtFromForm.Text);
    sSUID := qryFrom.FieldByName('UserSUID').AsString;
  end;
  qryFrom.Last;
  Screen.Cursor := crDefault;
end;

procedure TfmSUIDCopy.FilterToBinderMap(const aUser, aApp, aForm: String);
var
  sFilter: String;
  I, iRecordID: Integer;
begin
  sFilter := '';
  slToFilter.Clear;

  qryTo.Close;
  if not(qryTo.Active) then qryTo.Open();

  if Length(Trim(aUser)) > 0 then slToFilter.Append('Upper(UserID) LIKE '+UpperCase(QuotedStr(aUser+'%')));
  if Length(Trim(aApp)) > 0 then slToFilter.Append('Upper(AppID) LIKE '+UpperCase(QuotedStr(aApp+'%')));
  if Length(Trim(aForm)) > 0 then slToFilter.Append('Upper(FormID) LIKE '+UpperCase(QuotedStr(aForm+'%')));

  for I := 0 to slToFilter.Count - 1 do
  begin
    sFilter := sFilter + slToFilter.Strings[I] + ' AND ';
  end;
  qryTo.Filter := Copy(sFilter,1, Length(sFilter) - 5);
  qryTo.Filtered := Length(Trim(qryTo.Filter)) > 0;
end;

procedure TfmSUIDCopy.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  slFromFilter.Free;
  slToFilter.Free;
end;

procedure TfmSUIDCopy.FormCreate(Sender: TObject);
begin
  slFromFilter := TStringList.Create;
  slToFilter := TStringList.Create;
end;

procedure TfmSUIDCopy.FormShow(Sender: TObject);
begin
  qryFrom.Close;
  qryFrom.Open();
end;

procedure TfmSUIDCopy.Refresh1Click(Sender: TObject);
begin
  qryFrom.Close;
  qryFrom.Open();
end;

procedure TfmSUIDCopy.tvFromCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
begin
  iRecordID := tvFrom.Controller.SelectedRecords[0].RecordIndex;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;

    if AColumn.DataBinding.FieldName = 'UserID' then
    begin
      if not(VarIsNull(tvFrom.DataController.GetValue(iRecordID, tvFromUserID.Index))) then
      begin
        edtFromUser.Text := VarToStr(tvFrom.DataController.GetValue(iRecordID, tvFromUserID.Index));
        edtFromUser.SetFocus;
      end;
    end;

    if AColumn.DataBinding.FieldName = 'AppID' then
    begin
      if not(VarIsNull(tvFrom.DataController.GetValue(iRecordID, tvFromAppID.Index))) then
      begin
        edtFromApp.Text := VarToStr(tvFrom.DataController.GetValue(iRecordID, tvFromAppID.Index));
        edtFromApp.SetFocus;
      end;
    end;

    if AColumn.DataBinding.FieldName = 'FormID' then
    begin
      if not(VarIsNull(tvFrom.DataController.GetValue(iRecordID, tvFromFormID.Index))) then
      begin
        edtFromForm.Text := VarToStr(tvFrom.DataController.GetValue(iRecordID, tvFromFormID.Index));
        grdTo.SetFocus;
      end;
    end;
  end;
end;

procedure TfmSUIDCopy.tvFromEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfmSUIDCopy.tvToDblClick(Sender: TObject);
var
  frmCompareSUID: TfrmCompareSUID;
  iRecordID : Integer;
  FromUserID, FromAppID, FromFormID: String;
  ToUserID, ToAppID, ToFormID: String;
begin
  iRecordID := tvFrom.Controller.SelectedRecords[0].RecordIndex;
  FromUserID := VarToStr(tvFrom.DataController.GetValue(iRecordID, tvFromUserID.Index));
  FromAppID := VarToStr(tvFrom.DataController.GetValue(iRecordID, tvFromAppID.Index));
  FromFormID := VarToStr(tvFrom.DataController.GetValue(iRecordID, tvFromFormID.Index));

  iRecordID := tvTo.Controller.SelectedRecords[0].RecordIndex;
  ToUserID := VarToStr(tvTo.DataController.GetValue(iRecordID, tvToUserID.Index));
  ToAppID := VarToStr(tvTo.DataController.GetValue(iRecordID, tvToAppID.Index));
  ToFormID := VarToStr(tvTo.DataController.GetValue(iRecordID, tvToFormID.Index));

  frmCompareSUID := TfrmCompareSUID.Create(Self);
  try
    frmCompareSUID.FromUserID := FromUserID;
    frmCompareSUID.FromAppID := FromAppID;
    frmCompareSUID.FromFormID := FromFormID;
    frmCompareSUID.ToUserID := ToUserID;
    frmCompareSUID.ToAppID := ToAppID;
    frmCompareSUID.ToFormID := ToFormID;
    frmCompareSUID.ShowModal;
  finally
    frmCompareSUID.Release;
  end;
  FilterToBinderMap('', edtFromApp.Text, edtFromForm.Text);
  sSUID := qryFrom.FieldByName('UserSUID').AsString;
end;

procedure TfmSUIDCopy.tvToEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfmSUIDCopy.tvToUserSUIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ToSUID: String;
begin
  if not VarIsNull(ARecord.Values[AItem.Index]) then
  begin
    ToSUID := VarToStr(ARecord.Values[AItem.Index]);
    if (Length(sSUID) > 0) then
    begin
      if (CompareText(ToSUID, sSUID) = 0) then
        AStyle := dmSUID.stySame
      else
        AStyle := dmSUID.styDifferent;
    end;
  end;
end;

end.
