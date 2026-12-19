unit ufrmWorkFlowsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ToolWin, Vcl.ComCtrls, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Data.DB, dxmdaset, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Vcl.Grids, Vcl.DBGrids, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGeometry, dxFramedControl,
  dxPanel, cxScrollBox, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, System.Generics.Collections,
  System.Types, System.StrUtils, dxBarBuiltInMenu, cxPC, System.UITypes,
  dxUIAClasses;

type
  TfrmWorkFlowsDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    dsWorkFlow: TDataSource;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    qryWorkFlow: TFDQuery;
    qryWorkFlowSteps: TFDQuery;
    dsWorkFlowSteps: TDataSource;
    qrySOPs: TFDQuery;
    dsSOPS: TDataSource;
    updWorkFlow: TFDCommand;
    cxPageControl1: TcxPageControl;
    tsWorkFlows: TcxTabSheet;
    tsTemplate: TcxTabSheet;
    tsData: TcxTabSheet;
    pnlWorkFlowStepTemplate: TPanel;
    lbNameTemplate: TLabel;
    cbDepartmentTemplate: TcxLookupComboBox;
    edtWorkFlowStepTemplate: TcxTextEdit;
    btnAddSOPTemplate: TButton;
    sbSOPTemplate: TScrollBox;
    pnlSOPMainTemplate: TPanel;
    pnlSOPTemplate: TPanel;
    edtSOPTemplate: TcxTextEdit;
    btnDelSOPTemplate: TButton;
    edtAddSOPTemplate: TcxTextEdit;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    DBGrid3: TDBGrid;
    tsSave: TcxTabSheet;
    Memo1: TMemo;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    sbWorkFlow: TcxScrollBox;
    pnlSB: TPanel;
    Label1: TLabel;
    edtWorkFlowName: TcxTextEdit;
    memSave: TdxMemData;
    dsSave: TDataSource;
    memSaveWorkFlowID: TIntegerField;
    memSaveWorkFlowStepID: TIntegerField;
    memSaveDepartment: TStringField;
    memSaveStepName: TStringField;
    memSaveSOPID: TIntegerField;
    memSaveSOPName: TStringField;
    btnNewWorkFlow: TButton;
    datNewWorkFlow: TFDQuery;
    dsNewWorkFlow: TDataSource;
    acAdd: TAction;
    edtNewWorkFlowName: TcxDBTextEdit;
    datNewWorkFlowStep: TFDQuery;
    dsNewWorkFlowStep: TDataSource;
    memSaveWorkFlowName: TStringField;
    DBGrid4: TDBGrid;
    memDeleteSOP: TdxMemData;
    memDeleteSOPWorkFlowStepID: TIntegerField;
    memDeleteSOPSOPID: TIntegerField;
    DBGrid5: TDBGrid;
    dsDeleteSOP: TDataSource;
    delSOPs: TFDCommand;
    memDeleteSOPedtName: TStringField;
    DBGrid6: TDBGrid;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbDepartmentPropertiesChange(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure datNewWorkFlowAfterPost(DataSet: TDataSet);
    procedure datNewWorkFlowStepNewRecord(DataSet: TDataSet);
  private
    FWorkFlowID, FDepartmentID: integer;
    FUserID: string;
    iWorkFlowID, iWorkFlowStepID, iSOPID: integer;
    sDepartment, sStepName, sSOPName: String;
    iNewCount: integer;
    FInEditMode: Boolean;
    procedure CreatePanels;
    procedure AddSOP(Sender: TObject);
    procedure DelSOP(Sender: TObject);
    procedure IterateControls(aControl: TControl);
    procedure RemoveControls(aControl: TControl);
    procedure AddWorkFlowStep(Sender: TObject);
    procedure GetComponentValues;
    procedure GetWorkFlows(const aWorkFlowID: integer);
    procedure SaveData;
    { Private declarations }
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmWorkFlowsDEF: TfrmWorkFlowsDEF;

implementation

{$R *.dfm}

uses udmWorkFlows, ufrmAddWorkflowStep;

procedure TfrmWorkFlowsDEF.acAddExecute(Sender: TObject);
begin
  if datNewWorkFlow.State in [dsEdit, dsInsert] then datNewWorkFlow.Post;
  datNewWorkFlow.Close;
  GetWorkFlows(FWorkFlowID);
end;

procedure TfrmWorkFlowsDEF.acCancelExecute(Sender: TObject);
begin
  datNewWorkFlow.Cancel;
  datNewWorkFlowStep.Cancel;
  memSave.Close;
  memDeleteSOP.Close;
  FInEditMode := False;

  RemoveControls(pnlSB);
  iNewCount := 0;
  GetWorkFlows(FWorkFlowID);
end;

procedure TfrmWorkFlowsDEF.acSaveExecute(Sender: TObject);
begin
  if datNewWorkFlow.State in [dsEdit, dsInsert] then datNewWorkFlow.Post;
  if datNewWorkFlowStep.State in [dsEdit, dsInsert] then
  begin
    datNewWorkFlowStep.Post;
  end
  else
  begin
    GetComponentValues;
    SaveData;
  end;
  FInEditMode := False;
end;

procedure TfrmWorkFlowsDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datNewWorkFlow.Active and (datNewWorkFlow.State in [dsEdit, dsInsert])) or
     (FInEditMode);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWorkFlowsDEF.AddSOP(Sender: TObject);
var
  iWorkFlowStepID: integer;
  edit: TcxTextEdit;
  sopPanel: TdxPanel;
  btn: TButton;
begin
  FInEditMode := True;
  Inc(iNewCount);
  iWorkFlowStepID := TButton(Sender).Tag;

  sopPanel := TdxPanel.Create(Self);
  sopPanel.Parent := TdxPanel(FindComponent('pnlStep'+IntToStr(iWorkFlowStepID)));
  sopPanel.Name := 'pnlSOPNew' + IntToStr(iNewCount);
  sopPanel.Tag := iWorkFlowStepID;
  sopPanel.Height := pnlSOPTemplate.Height;
  sopPanel.Width := pnlSOPTemplate.Width;
  sopPanel.Align := alBottom;
  sopPanel.Align := alTop;
  sopPanel.Hint := sopPanel.Name;
  sopPanel.ShowHint := True;

  edit := TcxTextEdit.Create(Self);
  edit.Parent := sopPanel;
  edit.Name := 'edtSOPNew'+ IntToStr(iNewCount);
  edit.Text := TcxTextEdit(FindComponent('edtAddSOP'+IntToStr(iWorkFlowStepID))).Text;
  Edit.Tag := -1;
  edit.Height := edtSOPTemplate.Height;
  edit.Width := edtSOPTemplate.Width;
  edit.Align := alClient;
  edit.Hint := edit.Name;
  edit.ShowHint := True;

  btn := TButton.Create(Self);
  btn.Parent := sopPanel;
  btn.Tag := qrySOPs.FieldByName('ID').AsInteger;
  btn.Caption := 'X';
  btn.Height := btnDelSOPTemplate.Height;
  btn.Width := btnDelSOPTemplate.Width;
  btn.Left := btnDelSOPTemplate.Left;
  btn.Top := btnDelSOPTemplate.Top;
  btn.Align := alRight;
  btn.OnClick := DelSOP;
  btn.Hint := btn.Name;
  btn.ShowHint := True;
  sopPanel.Align := alTop;

  TcxTextEdit(FindComponent('edtAddSOP'+IntToStr(iWorkFlowStepID))).Clear;
  TdxPanel(FindComponent('pnlStep'+IntToStr(iWorkFlowStepID))).Height := TdxPanel(FindComponent('pnlStep'+IntToStr(iWorkFlowStepID))).Height + pnlSOPMainTemplate.Height;
end;

procedure TfrmWorkFlowsDEF.AddWorkFlowStep(Sender: TObject);
var
  frmAddWorkflowStep: TfrmAddWorkflowStep;
begin
  acSave.Execute;
  frmAddWorkflowStep :=  TfrmAddWorkflowStep.Create(self);
  try
    frmAddWorkflowStep.WorkFlowID := FWorkFlowID;
    frmAddWorkflowStep.WorkFlowStepID := 0;
    frmAddWorkflowStep.ShowModal;
  finally
    frmAddWorkflowStep.Release;
    RemoveControls(pnlSB);
    iNewCount := 0;
    GetWorkFlows(FWorkFlowID);
  end;
end;

procedure TfrmWorkFlowsDEF.cbDepartmentPropertiesChange(Sender: TObject);
begin
  FDepartmentID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmWorkFlowsDEF.CreatePanels;
var
  wfsPanel, sbPanel, sopPanel, addPanel: TdxPanel;
  sopScrollBox: TcxScrollBox;
  edit: TcxTextEdit;
  cb: TcxLookupComboBox;
  btn: TButton;
  lb: TLabel;
begin
  qryWorkFlowSteps.First;
  while not qryWorkFlowSteps.eof do
  begin
    wfsPanel := TdxPanel.Create(Self);
    wfsPanel.Parent := pnlSB;
    wfsPanel.Name := 'pnlWorkFlow'+IntToStr(FWorkFlowID)+'_'+qryWorkFlowSteps.FieldByName('ID').AsString;
    wfsPanel.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    wfsPanel.Height := pnlWorkFlowStepTemplate.Height;
    wfsPanel.Width := pnlWorkFlowStepTemplate.Width;
    wfsPanel.Align := alTop;
    wfsPanel.Hint := wfsPanel.Name;
    wfsPanel.ShowHint := True;

    cb := TcxLookupComboBox.Create(Self);
    cb.Parent := wfsPanel;
    cb.Name := 'cbDept'+qryWorkFlowSteps.FieldByName('ID').AsString;
    cb.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    cb.Properties.ListSource := dsDepartments;
    cb.Properties.ListFieldNames := 'Description';
    cb.Properties.KeyFieldNames := 'ID';
    cb.Properties.ListOptions.ShowHeader := False;
    cb.Properties.ListOptions.GridLines := glNone;
    cb.Text := qryWorkFlowSteps.FieldByName('Department').AsString;
    cb.Height := cbDepartmentTemplate.Height;
    cb.Width := cbDepartmentTemplate.Width;
    cb.Left := cbDepartmentTemplate.Left;
    cb.Top := cbDepartmentTemplate.Top;
    cb.Hint := cb.Name;
    cb.ShowHint := True;

    lb :=TLabel.Create(Self);
    lb.Parent := wfsPanel;
    lb.Name := 'lb'+qryWorkFlowSteps.FieldByName('ID').AsString;
    lb.Height := lbNameTemplate.Height;
    lb.Width := lbNameTemplate.Width;
    lb.Left := lbNameTemplate.Left;
    lb.Top := lbNameTemplate.Top;
    lb.Caption := 'Name';

    edit := TcxTextEdit.Create(Self);
    edit.Parent := wfsPanel;
    edit.Name := 'edtStep'+qryWorkFlowSteps.FieldByName('ID').AsString;
    edit.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    edit.Text := qryWorkFlowSteps.FieldByName('StepName').AsString;
    edit.AutoSize := False;
    edit.Height := edtWorkFlowStepTemplate.Height;
    edit.Width := edtWorkFlowStepTemplate.Width;
    edit.Left := edtWorkFlowStepTemplate.Left;
    edit.Top := edtWorkFlowStepTemplate.Top;
    edit.Hint := edit.Name;
    edit.ShowHint := True;
    edit.Style.Color := clHotLight;
    edit.Style.Font.Color := clHighlightText;
    edit.Properties.Alignment.Horz := taCenter;

    edit := TcxTextEdit.Create(Self);
    edit.Parent := wfsPanel;
    edit.Name := 'edtAddSOP'+qryWorkFlowSteps.FieldByName('ID').AsString;
    edit.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    edit.Height := edtAddSOPTemplate.Height;
    edit.Width := edtAddSOPTemplate.Width;
    edit.Left := edtAddSOPTemplate.Left;
    edit.Top := edtAddSOPTemplate.Top;
    edit.Text := '';
    edit.Hint := edit.Name;
    edit.ShowHint := True;

    btn := TButton.Create(Self);
    btn.Parent := wfsPanel;
    btn.Name := 'btnAddSOP'+qryWorkFlowSteps.FieldByName('ID').AsString;
    btn.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    btn.Caption := 'Add';
    btn.Height := btnAddSOPTemplate.Height;
    btn.Width := btnAddSOPTemplate.Width;
    btn.Left := btnAddSOPTemplate.Left;
    btn.Top := btnAddSOPTemplate.Top;
    btn.OnClick := AddSOP;
    btn.Hint := btn.Name;
    btn.ShowHint := True;

    sopScrollBox := TcxScrollBox.Create(Self);
    sopScrollBox.Parent := wfsPanel;
    sopScrollBox.Name := 'sbSOP'+qryWorkFlowSteps.FieldByName('ID').AsString;
    sopScrollBox.Height := sbSOPTemplate.Height;
    sopScrollBox.Width := sbSOPTemplate.Width;
    sopScrollBox.Left := sbSOPTemplate.Left;
    sopScrollBox.Top := sbSOPTemplate.Top;
    sopScrollBox.Hint := sopScrollBox.Name;
    sopScrollBox.ShowHint := True;

    sbPanel := TdxPanel.Create(Self);
    sbPanel.Parent := sopScrollBox;
    sbPanel.Name := 'pnlStep'+qryWorkFlowSteps.FieldByName('ID').AsString;
    sbPanel.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    sbPanel.Height := pnlSOPMainTemplate.Height;
    sbPanel.Width := sopScrollBox.Width - 25;
    sbPanel.Left := pnlSOPMainTemplate.Left;
    sbPanel.Top := pnlSOPMainTemplate.Top;
    sbPanel.Hint := sbPanel.Name;
    sbPanel.ShowHint := True;

    qrySOPS.Close;
    qrySOPS.ParamByName('WorkFlowStepID').AsInteger := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    qrySOPS.Open();

    qrySOPs.First;
    while not qrySOPs.eof do
    begin
      sopPanel := TdxPanel.Create(Self);
      sopPanel.Parent := sbPanel;
      sopPanel.Name := 'pnlSOP'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      sopPanel.Tag := qrySOPs.FieldByName('ID').AsInteger;
      sopPanel.Height := pnlSOPTemplate.Height;
      sopPanel.Width := pnlSOPTemplate.Width;
      sopPanel.Align := alBottom;
      sopPanel.Align := alTop;
      sopPanel.Hint := sopPanel.Name;
      sopPanel.ShowHint := True;

      btn := TButton.Create(Self);
      btn.Parent := sopPanel;
      btn.Name := 'btnDelSOP'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      btn.Tag := qrySOPs.FieldByName('ID').AsInteger;
      btn.Caption := 'X';
      btn.Height := btnDelSOPTemplate.Height;
      btn.Width := btnDelSOPTemplate.Width;
      btn.Left := btnDelSOPTemplate.Left;
      btn.Top := btnDelSOPTemplate.Top;
      btn.Align := alRight;
      btn.OnClick := DelSOP;
      btn.Hint := btn.Name;
      btn.ShowHint := True;

      edit := TcxTextEdit.Create(Self);
      edit.Parent := sopPanel;
      edit.Name := 'edtSOP'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      edit.Tag := qrySOPs.FieldByName('ID').AsInteger;
      edit.Text := qrySOPs.FieldByName('SOPName').AsString;
      edit.Height := edtSOPTemplate.Height;
      edit.Width := edtSOPTemplate.Width;
      edit.Align := alClient;
      edit.Hint := edit.Name;
      edit.ShowHint := True;

      qrySOPs.Next;
    end;
    qryWorkFlowSteps.Next;
  end;

  addPanel := TdxPanel.Create(Self);
  addPanel.Parent := pnlSB;
  addPanel.Name := 'pnlAddWorkFlowStep';
  addPanel.Height := 40;
  addPanel.Align := alBottom;
  addPanel.Hint := addPanel.Name;
  addPanel.ShowHint := True;

  btn := TButton.Create(Self);
  btn.Parent := addPanel;
  btn.Name := 'btnNewWorkFlowStep';
  btn.Caption := 'Add';
  btn.Height := 25;
  btn.Width := 75;
  btn.Left := 24;
  btn.Top := 8;
  btn.OnClick := AddWorkFlowStep;
  btn.Hint := btn.Name;
  btn.ShowHint := True;

  sbPanel.Height := (qrySOPs.RecordCount * pnlSOPMainTemplate.Height);

  pnlSB.Height := addPanel.Height +
    (qryWorkFlowSteps.RecordCount * pnlWorkFlowStepTemplate.Height) + 10;
end;

procedure TfrmWorkFlowsDEF.datNewWorkFlowAfterPost(DataSet: TDataSet);
begin
  FWorkFlowID := DataSet.FieldByName('ID').AsInteger;
  datNewWorkFlowStep.Close;
  datNewWorkFlowStep.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  datNewWorkFlowStep.Open;
  datNewWorkFlowStep.Insert;
  datNewWorkFlowStep.Post;
  datNewWorkFlowStep.Close;
end;

procedure TfrmWorkFlowsDEF.datNewWorkFlowStepNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WorkFlowID').AsInteger := FWorkFlowID;
end;

procedure TfrmWorkFlowsDEF.DelSOP(Sender: TObject);
var
  edtName: String;
begin
  edtName := TButton(Sender).Name;
  edtName := StringReplace(edtName,'btnDel','edt',[]);
  TcxTextEdit(FindComponent(edtName)).Style.TextStyle := [fsStrikeOut];
  if not(memDeleteSOP.Active) then memDeleteSOP.Open;
  memDeleteSOP.Insert;
  memDeleteSOP.FieldByName('WorkFlowStepID').AsInteger := TcxTextEdit(FindComponent(edtName)).Parent.Tag;
  memDeleteSOP.FieldByName('SOPID').AsInteger := TcxTextEdit(FindComponent(edtName)).Tag;
  memDeleteSOP.FieldByName('edtName').AsString := edtName;
  memDeleteSOP.Post;
  FInEditMode := True;
end;

procedure TfrmWorkFlowsDEF.FormShow(Sender: TObject);
begin
  iNewCount := 0;
  cxPageControl1.ActivePageIndex := 0;
  cxPageControl1.HideTabs := True;
  qryDepartments.Close;
  qryDepartments.Open();

  GetWorkFlows(FWorkFlowID);
end;

procedure TfrmWorkFlowsDEF.GetComponentValues;
var
  I: Integer;
begin
  iWorkFlowID := 0;
  iWorkFlowStepID := 0;
  iSOPID := 0;
  sDepartment := '';
  sStepName := '';
  sSOPName := '';

  for I := 0 to pnlSB.ControlCount - 1 do
  begin
    memSave.Close;
    memSave.Open;
    Memo1.Lines.Clear;
    IterateControls(pnlSB);
  end;
end;

procedure TfrmWorkFlowsDEF.GetWorkFlows(const aWorkFlowID: integer);
begin
  qryWorkFlow.Close;
  qryWorkFlow.ParamByName('WorkFlowID').AsInteger := aWorkFlowID;
  qryWorkFlow.Open();

  if qryWorkFlow.RecordCount <> 0 then
  begin
    sbWorkFlow.Visible := True;
    btnNewWorkFlow.Visible := False;
    edtNewWorkFlowName.Visible := False;
    edtWorkFlowName.Visible := True;
    edtWorkFlowName.Text := qryWorkFlow.FieldByName('WorkFlowName').AsString;
    qryWorkFlowSteps.Close;
    qryWorkFlowSteps.ParamByName('WorkFlowID').AsInteger := aWorkFlowID;
    qryWorkFlowSteps.Open();
    CreatePanels;
  end
  else
  begin
    sbWorkFlow.Visible := False;
    btnNewWorkFlow.Visible := True;
    edtNewWorkFlowName.Visible := True;
    edtWorkFlowName.Visible := False;
    qryWorkFlow.Close;
    datNewWorkFlow.Close;
    datNewWorkFlow.ParamByName('WorkFlowID').AsInteger := aWorkFlowID;
    datNewWorkFlow.Open();
  end;
end;

procedure TfrmWorkFlowsDEF.IterateControls(aControl: TControl);
var
  iControl: integer;
begin
  if AControl = nil then Exit;

  if AControl is TWinControl then
  begin
    for iControl := 0 to TWinControl(AControl).ControlCount - 1 do
      IterateControls(TWinControl(AControl).Controls[iControl]);
  end;

  if aControl is TButton then exit;
  if aControl is TLabel then exit;
  if AControl.Tag = 0 then exit;
  if ContainsText(AControl.Name,'pnlSOP') then exit;
  if ContainsText(AControl.Name,'edtAdd') then exit;

  if (ContainsText(AControl.Name,'edt')) or (ContainsText(AControl.Name,'Dept')) then
    Memo1.Lines.Append(AControl.Name+': '+IntToStr(AControl.Tag)+': '+TcxTextEdit(aControl).Text)
  else
    Memo1.Lines.Append(AControl.Name+': '+IntToStr(AControl.Tag));

  if ContainsText(AControl.Name,'pnlWorkFlow') then  Memo1.Lines.Append('');

  if ContainsText(AControl.Name,'cbDept') then
  begin
    sDepartment := TcxLookupComboBox(aControl).Text;
  end;

  if ContainsText(AControl.Name,'edtStep') then
  begin
    iWorkFlowStepID := AControl.Tag;
    sStepName := TcxTextEdit(aControl).Text;
  end;

  if ContainsText(AControl.Name,'edtSOP') then
  begin
    iSOPID := AControl.Tag;
    sSOPName := TcxTextEdit(aControl).Text;

    memSave.Insert;
    memSave.FieldByName('Department').AsString := sDepartment;
    memSave.FieldByName('WorkFlowID').AsInteger := FWorkFlowID;
    memSave.FieldByName('WorkFlowNAme').AsString := edtWorkFlowName.Text;
    memSave.FieldByName('WorkFlowStepID').AsInteger := iWorkFlowStepID;
    memSave.FieldByName('StepName').AsString := sStepName;
    memSave.FieldByName('SOPID').AsInteger := iSOPID;
    memSave.FieldByName('SOPName').AsString := sSOPName;
    memSave.Post;
  end;

  if ContainsText(AControl.Name,'pnlWorkFlow') then
  begin
    iWorkFlowID := 0;
    iWorkFlowStepID := 0;
    iSOPID := 0;
    sDepartment := '';
    sStepName := '';
    sSOPName := '';
  end;
end;

procedure TfrmWorkFlowsDEF.RemoveControls(aControl: TControl);
var
  i : integer;
  Item : TControl;
begin
  if AControl is TWinControl then

  for i := (TWinControl(aControl).ControlCount - 1) downto 0 do
  begin
    Item := TWinControl(aControl).controls[i];
    Item.Free;
  end;
end;

procedure TfrmWorkFlowsDEF.SaveData;
begin
  if not(memSave.Active) then exit;
  memSave.SortedFields := 'SOPID:DN';
  memSave.First;
  while not memSave.eof do
  begin
    updWorkFlow.ParamByName('WorkFlowID').AsInteger := memSave.FieldByName('WorkFlowID').AsInteger;
    updWorkFlow.ParamByName('WorkFlowName').AsString := memSave.FieldByName('WorkFlowName').AsString;
    updWorkFlow.ParamByName('Department').AsString := memSave.FieldByName('Department').AsString;
    updWorkFlow.ParamByName('WorkFlowStepID').AsInteger := memSave.FieldByName('WorkFlowStepID').AsInteger;
    updWorkFlow.ParamByName('StepName').AsString := memSave.FieldByName('StepName').AsString;
    updWorkFlow.ParamByName('SOPID').AsInteger := memSave.FieldByName('SOPID').AsInteger;
    updWorkFlow.ParamByName('SOPName').AsString := memSave.FieldByName('SOPName').AsString;
    updWorkFlow.Execute();
    memSave.Next;
  end;
  memSave.Close;

  if memDeleteSOP.Active then
  begin
    memDeleteSOP.First;
    while not memDeleteSOP.eof do
    begin
      delSOPs.ParamByName('WorkFlowStepID').AsInteger := memDeleteSOP.FieldByName('WOrkFlowStepID').AsInteger;
      delSOPs.ParamByName('SOPID').AsInteger := memDeleteSOP.FieldByName('SOPID').AsInteger;
      delSOPs.Execute();
      memDeleteSOP.Next;
    end;
    memDeleteSOP.Close;
  end;
end;

end.
