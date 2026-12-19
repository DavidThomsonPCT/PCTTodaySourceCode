unit ufrmProjectProgramDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCheckBox,
  cxCurrencyEdit, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  PCTExpandAll, PCTCollapseAll, PCTRefreshButton, Vcl.ComCtrls, PCTResetGrid,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  cxDBLookupComboBox, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxDBEdit, cxLabel, cxCalendar, System.Types, Vcl.Buttons,
  cxGridExportLink, System.UITypes, cxImageComboBox, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit;

type
  TfrmProjectProgramDEF = class(TForm)
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    pnlBuilder: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    btnAssign: TButton;
    Panel1: TPanel;
    PCTResetGrid1: TPCTResetGrid;
    ToolBar1: TToolBar;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    grdBuilder: TcxGrid;
    tvBuilder: TcxGridDBTableView;
    lvBuilder: TcxGridLevel;
    Splitter1: TSplitter;
    pnlProject: TPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    Panel2: TPanel;
    ToolBar2: TToolBar;
    PCTRefreshButton2: TPCTRefreshButton;
    PCTCollapseAll2: TPCTCollapseAll;
    PCTExpandAll2: TPCTExpandAll;
    grdProject: TcxGrid;
    tvProject: TcxGridDBTableView;
    lvProject: TcxGridLevel;
    cxLabel1: TcxLabel;
    edtBuilderName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtProgramName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    qryBuilderOptions: TFDQuery;
    dsBuilderOptions: TDataSource;
    qryBuilderProgram: TFDQuery;
    dsBuilderProgram: TDataSource;
    tvBuilderID: TcxGridDBColumn;
    tvBuilderProgramID: TcxGridDBColumn;
    tvBuilderOptionID: TcxGridDBColumn;
    tvBuilderOptionCode: TcxGridDBColumn;
    tvBuilderDescription: TcxGridDBColumn;
    tvBuilderGeneralCategoryID: TcxGridDBColumn;
    tvBuilderGeneralCategory: TcxGridDBColumn;
    tvBuilderMainCategoryID: TcxGridDBColumn;
    tvBuilderMainCategory: TcxGridDBColumn;
    tvBuilderSubCategoryID: TcxGridDBColumn;
    tvBuilderCompanySubCategory: TcxGridDBColumn;
    tvBuilderBuilderSubCategoryID: TcxGridDBColumn;
    tvBuilderBuilderSubCategory: TcxGridDBColumn;
    tvBuilderLoggedDate: TcxGridDBColumn;
    tvBuilderLoggedBy: TcxGridDBColumn;
    qryBuilderOptionsID: TFDAutoIncField;
    qryBuilderOptionsProgramID: TIntegerField;
    qryBuilderOptionsOptionID: TIntegerField;
    qryBuilderOptionsOptionCode: TStringField;
    qryBuilderOptionsDescription: TStringField;
    qryBuilderOptionsGeneralCategoryID: TIntegerField;
    qryBuilderOptionsGeneralCategory: TStringField;
    qryBuilderOptionsMainCategoryID: TIntegerField;
    qryBuilderOptionsSubCategoryID: TIntegerField;
    qryBuilderOptionsCompanySubCategory: TStringField;
    qryBuilderOptionsBuilderSubCategoryID: TIntegerField;
    qryBuilderOptionsBuilderSubCategory: TStringField;
    qryBuilderOptionsLevelID: TIntegerField;
    qryBuilderOptionsLoggedDate: TSQLTimeStampField;
    qryBuilderOptionsLoggedBy: TStringField;
    tvBuilderSelected: TcxGridDBColumn;
    datProjectOptions: TFDQuery;
    dsProjectOptions: TDataSource;
    tvProjectID: TcxGridDBColumn;
    tvProjectProjectID: TcxGridDBColumn;
    tvProjectOptionCode: TcxGridDBColumn;
    tvProjectDescription: TcxGridDBColumn;
    tvProjectBuilderSubCategoryID: TcxGridDBColumn;
    tvProjectLoggedDate: TcxGridDBColumn;
    tvProjectLoggedBy: TcxGridDBColumn;
    datProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    qryOptionsLookup: TFDQuery;
    tvProjectBuilderOptionsID: TcxGridDBColumn;
    qryBuilderOptionsSelected: TBooleanField;
    qryBuilderSubCategories: TFDQuery;
    dsBuilderSubCategories: TDataSource;
    btnSelectAll: TButton;
    cmdCopyOptionsChoices: TFDCommand;
    updProgramID: TFDCommand;
    qryBuilderOptionsHasLocation: TBooleanField;
    qryBuilderOptionsHasQty: TBooleanField;
    SaveDialog1: TSaveDialog;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    qryBuilderOptionsCalcUsed: TIntegerField;
    qryBuilderOptionsUsed: TIntegerField;
    tvBuilderCalcUsed: TcxGridDBColumn;
    qryBuilderOptionsAlreadySelected: TBooleanField;
    tvBuilderAlreadySelected: TcxGridDBColumn;
    qryBuilderOptionsChoice1: TWideMemoField;
    qryBuilderOptionsChoice2: TWideMemoField;
    tvBuilderChoice1: TcxGridDBColumn;
    tvBuilderChoice2: TcxGridDBColumn;
    tvProjectBuilderorCustomer: TcxGridDBColumn;
    tvBuilderInactiveDate: TcxGridDBColumn;
    qryBuilderOptionsMainCategory: TWideStringField;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    datProjectOptionsID: TFDAutoIncField;
    datProjectOptionsBuilderOptionsID: TIntegerField;
    datProjectOptionsProjectID: TIntegerField;
    datProjectOptionsOptionCode: TStringField;
    datProjectOptionsDescription: TStringField;
    datProjectOptionsBuilderSubCategoryID: TIntegerField;
    datProjectOptionsLoggedDate: TSQLTimeStampField;
    datProjectOptionsLoggedBy: TStringField;
    datProjectOptionsHasLocation: TBooleanField;
    datProjectOptionsHasQty: TBooleanField;
    datProjectOptionsBuilderorCustomer: TStringField;
    datProjectOptionsMainCategory: TStringField;
    datProjectOptionsSubCategory: TStringField;
    datProjectOptionsBuilderSubCategory: TStringField;
    tvProjectMainCategory: TcxGridDBColumn;
    datProjectOptionsProjectRoomID: TIntegerField;
    qryProjectRooms: TFDQuery;
    dsProjectRooms: TDataSource;
    tvProjectProjectRoomID: TcxGridDBColumn;
    tvProjectProjectOptionSortOrder: TcxGridDBColumn;
    datProjectOptionsProjectOptionSortOrder: TBCDField;
    cxLabel4: TcxLabel;
    cbProjectOptionsStatus: TcxDBLookupComboBox;
    qryProjectOptionsStatus: TFDQuery;
    dsProjectOptionsStatus: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure tvProjectEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBuilderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBuilderMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvBuilderStartDrag(Sender: TObject; var DragObject: TDragObject);
    procedure tvProjectDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure tvProjectDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure datProjectOptionsNewRecord(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnSelectAllClick(Sender: TObject);
    procedure btnAssignClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure qryBuilderOptionsAfterOpen(DataSet: TDataSet);
    procedure datProjectOptionsAfterDelete(DataSet: TDataSet);
    procedure tvProjectDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvBuilderMainCategoryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FUserID: String;
    ClickPoint: TPoint;
    FProgramID: integer;
    FProjectID: integer;
    FChanged: Boolean;
    procedure SetSelected;
    procedure SaveProjectOptions;
    { Private declarations }
  public
    { Public declarations }
    property ProgramID: integer read FProgramID write FProgramID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

type
  TcxDragCellControlObject = class(TcxDragControlObject)
  public
    DragRecord: Integer;
    DragItem: Integer;
  end;

var
  frmProjectProgramDEF: TfrmProjectProgramDEF;

implementation

{$R *.dfm}

uses udmBuilderProgram, ufrmProjectOptionChoicesDEF;

procedure TfrmProjectProgramDEF.acCancelExecute(Sender: TObject);
begin
  datProjectOptions.Cancel;
  datProjectOptions.CancelUpdates;

  datProjectInfo.Cancel;

  qryBuilderOptions.Close;
  qryBuilderOptions.ParamByName('ProgramID').AsInteger := FProgramID;
  qryBuilderOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  qryBuilderOptions.Open();

  qryBuilderProgram.Close;
  qryBuilderProgram.ParamByName('ProgramID').AsInteger := FProgramID;
  qryBuilderProgram.Open();

  datProjectOptions.Close;
  datProjectOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectOptions.Open();

  SetSelected;
end;

procedure TfrmProjectProgramDEF.acSaveExecute(Sender: TObject);
begin
  if datProjectOptions.State in [dsEdit, dsinsert] then datProjectOptions.Post;
  if datProjectInfo.State in [dsEdit, dsinsert] then datProjectInfo.Post;
  SaveProjectOptions;

  datProjectInfo.Close;
  datProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectInfo.Open();

  qryBuilderOptions.Close;
  qryBuilderOptions.ParamByName('ProgramID').AsInteger := FProgramID;
  qryBuilderOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  qryBuilderOptions.Open();

  qryBuilderProgram.Close;
  qryBuilderProgram.ParamByName('ProgramID').AsInteger := FProgramID;
  qryBuilderProgram.Open();

  datProjectOptions.Close;
  datProjectOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectOptions.Open();

  SetSelected;
end;

procedure TfrmProjectProgramDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datProjectOptions.Active and ((datProjectOptions.State in [dsEdit, dsInsert]) or (datProjectOptions.ChangeCount > 0)) or
    datProjectInfo.Active and ((datProjectInfo.State in [dsEdit, dsInsert]) or (datProjectInfo.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectProgramDEF.btnAssignClick(Sender: TObject);
var
  sLastID: string;
begin
  FChanged := True;
  qryBuilderOptions.DisableControls;
  qryBuilderOptions.Filter := 'Selected = TRUE';
  qryBuilderOptions.Filtered := True;
  qryBuilderOptions.First;
  while not qryBuilderOptions.eof do
  begin
//    if not(datProjectOptions.Locate('BuilderoptionsID',qryBuilderOptions.FieldByName('ID').AsInteger,[])) then
    begin
      datProjectOptions.Append;
      datProjectOptions.FieldByName('BuilderOptionsID').AsInteger := qryBuilderOptions.FieldByName('ID').AsInteger;
      datProjectOptions.FieldByName('OptionCode').AsString := qryBuilderOptions.FieldByName('OptionCode').AsString;
      datProjectOptions.FieldByName('Description').AsString := qryBuilderOptions.FieldByName('Description').AsString;
//      datProjectOptions.FieldByName('GeneralCategoryID').AsInteger := qryBuilderOptions.FieldByName('GeneralCategoryID').AsInteger;
//      datProjectOptions.FieldByName('MainCategoryID').AsInteger := qryBuilderOptions.FieldByName('MainCategoryID').AsInteger;
//      datProjectOptions.FieldByName('OptionsSubCategoryID').AsInteger := qryBuilderOptions.FieldByName('SubCategoryID').AsInteger;
      datProjectOptions.FieldByName('BuilderSubCategoryID').AsInteger := qryBuilderOptions.FieldByName('BuilderSubCategoryID').AsInteger;
      datProjectOptions.FieldByName('HasLocation').AsBoolean := qryBuilderOptions.FieldByName('HasLocation').AsBoolean;
      datProjectOptions.FieldByName('HasQty').AsBoolean := qryBuilderOptions.FieldByName('HasQty').AsBoolean;
      datProjectOptions.Post;
      sLastID := qryBuilderOptions.FieldByName('ID').AsString;
    end;

    qryBuilderOptions.Next;
  end;

  qryBuilderOptions.Filtered := False;
  qryBuilderOptions.First;
  while not qryBuilderOptions.eof do
  begin
    qryBuilderOptions.Edit;
    qryBuilderOptions.FieldByName('Selected').Clear;
    qryBuilderOptions.FieldByName('CalcUsed').AsInteger := 0;
    qryBuilderOptions.Next;
  end;
  qryBuilderOptions.First;

  datProjectOptions.DisableControls;
  datProjectOptions.First;
  while not datProjectOptions.eof do
  begin
    if qryBuilderOptions.Locate('ID',datProjectOptions.FieldByName('BuilderOptionsID').AsInteger,[]) then
    begin
      qryBuilderOptions.Edit;
      qryBuilderOptions.FieldByName('CalcUsed').AsInteger := qryBuilderOptions.FieldByName('CalcUsed').AsInteger + 1;
      qryBuilderOptions.Post;
    end;
    datProjectOptions.Next;
  end;
  datProjectOptions.First;
  datProjectOptions.EnableControls;


  tvBuilder.DataController.Search.Locate(tvBuilderID.Index, sLastID);
  qryBuilderOptions.Filtered := False;
  qryBuilderOptions.EnableControls;
end;

procedure TfrmProjectProgramDEF.btnSelectAllClick(Sender: TObject);
begin
  qryBuilderOptions.First;
  qryBuilderOptions.DisableControls;
  while not qryBuilderOptions.eof do
  begin
    qryBuilderOptions.Edit;
    qryBuilderOptions.FieldByName('Selected').AsBoolean := True;
    qryBuilderOptions.Post;
    qryBuilderOptions.Next;
  end;
  qryBuilderOptions.First;
  qryBuilderOptions.EnableControls;
end;

procedure TfrmProjectProgramDEF.datProjectOptionsAfterDelete(DataSet: TDataSet);
begin
  qryBuilderOptions.DisableControls;
  qryBuilderOptions.Filtered := False;
  qryBuilderOptions.First;
  while not qryBuilderOptions.eof do
  begin
    qryBuilderOptions.Edit;
    qryBuilderOptions.FieldByName('CalcUsed').AsInteger := 0;
    qryBuilderOptions.Next;
  end;
  qryBuilderOptions.First;

  datProjectOptions.DisableControls;
  datProjectOptions.First;
  while not datProjectOptions.eof do
  begin
    if qryBuilderOptions.Locate('ID',datProjectOptions.FieldByName('BuilderOptionsID').AsInteger,[]) then
    begin
      qryBuilderOptions.Edit;
      qryBuilderOptions.FieldByName('CalcUsed').AsInteger := qryBuilderOptions.FieldByName('CalcUsed').AsInteger + 1;
      qryBuilderOptions.Post;
    end;
    datProjectOptions.Next;
  end;
  datProjectOptions.First;
  datProjectOptions.EnableControls;

  qryBuilderOptions.First;
  qryBuilderOptions.EnableControls;
end;

procedure TfrmProjectProgramDEF.datProjectOptionsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldbyName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmProjectProgramDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datProjectOptions.State in [dsEdit, dsinsert]) then datProjectOptions.Post;
  if datProjectOptions.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveProjectOptions;
    end
    else
    begin
      datProjectOptions.CancelUpdates;
    end;
  end;

  if (datProjectInfo.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProjectInfo.Post;
    end
    else
    begin
      datProjectInfo.Cancel;
    end;
  end;

end;

procedure TfrmProjectProgramDEF.FormShow(Sender: TObject);
begin
  FChanged := False;

  tvBuilder.DataController.Filter.BeginUpdate;
  try
    tvBuilder.DataController.Filter.Root.Clear;
    tvBuilder.DataController.Filter.Root.AddItem
        (tvBuilderInActiveDate, foEqual, Null, 'Active');
  finally
    tvBuilder.DataController.Filter.Active := True;
    tvBuilder.DataController.Filter.EndUpdate;
  end;

//  tvProject.DataController.Filter.BeginUpdate;
//  try
//    tvProject.DataController.Filter.Root.Clear;
//    tvProject.DataController.Filter.Root.AddItem
//        (tvProjectInactiveDate, foEqual, Null, 'Active');
//  finally
//    tvProject.DataController.Filter.Active := True;
//    tvProject.DataController.Filter.EndUpdate;
//  end;

  qryCategories.Close;
  qryCategories.Open();

  qryOptionsLookup.Close;
  qryOptionsLookup.Open();

  datProjectInfo.Close;
  datProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectInfo.Open();

  qryBuilderOptions.Close;
  qryBuilderOptions.ParamByName('ProgramID').AsInteger := FProgramID;
  qryBuilderOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  qryBuilderOptions.Open();

  qryBuilderProgram.Close;
  qryBuilderProgram.ParamByName('ProgramID').AsInteger := FProgramID;
  qryBuilderProgram.Open();

  qryBuilderSubCategories.Close;
  qryBuilderSubCategories.ParamByName('BuilderID').AsInteger := qryBuilderProgram.FieldByName('BuilderID').AsInteger;
  qryBuilderSubCategories.Open();

  qryProjectRooms.Close;
  qryProjectRooms.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectRooms.Open();

  qryProjectOptionsStatus.Close;
  qryProjectOptionsStatus.Open();

  datProjectOptions.Close;
  datProjectOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectOptions.Open();

  SetSelected;
end;

procedure TfrmProjectProgramDEF.qryBuilderOptionsAfterOpen(DataSet: TDataSet);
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

procedure TfrmProjectProgramDEF.SaveProjectOptions;
var
  iErrors: integer;
begin
  if datProjectOptions.State in [dsEdit, dsInsert] then datProjectOptions.Post;
  if datProjectOptions.ChangeCount > 0 then
  begin
    dmBuilderProgram.conMPCS.StartTransaction;
    iErrors := datProjectOptions.ApplyUpdates;
    if iErrors = 0 then
    begin
      datProjectOptions.CommitUpdates;
      dmBuilderProgram.conMPCS.Commit;
    end
    else
    dmBuilderProgram.conMPCS.Rollback;
  end;

  updProgramID.ParamByName('ProgramID').AsInteger := FProgramID;
  updProgramID.ParamByName('ProjectID').AsInteger := FProjectID;
  updProgramID.Execute();

  cmdCopyOptionsChoices.ParamByName('ProgramID').AsInteger := FProgramID;
  cmdCopyOptionsChoices.ParamByName('UserID').AsString := FUserID;
  cmdCopyOptionsChoices.ParamByName('ProjectID').AsInteger := FProjectID;
  cmdCopyOptionsChoices.Execute();
  FChanged := False;
end;

procedure TfrmProjectProgramDEF.SetSelected;
begin
  datProjectOptions.DisableControls;
  qryBuilderOptions.DisableControls;
  datProjectOptions.First;
  while not datProjectOptions.eof do
  begin
    if qryBuilderOptions.Locate('ID',datProjectOptions.FieldByName('BuilderOptionsID').AsInteger,[]) then
    begin
      qryBuilderOptions.Edit;
      qryBuilderOptions.FieldByName('AlreadySelected').AsBoolean := True;
      qryBuilderOptions.Post;
    end;
    datProjectOptions.Next;
  end;
  datProjectOptions.First;
  qryBuilderOptions.First;
  datProjectOptions.EnableControls;
  qryBuilderOptions.EnableControls;
end;

procedure TfrmProjectProgramDEF.SpeedButton1Click(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdPRoject, False, True, True, 'xls');
  end;
end;

procedure TfrmProjectProgramDEF.SpeedButton2Click(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdBuilder, False, True, True, 'xls');
  end;
end;

procedure TfrmProjectProgramDEF.tvBuilderEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvBuilderSelected then AAllow := True;
end;

procedure TfrmProjectProgramDEF.tvBuilderMainCategoryGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iPos: integer;
begin
  iPos := Pos('|',AText);
  AText := Copy(AText,iPos+1,Length(AText) - iPos);
end;

procedure TfrmProjectProgramDEF.tvBuilderMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ClickPoint := Point(X, Y);
end;

procedure TfrmProjectProgramDEF.tvBuilderStartDrag(Sender: TObject;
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
      View := grdBuilder.FocusedView as TcxGridDBTableView;
      AnotherColumn := View.GetColumnByFieldName('ID');
      DragRecord := TcxGridRecordCellHitTest(AHitTest).GridRecord.RecordIndex;  // Drag record index
//      DragItem := TcxGridRecordCellHitTest(AHitTest).Item.Index;  // Drag item index
      DragItem := AnotherColumn.Index;
    end;
  end;
end;

procedure TfrmProjectProgramDEF.tvProjectDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sProjectID, sProjectOptionsID: String;
  frmProjectOptionChoicesDEF: TfrmProjectOptionChoicesDEF;
begin
  if tvProject.Controller.SelectedRecordCount < 1 then exit;
  if FChanged then
  begin
    MessageDlg('Please Save options before continuing.', mtInformation, [mbOK], 0);
    exit;
  end;

  iRecordID := tvProject.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(tvProject.DataController.GetValue(iRecordID,tvProjectProjectID.Index));
  sProjectOptionsID := VarToStr(tvProject.DataController.GetValue(iRecordID,tvProjectID.Index));

  frmProjectOptionChoicesDEF := TfrmProjectOptionChoicesDEF.Create(self);
  try
    frmProjectOptionChoicesDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmProjectOptionChoicesDEF.ProjectOptionsID := StrToIntDef(sProjectOptionsID,0);
    frmProjectOptionChoicesDEF.ShowModal;
  finally
    frmProjectOptionChoicesDEF.Release;
  end;
end;

procedure TfrmProjectProgramDEF.tvProjectDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  SourceView : TcxCustomGridView;
  iOptionID: integer;
begin
  FChanged := True;
  ClickPoint := Point(X, Y);

  with Source as TcxDragCellControlObject do
  begin
    // Obtaining the source Grid View
    SourceView := (Control as TcxGridSite).GridView;
    // Obtaining the source cell value
    // (Sender as TcxTextEdit).Text := SourceView.DataController.DisplayTexts[DragRecord, DragItem];
    iOptionID := StrToIntDef(VarToStr(SourceView.DataController.DisplayTexts[DragRecord, DragItem]),0);
    if qryOptionsLookup.Locate('ID',iOptionID,[]) then
    begin
//      if not(datProjectOptions.Locate('BuilderoptionsID',iOptionID,[])) then
      begin
        datProjectOptions.Append;
        datProjectOptions.FieldByName('BuilderOptionsID').AsInteger := qryOptionsLookup.FieldByName('ID').AsInteger;
        datProjectOptions.FieldByName('OptionCode').AsString := qryOptionsLookup.FieldByName('OptionCode').AsString;
        datProjectOptions.FieldByName('Description').AsString := qryOptionsLookup.FieldByName('Description').AsString;
//        datProjectOptions.FieldByName('GeneralCategoryID').AsInteger := qryOptionsLookup.FieldByName('GeneralCategoryID').AsInteger;
//        datProjectOptions.FieldByName('MainCategoryID').AsInteger := qryOptionsLookup.FieldByName('MainCategoryID').AsInteger;
//        datProjectOptions.FieldByName('OptionsSubCategoryID').AsInteger := qryOptionsLookup.FieldByName('SubCategoryID').AsInteger;
        datProjectOptions.FieldByName('BuilderSubCategoryID').AsInteger := qryOptionsLookup.FieldByName('BuilderSubCategoryID').AsInteger;
        datProjectOptions.FieldByName('HasLocation').AsBoolean := qryOptionsLookup.FieldByName('HasLocation').AsBoolean;
        datProjectOptions.FieldByName('HasQty').AsBoolean := qryOptionsLookup.FieldByName('HasQty').AsBoolean;
        datProjectOptions.Post;
      end;
    end;
  end;

 if qryBuilderOptions.Locate('ID',iOptionID,[]) then
  begin
    qryBuilderOptions.Edit;
    qryBuilderOptions.FieldByName('CalcUsed').AsInteger := qryBuilderOptions.FieldByName('CalcUsed').AsInteger + 1;
    qryBuilderOptions.Post;
  end;
end;

procedure TfrmProjectProgramDEF.tvProjectDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := (Source is TcxDragCellControlObject);
end;

procedure TfrmProjectProgramDEF.tvProjectEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvProjectOptionCode) or
      (AItem = tvProjectDescription) or
       (AItem = tvProjectBuilderorCustomer) or
        (AItem = tvProjectProjectRoomID) or
         (AItem = tvProjectProjectOptionSortOrder) then AAllow := True;
end;

end.
