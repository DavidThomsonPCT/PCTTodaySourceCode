unit ufrmWorkFlowStepsSOPs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.ComCtrls, Vcl.ToolWin, System.Actions,
  Vcl.ActnList, System.ImageList, Vcl.ImgList, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxDBEdit, cxLabel, cxMemo,
  cxGeometry, dxFramedControl, dxPanel, cxCurrencyEdit, dxBarBuiltInMenu, cxPC,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCalendar, Vcl.Buttons,
  System.UITypes;

type
  TfrmWorkFlowStepsSOPs = class(TForm)
    datWorkFlow: TFDQuery;
    datSOPs: TFDQuery;
    dsWorkFlow: TDataSource;
    dsSteps: TDataSource;
    dsSOPs: TDataSource;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acAdd: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlWorkFlow: TJvCaptionPanel;
    edtWorkFlowName: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    pnlWorkFlowSteps: TJvCaptionPanel;
    cxPageControl1: TcxPageControl;
    tsWorkFlow: TcxTabSheet;
    pnlMain: TPanel;
    sbSteps: TScrollBox;
    tsTemplate: TcxTabSheet;
    pnlSteps: TdxPanel;
    cbDepartmentID: TcxDBLookupComboBox;
    mStepName: TcxDBMemo;
    grdSOPs: TcxGrid;
    tvSOPs: TcxGridDBTableView;
    tvSOPsID: TcxGridDBColumn;
    tvSOPsWorkFlowStepID: TcxGridDBColumn;
    tvSOPsSOPName: TcxGridDBColumn;
    lvSOPs: TcxGridLevel;
    btnAddSOPName: TButton;
    edtAddSOPName: TcxTextEdit;
    tsData: TcxTabSheet;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    DBGrid3: TDBGrid;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    btnAddWorkFlow: TToolButton;
    Memo1: TMemo;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    tvSOPsSOPSortOrder: TcxGridDBColumn;
    datSteps: TFDQuery;
    pnlAddSteps: TPanel;
    btnAddWorkFlowSteps: TButton;
    cxLabel1: TcxLabel;
    edtCompleteDate: TcxDBDateEdit;
    btnDeleteStep: TBitBtn;
    cmdDeleteStep: TFDCommand;
    cxLabel2: TcxLabel;
    mPurpose: TcxDBMemo;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure datStepsNewRecord(DataSet: TDataSet);
    procedure datSOPsNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure btnAddWorkFlowClick(Sender: TObject);
    procedure btnAddWorkFlowStepsClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure datWorkFlowBeforePost(DataSet: TDataSet);
    procedure cmdDeleteStepAfterExecute(Sender: TObject);
  private
    FWorkFlowID, FPanelCount: integer;
    FUserID: string;
    procedure CreateStepPanel(const aStepID, aDepartmentID: integer);
    procedure Save;
    procedure BuildSteps(const aWorkFlowID: integer);
    procedure AddSOP(Sender: TObject);
    procedure DeleteSOP(Sender: TObject);
    procedure GetWorkFlow(const aWorkFlowID: integer);
    procedure RemoveControls(aControl: TControl);
    procedure RemoveDataComponents();
    { Private declarations }
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmWorkFlowStepsSOPs: TfrmWorkFlowStepsSOPs;

implementation

{$R *.dfm}

uses udmWorkFlows, ufrmWorkFlowDEF, ufrmWorkFlowStepDEF;

procedure TfrmWorkFlowStepsSOPs.acCancelExecute(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      TFDQuery(components[i]).Cancel;
      if (TFDQuery(components[i]).ChangeCount > 0) then TFDQuery(components[i]).CancelUpdates;
    end;
  end;
end;

procedure TfrmWorkFlowStepsSOPs.acSaveExecute(Sender: TObject);
begin
  Save;
end;

procedure TfrmWorkFlowStepsSOPs.ActionList1Update(Action: TBasicAction; var Handled: Boolean);
var
  i: integer;
  bEnable: boolean;
begin
  bEnable := False;
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if (TFDQuery(components[i]).Active and
          ((TFDQuery(components[i]).State in [dsInsert, dsEdit])) or (TFDQuery(components[i]).ChangeCount > 0)) then
        bEnable := True;
    end;
  end;
  acSave.Enabled := bEnable;
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWorkFlowStepsSOPs.AddSOP(Sender: TObject);
var
  qry: TFDQuery;
  iStepID: integer;
  sSOPNAME: String;
begin
  iStepID := TButton(Sender).Tag;

  sSOPNAME := TcxTextEdit(FindComponent('edtAddSOPName'+IntToStr(iStepID))).Text;
  qry := TFDQuery(FindComponent('datSOP'+IntToStr(iStepID)));
  qry.Append;
  qry.FieldByName('WorkFlowStepID').AsInteger := iStepID;
  qry.FieldByName('SOPName').AsString := sSOPNAME;
  qry.Post;

  TcxTextEdit(FindComponent('edtAddSOPName'+IntToStr(iStepID))).Clear;
end;

procedure TfrmWorkFlowStepsSOPs.btnAddWorkFlowClick(Sender: TObject);
var
  frmWorkFlowDEF: TfrmWorkFlowDEF;
  FOldWorkFlowID: integer;
begin
  FOldWorkFlowID := FWorkFlowID;
  frmWorkFlowDEF := TfrmWorkFlowDEF.Create(Self);
  try
    frmWorkFlowDEF.ShowModal;
  finally
    FWorkFlowID := frmWorkFlowDEF.WorkFlowID;
    frmWorkFlowDEF.Release;
  end;

  if FWorkFlowID <> 0 then
  begin
    RemoveControls(sbSteps);
    RemoveDataComponents();
    GetWorkFlow(FWorkFlowID);
  end
  else
    FWorkFlowID := FOldWorkFlowID;
end;

procedure TfrmWorkFlowStepsSOPs.btnAddWorkFlowStepsClick(Sender: TObject);
var
  frmWorkFlowStepDEF: TfrmWorkFlowStepDEF;
begin
  frmWorkFlowStepDEF := TfrmWorkFlowStepDEF.Create(Self);
  try
    frmWorkFlowStepDEF.WorkFlowID := FWorkFlowID;
    frmWorkFlowStepDEF.ShowModal;
  finally
    frmWorkFlowStepDEF.Release;
    RemoveControls(sbSteps);
    RemoveDataComponents();
    GetWorkFlow(FWorkFlowID);
  end;
end;

procedure TfrmWorkFlowStepsSOPs.BuildSteps(const aWorkFlowID: integer);
begin
  FPanelCount := 0;
  sbSteps.Visible := False;
  datSteps.First;
  while not datSteps.eof do
  begin
    CreateStepPanel(
      datSteps.FieldByName('ID').AsInteger,
      datSteps.FieldByName('DepartmentID').AsInteger);
    Inc(FPanelCount);
    datSteps.Next;
  end;
  sbSteps.Visible := True;
  ToolBar1.SetFocus;
end;

procedure TfrmWorkFlowStepsSOPs.Button1Click(Sender: TObject);
begin
  RemoveControls(sbSteps);
end;

procedure TfrmWorkFlowStepsSOPs.Button2Click(Sender: TObject);
var
  i, iErrors: integer;
begin
  Memo1.Lines.Clear;
  for i := 0 to Componentcount - 1 do
  begin
    memo1.Lines.Append(components[i].Name);
  end;
end;

procedure TfrmWorkFlowStepsSOPs.Button3Click(Sender: TObject);
begin
  RemoveDataComponents();
end;

procedure TfrmWorkFlowStepsSOPs.cmdDeleteStepAfterExecute(Sender: TObject);
begin
  ToolBar1.SetFocus;
  RemoveControls(sbSteps);
  RemoveDataComponents();
  GetWorkFlow(FWorkFlowID);
end;

procedure TfrmWorkFlowStepsSOPs.CreateStepPanel(const aStepID, aDepartmentID: integer);
var
  Panel: TdxPanel;
  TextEdit: TcxTextEdit;
  FDQueryStep, FDQuerySOP: TFDQuery;
  DataSourceStep, DataSourceSOP: TDataSource;
  LookupComboBox: TcxDBLookupComboBox;
  Memo: TcxDBMemo;
  grd: TcxGrid;
  tv: TcxGridDBTableView;
  lv: TcxGridLevel;
  AColumn: TcxGridDBColumn;
  Button: TButton;
  BitBtn: TBitBtn;
  i: integer;
  ATextProperties : TcxTextEditProperties;
//  aIntProperties: TcxCurrencyEditPropertiesValues;
begin

  //Create Step Components
  Panel := TdxPanel.Create(Self);
  Panel.Parent := sbSteps;
  Panel.Name := 'pnlStep'+IntToStr(aStepID);
  Panel.Height := pnlSteps.Height;
  Panel.Width := pnlSteps.Width;
//  Panel.Align := alTop;
  Panel.Top := Panel.Height * FPanelCount;
  Panel.Hint := Panel.Name;
  Panel.ShowHint := True;

  FDQueryStep := TFDQuery(FindComponent('datStep'+IntToStr(aStepID)));
  if FDQueryStep = nil then
  begin
    FDQueryStep := TFDQuery.Create(Self);
    FDQueryStep.Tag := 1;
    FDQueryStep.Name := 'datStep'+IntToStr(aStepID);
    FDQueryStep.Connection := dmWorkFlows.conWorkFlows;
    FDQueryStep.CachedUpdates := True;
    FDQueryStep.SQL.Add(
          'SELECT * '+
          'FROM WorkFlowSteps '+
          'WHERE WorkFlowID = '+IntToStr(FWorkFlowID) +' AND ID = '+IntToStr(aStepID) +' '+
          'ORDER BY StepSortOrder '
          );
  end;

  DataSourceStep := TDataSource(FindComponent('dsStep'+IntToStr(aStepID)));
  if DataSourceStep = nil then
  begin
    DataSourceStep := TDataSource.Create(Self);
    DataSourceStep.Tag := 1;
    DataSourceStep.Name := 'dsStep'+IntToStr(aStepID);
    DataSourceStep.DataSet := FDQueryStep;
  end;

  FDQueryStep.Close;
  FDQueryStep.Open();

  TextEdit := TcxTextEdit.Create(Self);
  TextEdit.Parent := Panel;
  TextEdit.Name := 'edtAddSOPName'+IntToStr(aStepID);
  TextEdit.Text := '';
  TextEdit.Height := edtAddSOPName.Height;
  TextEdit.Width := edtAddSOPName.Width;
  TextEdit.Left := edtAddSOPName.Left;
  TextEdit.Top := edtAddSOPName.Top;
  TextEdit.Hint := TextEdit.Name;
  TextEdit.ShowHint := True;

  Button := TButton.Create(Self);
  Button.Parent := Panel;
  Button.Name := 'btnAddSOPName'+IntToStr(aStepID);
  Button.Tag := aStepID;
  Button.Caption := 'Add SOP';
  Button.Height := btnAddSOPName.Height;
  Button.Width := btnAddSOPName.Width;
  Button.Left := btnAddSOPName.Left;
  Button.Top := btnAddSOPName.Top;
  Button.OnClick := AddSOP;
  Button.Hint := Button.Name;
  Button.ShowHint := True;

  BitBtn := TBitBtn.Create(Self);
  BitBtn.Parent := Panel;
  BitBtn.Name := 'btnDeleteStep'+IntToStr(aStepID);
  BitBtn.Tag := aStepID;
  BitBtn.Caption := btnDeleteStep.Caption;
  BitBtn.Height := btnDeleteStep.Height;
  BitBtn.Width := btnDeleteStep.Width;
  BitBtn.Left := btnDeleteStep.Left;
  BitBtn.Top := btnDeleteStep.Top;
  BitBtn.Glyph := btnDeleteStep.Glyph;
  BitBtn.OnClick := DeleteSOP;
  BitBtn.Hint := BitBtn.Hint;
  BitBtn.ShowHint := True;

  LookupComboBox := TcxDBLookupComboBox.Create(Self);
  LookupComboBox.Parent := Panel;
  LookupComboBox.Name := 'cbDept'+IntToStr(aStepID);
  LookupComboBox.DataBinding.DataSource := DataSourceStep;
  LookupComboBox.DataBinding.DataField := cbDepartmentID.DataBinding.DataField;
  LookupComboBox.Properties.ListSource := cbDepartmentID.Properties.ListSource;
  LookupComboBox.Properties.ListFieldNames := cbDepartmentID.Properties.ListFieldNames;
  LookupComboBox.Properties.KeyFieldNames := cbDepartmentID.Properties.KeyFieldNames;
  LookupComboBox.Properties.ListOptions.ShowHeader := False;
  LookupComboBox.Properties.ListOptions.GridLines := glNone;
  LookupComboBox.Height := cbDepartmentID.Height;
  LookupComboBox.Width := cbDepartmentID.Width;
  LookupComboBox.Left := cbDepartmentID.Left;
  LookupComboBox.Top := cbDepartmentID.Top;
  LookupComboBox.Hint := LookupComboBox.Name;
  LookupComboBox.ShowHint := True;

  Memo := TcxDBMemo.Create(Self);
  Memo.Parent := Panel;
  Memo.Name := 'mStepName'+IntToStr(aStepID);
  Memo.DataBinding.DataSource := DataSourceStep;
  Memo.DataBinding.DataField := mStepName.DataBinding.DataField;
  Memo.Properties.Alignment := mStepName.Properties.Alignment;
  Memo.Style := mStepName.Style;
  Memo.Height := mStepName.Height;
  Memo.Width := mStepName.Width;
  Memo.Left := mStepName.Left;
  Memo.Top := mStepName.Top;
  Memo.Hint := Memo.Name;
  Memo.ShowHint := True;

  //Create SOP Components

  FDQueryStep := TFDQuery(FindComponent('datSOP'+IntToStr(aStepID)));
  if FDQueryStep = nil then
  begin
    FDQuerySOP := TFDQuery.Create(Self);
    FDQuerySOP.Tag := 1;
    FDQuerySOP.Name := 'datSOP'+IntToStr(aStepID);
    FDQuerySOP.Connection := dmWorkFlows.conWorkFlows;
    FDQuerySOP.CachedUpdates := True;
    FDQuerySOP.SQL.Add(
      'SELECT ID, WorkFlowStepID, SOPName, SOPSortOrder  '+
      'FROM SOPs '+
      'WHERE WorkFlowStepID = '+IntToStr(aStepID)+' '+
      'ORDER BY SOPSortOrder '
          );
  end;

  DataSourceStep := TDataSource(FindComponent('dsSOP'+IntToStr(aStepID)));
  if DataSourceStep = nil then
  begin
    DataSourceSOP := TDataSource.Create(Self);
    DataSourceSOP.Tag := 1;
    DataSourceSOP.Name := 'dsSOP'+IntToStr(aStepID);
    DataSourceSOP.DataSet := FDQuerySOP;
  end;

  FDQuerySOP.Close;
  FDQuerySOP.Open();

  {$region 'Grids'}
  grd := TcxGrid.Create(Self);
  grd.Parent := Panel;
  grd.Name := 'grdSOPs'+IntToStr(aStepID);
  tv := grd.CreateView(TcxGridDBTableView) as TcxGridDBTableView;
  tv.Name := 'tvSPOS'+IntToStr(aStepID);
  lv := grd.Levels.Add;
  tv.Name := 'lvSOPs'+IntToStr(aStepID);
  lv.GridView := tv;
  grd.Top := grdSOPs.Top;
  grd.Left := grdSOPs.Left;
  grd.Width := grdSOPs.Width;
  grd.Height := grdSOPs.Height;
  grd.Anchors := grdSOPs.Anchors;
//  grd.Align := alClient;

  tv.DataController.DataSource := DataSourceSOP;
  tv.DataController.CreateAllItems;
  tv.DataController.KeyFieldNames := tvSOPs.DataController.KeyFieldNames;
  tv.OptionsView.GroupByBox := tvSOPs.OptionsView.GroupByBox;
  tv.OptionsView.Header := tvSOPs.OptionsView.Header;
  tv.Styles.ContentOdd := tvSOPs.Styles.ContentOdd;
  tv.OptionsView.CellAutoHeight := False;
  tv.OptionsBehavior.CellHints := True;

  for I := 0 to tvSOPs.ColumnCount - 1 do
  begin
    AColumn := tv.GetColumnByFieldName(tvSOPs.Columns[i].DataBinding.FieldName);
    AColumn.PropertiesClassName := tvSOPs.Columns[i].PropertiesClassName;
    AColumn.Properties := tvSOPs.Columns[i].Properties;
    AColumn.Visible := tvSOPs.Columns[i].Visible;
    AColumn.HeaderAlignmentHorz := tvSOPs.Columns[i].HeaderAlignmentHorz;
    AColumn.Width := tvSOPs.Columns[i].Width;
    AColumn.Caption := tvSOPs.Columns[i].Caption;
  end;
  {$endregion}
end;

procedure TfrmWorkFlowStepsSOPs.datSOPsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WorkFlowStepID').AsInteger := datSteps.FieldByName('ID').AsInteger;
end;

procedure TfrmWorkFlowStepsSOPs.datStepsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WorkFlowID').AsInteger := datWorkFlow.FieldByName('ID').AsInteger;
end;

procedure TfrmWorkFlowStepsSOPs.datWorkFlowBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('CompleteDate').IsNull then
  begin
    DataSet.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmWorkFlowStepsSOPs.DeleteSOP(Sender: TObject);
var
  iStepID: integer;
begin
  iStepID := TBitBtn(Sender).Tag;
  if (MessageDlg('Are you sure you want to Delete this Step?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdDeleteStep.ParamByName('StepID').AsInteger := iStepID;
    cmdDeleteStep.Execute();
  end;
end;

procedure TfrmWorkFlowStepsSOPs.FormShow(Sender: TObject);
var
  frmWorkFlowDEF: TfrmWorkFlowDEF;
  bClose: boolean;
begin
  bClose := False;
  cxPageControl1.ActivePageIndex := 0;
  cxPageControl1.HideTabs := True;

  if FWorkFlowID = 0 then
  begin
    frmWorkFlowDEF := TfrmWorkFlowDEF.Create(Self);
    try
      frmWorkFlowDEF.ShowModal;
    finally
      FWorkFlowID := frmWorkFlowDEF.WorkFlowID;
      bClose := frmWorkFlowDEF.ModalResult = mrCancel;
      frmWorkFlowDEF.Release;
    end;
  end;

  if bClose then
  begin
    PostMessage(Handle, WM_CLOSE,0 ,0);
  end
  else
  begin
    qryDepartments.Close;
    qryDepartments.Open();
    GetWorkFlow(FWorkFlowID);
  end;
end;

procedure TfrmWorkFlowStepsSOPs.GetWorkFlow(const aWorkFlowID: integer);
begin
  datWorkFlow.Close;
  datWorkFlow.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  datWorkFlow.Open();

  datSteps.Close;
  datSteps.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  datSteps.Open();

  if datSteps.RecordCount = 0 then
  begin
    cxPageControl1.Visible := False;
    pnlAddSteps.Align := alTop;
//    Self.Height := 41+64+41;
  end
  else
  begin
    cxPageControl1.Visible := True;
    pnlAddSteps.Align := alBottom;
//    Self.Height := 41+64+41;
  end;

  BuildSteps(FWorkFlowID);
end;

procedure TfrmWorkFlowStepsSOPs.RemoveControls(aControl: TControl);
var
  i : integer;
  Item : TControl;
begin
  Memo1.Lines.Clear;
  if AControl is TWinControl then
  begin
    for i := (TWinControl(aControl).ControlCount - 1) downto 0 do
    begin
      Item := TWinControl(aControl).controls[i];
      Memo1.Lines.Append(Item.Name);
      Item.Free;
    end;
  end;
end;

procedure TfrmWorkFlowStepsSOPs.RemoveDataComponents;
var
  i: integer;
begin
  Memo1.Lines.Clear;
  for i := Componentcount - 1 downto 0 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Tag = 1 then
      begin
        Memo1.Lines.Append(components[i].Name);
        TFDQuery(components[i]).Free;
      end;
    end;
  end;

  for i := Componentcount - 1 downto 0 do
  begin
    if (components[i] is TDataSource) then
    begin
      if TDataSource(components[i]).Tag = 1 then
      begin
        Memo1.Lines.Append(components[i].Name);
        TDataSource(components[i]).Free;
      end;
    end;
  end;
end;

procedure TfrmWorkFlowStepsSOPs.Save;
var
  i, iErrors: integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if (TFDQuery(components[i]).State in [dsInsert, dsEdit]) then TFDQuery(components[i]).Post;
      if (TFDQuery(components[i]).ChangeCount > 0) then
      begin
        dmWorkFlows.conWorkFlows.StartTransaction;
        iErrors := TFDQuery(components[i]).ApplyUpdates;
        if iErrors = 0 then
        begin
          TFDQuery(components[i]).CommitUpdates;
          dmWorkFlows.conWorkFlows.Commit;
        end
        else
          dmWorkFlows.conWorkFlows.Rollback;
      end;
    end;
  end;
end;

end.
