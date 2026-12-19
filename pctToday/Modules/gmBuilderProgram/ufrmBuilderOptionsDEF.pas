unit ufrmBuilderOptionsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit, cxDBEdit,
  cxLabel, Vcl.StdCtrls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCheckBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, dxmdaset, Vcl.ToolWin,
  Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, System.Types, cxCurrencyEdit,
  cxDBLookupComboBox, System.UITypes, Vcl.ComCtrls, PCTResetGrid, PCTExpandAll,
  PCTCollapseAll, PCTRefreshButton, Vcl.Buttons, cxGridExportLink, cxCalendar;

type
  TfrmBuilderOptionsDEF = class(TForm)
    pnlCompany: TPanel;
    pnlBuilder: TPanel;
    Splitter1: TSplitter;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtDescription: TcxDBTextEdit;
    edtBuilderName: TcxDBTextEdit;
    qryBuilderProgram: TFDQuery;
    dsBuilderProgram: TDataSource;
    Label2: TLabel;
    qryCompanyOptions: TFDQuery;
    qryCompanyOptionsSelected: TBooleanField;
    dsCompanyOptions: TDataSource;
    grdCompany: TcxGrid;
    tvCompany: TcxGridDBTableView;
    lvCompany: TcxGridLevel;
    grdBuilder: TcxGrid;
    tvBuilder: TcxGridDBTableView;
    lvBuilder: TcxGridLevel;
    btnAssign: TButton;
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datBuilderOptions: TFDQuery;
    dsBuilderOptions: TDataSource;
    qryOptionsLookup: TFDQuery;
    qryCompanyOptionsID: TFDAutoIncField;
    qryCompanyOptionsOptionCode: TStringField;
    qryCompanyOptionsDescription: TStringField;
    qryCompanyOptionsGeneralCategoryID: TIntegerField;
    qryCompanyOptionsMainCategoryID: TIntegerField;
    qryCompanyOptionsSubCategoryID: TIntegerField;
    qryCompanyOptionsBuilderSubCategoryID: TIntegerField;
    qryCompanyOptionsLevelID: TIntegerField;
    qryCompanyOptionsSubSort: TIntegerField;
    qryCompanyOptionsSortedSubCategory: TWideStringField;
    qryCompanyOptionsSortedMainCategory: TWideStringField;
    qryCompanyOptionsAlreadySelected: TBooleanField;
    qryCompanyOptionsUsed: TIntegerField;
    tvCompanySelected: TcxGridDBColumn;
    tvCompanyID: TcxGridDBColumn;
    tvCompanyOptionCode: TcxGridDBColumn;
    tvCompanyDescription: TcxGridDBColumn;
    tvCompanyGeneralCategoryID: TcxGridDBColumn;
    tvCompanyMainCategoryID: TcxGridDBColumn;
    tvCompanySubCategoryID: TcxGridDBColumn;
    tvCompanyBuilderSubCategoryID: TcxGridDBColumn;
    tvCompanyLevelID: TcxGridDBColumn;
    tvCompanySubSort: TcxGridDBColumn;
    tvCompanySortedMainCategory: TcxGridDBColumn;
    tvBuilderID: TcxGridDBColumn;
    tvBuilderProgramID: TcxGridDBColumn;
    tvBuilderOptionCode: TcxGridDBColumn;
    tvBuilderDescription: TcxGridDBColumn;
    tvBuilderMainCategory: TcxGridDBColumn;
    tvBuilderBuilderSubCategoryID: TcxGridDBColumn;
    tvBuilderOptionID: TcxGridDBColumn;
    Panel1: TPanel;
    Panel2: TPanel;
    PCTResetGrid1: TPCTResetGrid;
    ToolBar1: TToolBar;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolBar2: TToolBar;
    PCTRefreshButton2: TPCTRefreshButton;
    PCTCollapseAll2: TPCTCollapseAll;
    PCTExpandAll2: TPCTExpandAll;
    btnBuilderSubCategories: TButton;
    tvCompanyAlreadySelected: TcxGridDBColumn;
    tvCompanyCalcUsed: TcxGridDBColumn;
    qryCompanyOptionsCalcUsed: TIntegerField;
    tvCompanyUsed: TcxGridDBColumn;
    tvCompanyGeneralCategory: TcxGridDBColumn;
    tvCompanyMainCategory: TcxGridDBColumn;
    tvBuilderGeneralCategory: TcxGridDBColumn;
    tvBuilderSubCategory: TcxGridDBColumn;
    SpeedButton1: TSpeedButton;
    SaveDialog1: TSaveDialog;
    qryCompanyOptionsGeneralCategory: TStringField;
    qryCompanyOptionsMainCategory: TStringField;
    qryCompanyOptionsSubCategory: TStringField;
    qryCompanyOptionsInActiveDate: TSQLTimeStampField;
    tvCompanyInActiveDate: TcxGridDBColumn;
    tvBuilderCompanyOptionCode: TcxGridDBColumn;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    tvBuilderInactiveDate: TcxGridDBColumn;
    datBuilderOptionsID: TFDAutoIncField;
    datBuilderOptionsProgramID: TIntegerField;
    datBuilderOptionsOptionID: TIntegerField;
    datBuilderOptionsOptionCode: TStringField;
    datBuilderOptionsDescription: TStringField;
    datBuilderOptionsBuilderSubCategoryID: TIntegerField;
    datBuilderOptionsLoggedDate: TSQLTimeStampField;
    datBuilderOptionsLoggedBy: TStringField;
    datBuilderOptionsGeneralCategory: TStringField;
    datBuilderOptionsMainCategory: TStringField;
    datBuilderOptionsSubCategory: TStringField;
    datBuilderOptionsCompanyOptionCode: TStringField;
    qryGetCompanyOptionID: TFDQuery;
    tvBuilderCategoriesID: TcxGridDBColumn;
    datBuilderOptionsCategoriesID: TIntegerField;
    datBuilderOptionsInactiveDate: TDateField;
    qryBuilderSubCategories: TFDQuery;
    dsBuilderSubCategories: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure tvCompanyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCompanyMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvCompanyStartDrag(Sender: TObject;
      var DragObject: TDragObject);
    procedure tvBuilderDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure tvBuilderDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure btnAssignClick(Sender: TObject);
    procedure tvBuilderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datBuilderOptionsNewRecord(DataSet: TDataSet);
    procedure tvCompanySortedMainCategoryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnBuilderSubCategoriesClick(Sender: TObject);
    procedure tvBuilderDblClick(Sender: TObject);
    procedure qryCompanyOptionsAfterOpen(DataSet: TDataSet);
    procedure datBuilderOptionsAfterDelete(DataSet: TDataSet);
    procedure SpeedButton1Click(Sender: TObject);
  private
    FProgramID: integer;
    ClickPoint: TPoint;
    FUserID: String;
    procedure SaveBuilderOptions;
    procedure SetSelected;
    { Private declarations }
  public
    { Public declarations }
    property ProgramID: integer read FProgramID write FProgramID;
    property UserID: String read FUserID write FUserID;
  end;

type
  TcxDragCellControlObject = class(TcxDragControlObject)
  public
    DragRecord: Integer;
    DragItem: Integer;
  end;

var
  frmBuilderOptionsDEF: TfrmBuilderOptionsDEF;

implementation

{$R *.dfm}

uses udmBuilderProgram, ufrmBuilderOptionSubCategories, ufrmBuilderOptionChoicesDEF;

procedure TfrmBuilderOptionsDEF.acCancelExecute(Sender: TObject);
begin
  datBuilderOptions.Cancel;
  datBuilderOptions.CancelUpdates;
  qryCompanyOptions.Close;
  qryCompanyOptions.ParamByName('ProgramID').AsInteger := FProgramID;
  qryCompanyOptions.Open();
end;

procedure TfrmBuilderOptionsDEF.acSaveExecute(Sender: TObject);
begin
  if datBuilderOptions.State in [dsEdit, dsinsert] then datBuilderOptions.Post;
  SaveBuilderOptions;
  qryCompanyOptions.Close;
  qryCompanyOptions.ParamByName('ProgramID').AsInteger := FProgramID;
  qryCompanyOptions.Open();
end;

procedure TfrmBuilderOptionsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datBuilderOptions.Active and ((datBuilderOptions.State in [dsEdit, dsInsert]) or (datBuilderOptions.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBuilderOptionsDEF.btnAssignClick(Sender: TObject);
var
  sLastID: string;
begin
  qryCompanyOptions.DisableControls;
  qryCompanyOptions.Filter := 'Selected = TRUE';
  qryCompanyOptions.Filtered := True;
  qryCompanyOptions.First;
  while not qryCompanyOptions.eof do
  begin
    datBuilderOptions.Append;
    datBuilderOptions.FieldByName('OptionID').AsInteger := qryCompanyOptions.FieldByName('ID').AsInteger;
    datBuilderOptions.FieldByName('OptionCode').AsString := qryCompanyOptions.FieldByName('OptionCode').AsString;
    datBuilderOptions.FieldByName('Description').AsString := qryCompanyOptions.FieldByName('Description').AsString;
//    datBuilderOptions.FieldByName('GeneralCategoryID').AsInteger := qryCompanyOptions.FieldByName('GeneralCategoryID').AsInteger;
//    datBuilderOptions.FieldByName('MainCategoryID').AsInteger := qryCompanyOptions.FieldByName('MainCategoryID').AsInteger;
//    datBuilderOptions.FieldByName('SubCategoryID').AsInteger := qryCompanyOptions.FieldByName('SubCategoryID').AsInteger;
    datBuilderOptions.FieldByName('BuilderSubCategoryID').AsInteger := qryCompanyOptions.FieldByName('SubCategoryID').AsInteger;
    datBuilderOptions.FieldByName('LevelID').AsInteger := qryCompanyOptions.FieldByName('LevelID').AsInteger;
    datBuilderOptions.Post;
    sLastID := qryCompanyOptions.FieldByName('ID').AsString;

    qryCompanyOptions.Next;
  end;

  qryCompanyOptions.Filtered := False;
  qryCompanyOptions.First;
  while not qryCompanyOptions.eof do
  begin
    qryCompanyOptions.Edit;
    qryCompanyOptions.FieldByName('Selected').Clear;
    qryCompanyOptions.FieldByName('CalcUsed').AsInteger := 0;
    qryCompanyOptions.Next;
  end;
  qryCompanyOptions.First;

  datBuilderOptions.DisableControls;
  datBuilderOptions.First;
  while not datBuilderOptions.eof do
  begin
    if qryCompanyOptions.Locate('ID',datBuilderOptions.FieldByName('OptionID').AsInteger,[]) then
    begin
      qryCompanyOptions.Edit;
      qryCompanyOptions.FieldByName('CalcUsed').AsInteger := qryCompanyOptions.FieldByName('CalcUsed').AsInteger + 1;
      qryCompanyOptions.Post;
    end;
    datBuilderOptions.Next;
  end;
  datBuilderOptions.First;
  datBuilderOptions.EnableControls;

  tvCompany.DataController.Search.Locate(tvCompanyID.Index, sLastID);
  qryCompanyOptions.EnableControls;
end;

procedure TfrmBuilderOptionsDEF.btnBuilderSubCategoriesClick(Sender: TObject);
var
  frmBuilderOptionSubCategories: TfrmBuilderOptionSubCategories;
begin
  frmBuilderOptionSubCategories := TfrmBuilderOptionSubCategories.Create(self);
  try
    frmBuilderOptionSubCategories.BuilderID := qryBuilderProgram.FieldByName('BuilderID').AsInteger;
    frmBuilderOptionSubCategories.ShowModal;
  finally
    frmBuilderOptionSubCategories.Release;
  end;
end;

procedure TfrmBuilderOptionsDEF.datBuilderOptionsAfterDelete(DataSet: TDataSet);
begin
  qryCompanyOptions.DisableControls;
  qryCompanyOptions.Filtered := False;
  qryCompanyOptions.First;
  while not qryCompanyOptions.eof do
  begin
    qryCompanyOptions.Edit;
    qryCompanyOptions.FieldByName('CalcUsed').AsInteger := 0;
    qryCompanyOptions.Next;
  end;
  qryCompanyOptions.First;

  datBuilderOptions.DisableControls;
  datBuilderOptions.First;
  while not datBuilderOptions.eof do
  begin
    if qryCompanyOptions.Locate('ID',datBuilderOptions.FieldByName('OptionID').AsInteger,[]) then
    begin
      qryCompanyOptions.Edit;
      qryCompanyOptions.FieldByName('CalcUsed').AsInteger := qryCompanyOptions.FieldByName('CalcUsed').AsInteger + 1;
      qryCompanyOptions.Post;
    end;
    datBuilderOptions.Next;
  end;
  datBuilderOptions.First;
  datBuilderOptions.EnableControls;
  qryCompanyOptions.EnableControls;
end;

procedure TfrmBuilderOptionsDEF.datBuilderOptionsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProgramID').AsInteger := FProgramID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmBuilderOptionsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datBuilderOptions.State in [dsEdit, dsinsert]) then datBuilderOptions.Post;

  if datBuilderOptions.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveBuilderOptions;
    end
    else
    begin
      datBuilderOptions.CancelUpdates;
    end;
  end;
end;

procedure TfrmBuilderOptionsDEF.FormShow(Sender: TObject);
begin
  tvCompany.DataController.Filter.BeginUpdate;
  try
    tvCompany.DataController.Filter.Root.Clear;
    tvCompany.DataController.Filter.Root.AddItem(tvCompanyInActiveDate, foEqual, Null, 'Active');
  finally
    tvCompany.DataController.Filter.Active := True;
    tvCompany.DataController.Filter.EndUpdate;
  end;

//  tvBuilder.DataController.Filter.BeginUpdate;
//  try
//    tvBuilder.DataController.Filter.Root.Clear;
//    tvBuilder.DataController.Filter.Root.AddItem(tvBuilderInactiveDate, foEqual, Null, 'Active');
//  finally
//    tvBuilder.DataController.Filter.Active := True;
//    tvBuilder.DataController.Filter.EndUpdate;
//  end;

  qryCompanyOptions.Close;
  qryCompanyOptions.ParamByName('ProgramID').AsInteger := FProgramID;
  qryCompanyOptions.Open();


  qryOptionsLookup.Close;
  qryOptionsLookup.Open();

  qryGetCompanyOptionID.Close;
  qryGetCompanyOptionID.Open();

  qryBuilderProgram.Close;
  qryBuilderProgram.ParamByName('ProgramID').AsInteger := FProgramID;
  qryBuilderProgram.Open();

  qryCategories.Close;
  qryCategories.Open();

  datBuilderOptions.Close;
  datBuilderOptions.ParamByName('ProgramID').AsInteger := FProgramID;
  datBuilderOptions.Open();

  qryBuilderSubCategories.Close;
  qryBuilderSubCategories.ParamByName('BuilderID').AsInteger := qryBuilderProgram.FieldByName('BuilderID').AsInteger;
  qryBuilderSubCategories.Open();

  SetSelected;
end;

procedure TfrmBuilderOptionsDEF.qryCompanyOptionsAfterOpen(DataSet: TDataSet);
begin
  DataSet.DisableControls;
  DataSet.First;
  while not DataSet.eof do
  begin
    DataSet.Edit;
    DataSet.FieldByName('CalcUsed').AsInteger := DataSet.FieldByName('Used').AsInteger;
    DataSet.Post;
    DataSet.Next;
  end;
  DataSet.First;
  DataSet.EnableControls;
end;

procedure TfrmBuilderOptionsDEF.SaveBuilderOptions;
var
  iErrors: integer;
begin
  if datBuilderOptions.State in [dsEdit, dsInsert] then datBuilderOptions.Post;
  if datBuilderOptions.ChangeCount > 0 then
  begin
    dmBuilderProgram.conMPCS.StartTransaction;
    iErrors := datBuilderOptions.ApplyUpdates;
    if iErrors = 0 then
    begin
      datBuilderOptions.CommitUpdates;
      dmBuilderProgram.conMPCS.Commit;
    end
    else
    dmBuilderProgram.conMPCS.Rollback;
  end;
end;

procedure TfrmBuilderOptionsDEF.SetSelected;
begin
  datBuilderOptions.DisableControls;
  qryCompanyOptions.DisableControls;
  datBuilderOptions.First;
  while not datBuilderOptions.eof do
  begin
    if qryCompanyOptions.Locate('ID',datBuilderOptions.FieldByName('OptionID').AsInteger,[]) then
    begin
      qryCompanyOptions.Edit;
      qryCompanyOptions.FieldByName('AlreadySelected').AsBoolean := True;
      qryCompanyOptions.Post;
    end;
    datBuilderOptions.Next;
  end;
  datBuilderOptions.First;
  qryCompanyOptions.First;
  datBuilderOptions.EnableControls;
  qryCompanyOptions.EnableControls;
end;

procedure TfrmBuilderOptionsDEF.SpeedButton1Click(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdBuilder, False, True, True, 'xls');
  end;
end;

procedure TfrmBuilderOptionsDEF.tvBuilderDblClick(Sender: TObject);
var
  iRecordID: integer;
  sBuilderOptionsID, sOptionID: String;
  frmBuilderOptionChoicesDEF : TfrmBuilderOptionChoicesDEF;
begin

  if datBuilderOptions.State in [dsEdit, dsinsert] then
  begin
    MessageDlg('Please Save/Cancel Changes before continuing.', mtError, [mbOK], 0);
    Exit;
  end;

  if tvBuilder.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvBuilder.Controller.SelectedRecords[0].RecordIndex;
  sBuilderOptionsID := VarToStr(tvBuilder.DataController.GetValue(iRecordID, tvBuilderID.Index));
  sOptionID := VarToStr(tvBuilder.DataController.GetValue(iRecordID, tvBuilderOptionID.Index));

  frmBuilderOptionChoicesDEF := TfrmBuilderOptionChoicesDEF.Create(self);
  try
    frmBuilderOptionChoicesDEF.BuilderOptionsID := StrToIntDef(sBuilderOptionsID,0);
    frmBuilderOptionChoicesDEF.ShowModal;
  finally
    frmBuilderOptionChoicesDEF.Release;
    datBuilderOptions.Close;
    datBuilderOptions.ParamByName('ProgramID').AsInteger := FProgramID;
    datBuilderOptions.Open();
  end;
end;

procedure TfrmBuilderOptionsDEF.tvBuilderDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  SourceView : TcxCustomGridView;
  iOptionID: integer;
begin
  ClickPoint := Point(X, Y);

  with Source as TcxDragCellControlObject do
  begin
    // Obtaining the source Grid View
    SourceView := (Control as TcxGridSite).GridView;
    // Obtaining the source cell value
    // (Sender as TcxTextEdit).Text := SourceView.DataController.DisplayTexts[DragRecord, DragItem];
    iOptionID := StrToIntDef(VarToStr(SourceView.DataController.DisplayTexts[DragRecord, DragItem]),0);
    if qryGetCompanyOptionID.Locate('ID',iOptionID,[]) then
    begin
      datBuilderOptions.Append;
      datBuilderOptions.FieldByName('OptionID').AsInteger := qryGetCompanyOptionID.FieldByName('ID').AsInteger;
      datBuilderOptions.FieldByName('OptionCode').AsString := qryGetCompanyOptionID.FieldByName('OptionCode').AsString;
      datBuilderOptions.FieldByName('Description').AsString := qryGetCompanyOptionID.FieldByName('Description').AsString;
      datBuilderOptions.FieldByName('CategoriesID').AsInteger := qryGetCompanyOptionID.FieldByName('CategoriesID').AsInteger;
      datBuilderOptions.Post;
    end;
  end;

  if qryCompanyOptions.Locate('ID',iOptionID,[]) then
  begin
    qryCompanyOptions.Edit;
    qryCompanyOptions.FieldByName('CalcUsed').AsInteger := qryCompanyOptions.FieldByName('CalcUsed').AsInteger + 1;
    qryCompanyOptions.Post;
  end;
end;

procedure TfrmBuilderOptionsDEF.tvBuilderDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := (Source is TcxDragCellControlObject);
end;

procedure TfrmBuilderOptionsDEF.tvBuilderEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvBuilderBuilderSubCategoryID) or
      (AItem = tvBuilderOptionCode) or
       (AItem = tvBuilderDescription) then
    AAllow := True;
end;

procedure TfrmBuilderOptionsDEF.tvCompanyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvCompanySelected then AAllow := True;
end;

procedure TfrmBuilderOptionsDEF.tvCompanyMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ClickPoint := Point(X, Y);
end;

procedure TfrmBuilderOptionsDEF.tvCompanySortedMainCategoryGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iPos: integer;
begin
  iPos := Pos('|',AText);
  AText := Copy(AText,iPos+1,Length(AText) - iPos);
end;

procedure TfrmBuilderOptionsDEF.tvCompanyStartDrag(Sender: TObject;
  var DragObject: TDragObject);
var
  AHitTest: TcxCustomGridHitTest;
  View: TcxGridDBTableView;
  AnotherColumn: TcxGridColumn;
begin
  // To determine over which area the cursor is positioned when drag-and-drop is started
  AHitTest := (Sender as TcxGridSite).GridView.ViewInfo.GetHitTest(ClickPoint);

  if AHitTest.HitTestCode = htCell then // Record is being dragged
  begin
    // Creating a custom Drag Object
    DragObject := TcxDragCellControlObject.Create(Sender as TControl);
    with (DragObject as TcxDragCellControlObject) do
    begin
      View := grdCompany.FocusedView as TcxGridDBTableView;
      AnotherColumn := View.GetColumnByFieldName('ID');
      DragRecord := TcxGridRecordCellHitTest(AHitTest).GridRecord.RecordIndex;  // Drag record index
//      DragItem := TcxGridRecordCellHitTest(AHitTest).Item.Index;  // Drag item index
      DragItem := AnotherColumn.Index;
    end;
  end;
end;

end.
