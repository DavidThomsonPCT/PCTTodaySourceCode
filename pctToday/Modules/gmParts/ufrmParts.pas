unit ufrmParts;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxDBLookupComboBox, cxCurrencyEdit,
  ActnList, DBClient, Provider, ADODB, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, cxPC, StdCtrls, ToolWin, cxTextEdit, cxGridExportLink, cxMemo,
  cxBlobEdit, cxCheckBox, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  Midaslib, dxScrollbarAnnotations, dxBarBuiltInMenu, Vcl.AppEvnts,
  System.UITypes;

type
  TfrmParts = class(TPCTSecureForm)
    pnlMain: TPanel;
    pcParts: TcxPageControl;
    datPart: TADODataSet;
    dspPart: TDataSetProvider;
    cdsPart: TClientDataSet;
    dsPart: TDataSource;
    qryConstructionType: TADODataSet;
    dsLKConstructionType: TDataSource;
    qryPartType: TADODataSet;
    dsLKPartType: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    grdPart: TcxGrid;
    tvPart: TcxGridDBTableView;
    lvPart: TcxGridLevel;
    pmChangeLog: TPopupMenu;
    ShowChangeLog1: TMenuItem;
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    btnConstructionType: TToolButton;
    ToolButton2: TToolButton;
    btnPartType: TToolButton;
    ToolButton1: TToolButton;
    btnViewLog: TToolButton;
    GroupBox1: TGroupBox;
    edtSearch: TEdit;
    tbBRidge: TToolButton;
    ToolButton5: TToolButton;
    qryFinishType: TADODataSet;
    dsFinishType: TDataSource;
    btnPartCategory: TToolButton;
    ToolButton6: TToolButton;
    qryPartCategory: TADODataSet;
    dsPartCategory: TDataSource;
    ToolButton4: TToolButton;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    ToolButton8: TToolButton;
    btnCalcs: TToolButton;
    ToolButton7: TToolButton;
    cbEdit: TCheckBox;
    tvPartPartID: TcxGridDBColumn;
    tvPartDescription: TcxGridDBColumn;
    tvPartConstructionTypeID: TcxGridDBColumn;
    tvPartPartTypeID: TcxGridDBColumn;
    tvPartPartCategoryID: TcxGridDBColumn;
    tvPartFinishTypeID: TcxGridDBColumn;
    tvPartDisplaySequence: TcxGridDBColumn;
    tvPartCalculated: TcxGridDBColumn;
    tvPartMaxValue: TcxGridDBColumn;
    tvPartIsPaintCan: TcxGridDBColumn;
    tvPartActive: TcxGridDBColumn;
    tvPartComments: TcxGridDBColumn;
    tvPartAddedComments: TcxGridDBColumn;
    tvPartRemovedComments: TcxGridDBColumn;
    datPartPartID: TAutoIncField;
    datPartDescription: TStringField;
    datPartConstructionTypeID: TIntegerField;
    datPartPartTypeID: TIntegerField;
    datPartPartCategoryID: TIntegerField;
    datPartFinishTypeID: TIntegerField;
    datPartDisplaySequence: TIntegerField;
    datPartCalculated: TStringField;
    datPartMaxValue: TIntegerField;
    datPartIsPaintCan: TBooleanField;
    datPartActive: TBooleanField;
    datPartComments: TMemoField;
    datPartAddedComments: TMemoField;
    datPartRemovedComments: TMemoField;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvPartCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnConstructionTypeClick(Sender: TObject);
    procedure btnPartTypeClick(Sender: TObject);
    procedure btnViewLogClick(Sender: TObject);
    procedure edtSearchChange(Sender: TObject);
    procedure ShowChangeLog1Click(Sender: TObject);
    procedure tbBRidgeClick(Sender: TObject);
    procedure btnPartCategoryClick(Sender: TObject);
    procedure cdsPartBeforePost(DataSet: TDataSet);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvPartCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnCalcsClick(Sender: TObject);
    procedure cbEditClick(Sender: TObject);
    procedure tvPartStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvPartDescriptionStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPartConstructionTypeIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPartPartTypeIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPartPartCategoryIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPartDisplaySequenceStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);

  private
    { Private declarations }
    sPartID : String;
    procedure FilterParts(const aSearch: String);
    procedure OpenDataSets;
    procedure PostChanges;
  public
    { Public declarations }
  end;

var
  frmParts: TfrmParts;

implementation

uses uGasBinder, udmParts, ufrmConstructionType, ufrmPartType,
  ufrmPartsChangeLog, ufrmPartsTasksBridge, ufrmPartCategory,
  ufrmPartCalculations;

{$R *.dfm}

procedure TfrmParts.acCancelExecute(Sender: TObject);
begin
  inherited;
  cdsPart.CancelUpdates;
end;

procedure TfrmParts.acSaveExecute(Sender: TObject);
begin
  inherited;
  if cdsPart.State in [dsEdit, dsInsert] then cdsPart.Post;
  if cdsPart.ChangeCount > 0 then cdsPart.ApplyUpdates(0);
  cdsPart.Refresh;
end;

procedure TfrmParts.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if (cdsPart.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsPart.ChangeCount > 0) or (cdsPart.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsPart.ChangeCount > 0) or (cdsPart.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmParts.btnCalcsClick(Sender: TObject);
begin
  inherited;
  PostChanges;
  try
    if frmPartCalculations = nil then
      Application.CreateForm(TfrmPartCalculations, frmPartCalculations);

    with frmPartCalculations do
    begin
      frmPartCalculations.PartID := StrToIntDef(sPartID,-1);
      frmPartCalculations.ShowModal;
  end;
  finally
    FreeAndNil(frmPartCalculations);
 end;
end;

procedure TfrmParts.btnConstructionTypeClick(Sender: TObject);
begin
  inherited;
  PostChanges;
  try
    if frmConstructionType = nil then
      Application.CreateForm(TfrmConstructionType, frmConstructionType);

    with frmConstructionType do
    begin
      frmConstructionType.ShowModal;
  end;
  finally
    FreeAndNil(frmConstructionType);
 end;
 OpenDataSets;
end;

procedure TfrmParts.btnPartTypeClick(Sender: TObject);
begin
  inherited;
  PostChanges;
  try
    if frmPartType = nil then
      Application.CreateForm(TfrmPartType, frmPartType);

    with frmPartType do
    begin
      frmPartType.ShowModal;
  end;
  finally
    FreeAndNil(frmPartType);
 end;
 OpenDataSets;
end;

procedure TfrmParts.btnViewLogClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmPartsChangeLog = nil then
    begin
      Application.CreateForm(TfrmPartsChangeLog, frmPartsChangeLog);
    end;
    frmPartsChangeLog.PartID := 0;
    frmPartsChangeLog.ShowModal;
  finally
    FreeAndNil(frmPartsChangeLog);
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmParts.cbEditClick(Sender: TObject);
begin
  inherited;
  cdsPart.ReadOnly := not(cbEdit.Checked);
end;

procedure TfrmParts.cdsPartBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please entry a Part Description.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmParts.edtSearchChange(Sender: TObject);
begin
  inherited;
  if Length(edtSearch.Text) > 0 then
  begin
    FilterParts(edtSearch.Text);
    cdsPart.Filtered := True;
  end
  else
    cdsPart.Filtered := False;
end;

procedure TfrmParts.FilterParts(const aSearch: String);
begin
  cdsPart.Filter := 'Upper(Description) LIKE ' + QuotedStr('%'+UpperCase(aSearch)+'%');
end;

procedure TfrmParts.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if cdsPart.State in [dsEdit, dsInsert] then cdsPart.Post;
  if cdsPart.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsPart.ApplyUpdates(0)
    else
      cdsPart.CancelUpdates;
  end;
end;

procedure TfrmParts.FormCreate(Sender: TObject);
begin
  FormRev := '1.0o';
  inherited;
end;

procedure TfrmParts.FormShow(Sender: TObject);
begin
  inherited;
  OpenDataSets;
end;

procedure TfrmParts.OpenDataSets;
begin
  qryConstructionType.Close;
  qryConstructionType.Open;

  qryPartType.Close;
  qryPartType.Open;

  qryFinishType.Close;
  qryFinishType.Open;

  qryPartCategory.Close;
  qryPartCategory.Open;

  cdsPart.Close;
  cdsPart.Open;
end;

procedure TfrmParts.PostChanges;
begin
  if cdsPart.State in [dsEdit, dsInsert] then cdsPart.Post;
  if cdsPart.ChangeCount > 0 then cdsPart.ApplyUpdates(0)
end;

procedure TfrmParts.ShowChangeLog1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmPartsChangeLog = nil then
    begin
      Application.CreateForm(TfrmPartsChangeLog, frmPartsChangeLog);
    end;
    frmPartsChangeLog.PartID := cdsPart.FieldByName('PartID').AsInteger;
    frmPartsChangeLog.ShowModal;
  finally
    FreeAndNil(frmPartsChangeLog);
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmParts.tbBRidgeClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmPartsTasksBridge = nil then
    begin
      Application.CreateForm(TfrmPartsTasksBridge, frmPartsTasksBridge);
    end;
    frmPartsTasksBridge.ShowModal;
  finally
    FreeAndNil(frmPartsTasksBridge);
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmParts.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdPart, False, True, True, 'xls');
  end;
end;

procedure TfrmParts.btnPartCategoryClick(Sender: TObject);
begin
  inherited;
  PostChanges;
  try
    if frmPartType = nil then
      Application.CreateForm(TfrmPartCategory, frmPartCategory);

    with frmPartCategory do
    begin
      frmPartCategory.ShowModal;
  end;
  finally
    FreeAndNil(frmPartCategory);
 end;
 OpenDataSets;
end;

procedure TfrmParts.tvPartCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
begin
  inherited;
  if tvPart.Controller.SelectedRowCount > 0 then
  begin
    iRecordID := tvPart.Controller.SelectedRecords[0].RecordIndex;
    sPartID   := tvPart.DataController.GetValue(iRecordID, tvPartPartID.Index);
  end;
end;

procedure TfrmParts.tvPartConstructionTypeIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  OldValue, NewValue: TcxCustomGridTableItem;
  sOldValue, sNewValue: String;
begin
  inherited;
  OldValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('OldConstructionTypeID');
  NewValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('ConstructionTypeID');

  if (OldValue <> nil) and (NewValue <> nil) then
  begin
    sOldValue := VarToStr(ARecord.Values[OldValue.Index]);
    sNewValue := VarToStr(ARecord.Values[NewValue.Index]);

    if (sOldValue <> sNewValue) then aStyle := dmParts.styChanged;
  end;
end;

procedure TfrmParts.tvPartCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmParts.tvPartDescriptionStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  OldValue, NewValue: TcxCustomGridTableItem;
  sOldValue, sNewValue: String;
begin
  inherited;
  OldValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('OldDescription');
  NewValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('Description');

  if (OldValue <> nil) and (NewValue <> nil) then
  begin
    sOldValue := VarToStr(ARecord.Values[OldValue.Index]);
    sNewValue := VarToStr(ARecord.Values[NewValue.Index]);

    if (sOldValue <> sNewValue) then aStyle := dmParts.styChanged;
  end;
end;

procedure TfrmParts.tvPartDisplaySequenceStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  OldValue, NewValue: TcxCustomGridTableItem;
  sOldValue, sNewValue: String;
begin
  inherited;
  OldValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('OldDisplaySequence');
  NewValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('DisplaySequence');

  if (OldValue <> nil) and (NewValue <> nil) then
  begin
    sOldValue := VarToStr(ARecord.Values[OldValue.Index]);
    sNewValue := VarToStr(ARecord.Values[NewValue.Index]);

    if (sOldValue <> sNewValue) then aStyle := dmParts.styChanged;
  end
end;

procedure TfrmParts.tvPartPartCategoryIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  OldValue, NewValue: TcxCustomGridTableItem;
  sOldValue, sNewValue: String;
begin
  inherited;
  OldValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('OldPartCategoryID');
  NewValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('PartCategoryID');

  if (OldValue <> nil) and (NewValue <> nil) then
  begin
    sOldValue := VarToStr(ARecord.Values[OldValue.Index]);
    sNewValue := VarToStr(ARecord.Values[NewValue.Index]);

    if (sOldValue <> sNewValue) then aStyle := dmParts.styChanged;
  end;
end;

procedure TfrmParts.tvPartPartTypeIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  OldValue, NewValue: TcxCustomGridTableItem;
  sOldValue, sNewValue: String;
begin
  inherited;
  OldValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('OldPartTypeID');
  NewValue := (Sender as TcxGridDBTableView).GetColumnByFieldName('PartTypeID');

  if (OldValue <> nil) and (NewValue <> nil) then
  begin
    sOldValue := VarToStr(ARecord.Values[OldValue.Index]);
    sNewValue := VarToStr(ARecord.Values[NewValue.Index]);

    if (sOldValue <> sNewValue) then aStyle := dmParts.styChanged;
  end;
end;

procedure TfrmParts.tvPartStylesGetContentStyle(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
  var AStyle: TcxStyle);
var
  ActiveColumn: TcxCustomGridTableItem;
begin
  inherited;
  ActiveColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Active');
  if (ActiveColumn <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[ActiveColumn.Index])) = 'FALSE') then
      aStyle := dmParts.styInactive;
  end;
end;

end.
