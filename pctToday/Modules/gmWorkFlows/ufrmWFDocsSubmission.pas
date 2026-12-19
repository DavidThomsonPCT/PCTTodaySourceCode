unit ufrmWFDocsSubmission;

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
  System.Types, System.StrUtils, dxBarBuiltInMenu, cxPC, WinApi.ShellAPI,
  System.IOUtils, cxLabel, System.UITypes, dxUIAClasses;

type
  TfrmWFDocsSubmission = class(TForm)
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
    pnlWorkFlowStepTemplate: TPanel;
    lbSOPStepTemplate: TLabel;
    sbSOPTemplate: TScrollBox;
    pnlSOPMainTemplate: TPanel;
    pnlSOPTemplate: TPanel;
    edtSOPTemplate: TcxTextEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    sbWorkFlow: TcxScrollBox;
    pnlSB: TPanel;
    Label1: TLabel;
    edtWorkFlowName: TcxTextEdit;
    memSave: TdxMemData;
    dsSave: TDataSource;
    memSaveSOPID: TIntegerField;
    datNewWorkFlow: TFDQuery;
    dsNewWorkFlow: TDataSource;
    acAdd: TAction;
    datNewWorkFlowStep: TFDQuery;
    dsNewWorkFlowStep: TDataSource;
    Button1: TButton;
    pnlTrainingGuideTemplate: TPanel;
    btnDelTrainingGuideTemplate: TButton;
    pnlSOPDocTemplate: TPanel;
    btnSOPDocTemplate: TButton;
    pnlSpacerTemplate: TPanel;
    memSaveSOPDocument: TStringField;
    memSaveTrainingGuide: TStringField;
    edtDepartmentTemplate: TcxTextEdit;
    lbSOPTrainingTemplate: TLabel;
    lbSOPDocTemplate: TLabel;
    btnDiscontinue: TButton;
    lbWorkFlowStepTemplate: TcxLabel;
    qryGetSOPName: TFDQuery;
    btnRevise: TButton;
    updRevised: TFDCommand;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbDepartmentPropertiesChange(Sender: TObject);
    procedure datNewWorkFlowAfterPost(DataSet: TDataSet);
    procedure datNewWorkFlowStepNewRecord(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnDiscontinueClick(Sender: TObject);
    procedure btnReviseClick(Sender: TObject);
  private
    FWorkFlowID, FDepartmentID: integer;
    FUserID: string;
    FApprovalDocsPath: String;
    iNewCount: integer;
    FInEditMode: Boolean;
    procedure CreatePanels;
    procedure RemoveControls(aControl: TControl);
    procedure GetWorkFlows(const aWorkFlowID: integer);
    procedure SaveData;
    procedure DelSOP(Sender: TObject);
    procedure DelGuide(Sender: TObject);
    function FileNameDate(): String;
    function GetSOPName(const aSOPID: integer): String;
    { Private declarations }
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property WorkFlowID: integer read FWorkFlowID write FWorkFlowID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmWFDocsSubmission: TfrmWFDocsSubmission;

implementation

{$R *.dfm}

uses udmWorkFlows, ufrmDiscontinueWorkFlow, ugasBinder ;

procedure TfrmWFDocsSubmission.acCancelExecute(Sender: TObject);
begin
  datNewWorkFlow.Cancel;
  datNewWorkFlowStep.Cancel;
  memSave.Close;
  FInEditMode := False;

  iNewCount := 0;
  RemoveControls(pnlSB);
  GetWorkFlows(FWorkFlowID);
end;

procedure TfrmWFDocsSubmission.acSaveExecute(Sender: TObject);
begin
  if datNewWorkFlow.State in [dsEdit, dsInsert] then datNewWorkFlow.Post;
  if datNewWorkFlowStep.State in [dsEdit, dsInsert] then
  begin
    datNewWorkFlowStep.Post;
  end
  else
  begin
    SaveData;
  end;
  FInEditMode := False;
  MessageDlg('Documents have been Submitted for Publishing.', mtConfirmation, [mbOK], 0);
  Close;
end;

procedure TfrmWFDocsSubmission.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datNewWorkFlow.Active and (datNewWorkFlow.State in [dsEdit, dsInsert])) or
     (FInEditMode);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWFDocsSubmission.btnDiscontinueClick(Sender: TObject);
var
  frmDiscontinueWorkFlow: TfrmDiscontinueWorkFlow;
begin
  frmDiscontinueWorkFlow := TfrmDiscontinueWorkFlow.Create(Self);
  try
    frmDiscontinueWorkFlow.WorkFlowID := FWorkFlowID;
    frmDiscontinueWorkFlow.UserID := FUserID;
    frmDiscontinueWorkFlow.ShowModal;
  finally
    frmDiscontinueWorkFlow.Release;
    Close;
  end;
end;

procedure TfrmWFDocsSubmission.btnReviseClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    updRevised.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
    updRevised.ParamByName('UserID').AsString := FUserID;
    updRevised.Execute();
    MessageDlg('Wokflow revision is in Workflow Drafts.', mtInformation, [mbOK], 0);
    dmWorkFlows.CloseWorkFlowForm := True;
    Close;
  end;
end;

procedure TfrmWFDocsSubmission.Button1Click(Sender: TObject);
begin
  RemoveControls(pnlSB);
end;

procedure TfrmWFDocsSubmission.cbDepartmentPropertiesChange(Sender: TObject);
begin
  FDepartmentID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmWFDocsSubmission.CreatePanels;
var
  wfsPanel, sbPanel, sopPanel: TPanel;
  SOPDocPanel, GuidePanel, SpacerPanel : TPanel;
  sopScrollBox: TcxScrollBox;
  edit: TcxTextEdit;
  btnSOPDocDel, btnGuideDel: TButton;
  lb: TLabel;
  cxlb: TcxLabel;
begin
  memSave.Close;
  memSave.Open;

  qryWorkFlowSteps.First;
  while not qryWorkFlowSteps.eof do
  begin
    wfsPanel := TPanel.Create(Self);
    wfsPanel.Parent := pnlSB;
    wfsPanel.Name := 'pnlWorkFlow'+IntToStr(FWorkFlowID)+'_'+qryWorkFlowSteps.FieldByName('ID').AsString;
    wfsPanel.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    wfsPanel.Height := pnlWorkFlowStepTemplate.Height;
    wfsPanel.Width := pnlWorkFlowStepTemplate.Width;
    wfsPanel.Align := alTop;
    wfsPanel.Hint := wfsPanel.Name;
    wfsPanel.ShowHint := True;

    edit := TcxTextEdit.Create(Self);
    edit.Parent := wfsPanel;
    edit.Name := 'edtDept'+qryWorkFlowSteps.FieldByName('ID').AsString;
    edit.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    edit.Text := qryWorkFlowSteps.FieldByName('Department').AsString;
    edit.Height := edtDepartmentTemplate.Height;
    edit.Width := edtDepartmentTemplate.Width;
    edit.Left := edtDepartmentTemplate.Left;
    edit.Top := edtDepartmentTemplate.Top;
    edit.Hint := edit.Name;
    edit.Enabled := False;
    edit.Style.Color := clHotLight;
    edit.StyleDisabled.TextColor := clWindowtext;
    edit.ShowHint := True;

    cxlb := TcxLabel.Create(Self);
    cxlb.Parent := wfsPanel;
    cxlb.Name := 'edtStep'+qryWorkFlowSteps.FieldByName('ID').AsString;
    cxlb.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    cxlb.Caption := qryWorkFlowSteps.FieldByName('StepName').AsString;
    cxlb.AutoSize := False;
    cxlb.Height := lbWorkFlowStepTemplate.Height;
    cxlb.Width := lbWorkFlowStepTemplate.Width;
    cxlb.Left := lbWorkFlowStepTemplate.Left;
    cxlb.Top := lbWorkFlowStepTemplate.Top;
    cxlb.Hint := edit.Name;
    cxlb.StyleDisabled.Color := lbWorkFlowStepTemplate.Style.Color;
    cxlb.Properties.Alignment.Horz := taCenter;
    cxlb.Properties.Alignment.Vert := taVCenter;
    cxlb.Enabled := False;
    cxlb.StyleDisabled.TextColor := lbWorkFlowStepTemplate.Style.Font.Color;
    cxlb.Properties.WordWrap := lbWorkFlowStepTemplate.Properties.WordWrap;
    cxlb.ShowHint := True;

    sopScrollBox := TcxScrollBox.Create(Self);
    sopScrollBox.Parent := wfsPanel;
    sopScrollBox.Name := 'sbSOP'+qryWorkFlowSteps.FieldByName('ID').AsString;
    sopScrollBox.Height := sbSOPTemplate.Height;
    sopScrollBox.Width := sbSOPTemplate.Width;
    sopScrollBox.Left := sbSOPTemplate.Left;
    sopScrollBox.Top := sbSOPTemplate.Top;
    sopScrollBox.Hint := sopScrollBox.Name;
    sopScrollBox.ShowHint := True;

    sbPanel := TPanel.Create(Self);
    sbPanel.Parent := sopScrollBox;
    sbPanel.Name := 'pnlStep'+qryWorkFlowSteps.FieldByName('ID').AsString;
    sbPanel.Tag := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    sbPanel.Height := pnlSOPMainTemplate.Height;
    sbPanel.Width := sopScrollBox.Width - 25;
    sbPanel.Left := pnlSOPMainTemplate.Left;
    sbPanel.Top := pnlSOPMainTemplate.Top;
    sbPanel.Hint := sbPanel.Name;
    sbPanel.BevelOuter := bvNone;
    sbPanel.ShowHint := True;
    sbPanel.Caption := '';

    lb :=TLabel.Create(Self);
    lb.Parent := wfsPanel;
    lb.Name := 'lbTraining'+qryWorkFlowSteps.FieldByName('ID').AsString;
    lb.Height := lbSOPTrainingTemplate.Height;
    lb.Width := lbSOPTrainingTemplate.Width;
    lb.Left := lbSOPTrainingTemplate.Left;
    lb.Top := lbSOPTrainingTemplate.Top;
    lb.Caption := lbSOPTrainingTemplate.Caption;

    lb :=TLabel.Create(Self);
    lb.Parent := wfsPanel;
    lb.Name := 'lbDoc'+qryWorkFlowSteps.FieldByName('ID').AsString;
    lb.Height := lbSOPDocTemplate.Height;
    lb.Width := lbSOPDocTemplate.Width;
    lb.Left := lbSOPDocTemplate.Left;
    lb.Top := lbSOPDocTemplate.Top;
    lb.Caption := lbSOPDocTemplate.Caption;

    lb :=TLabel.Create(Self);
    lb.Parent := wfsPanel;
    lb.Name := 'lbStep'+qryWorkFlowSteps.FieldByName('ID').AsString;
    lb.Height := lbSOPStepTemplate.Height;
    lb.Width := lbSOPStepTemplate.Width;
    lb.Left := lbSOPStepTemplate.Left;
    lb.Top := lbSOPStepTemplate.Top;
    lb.Caption := lbSOPStepTemplate.Caption;

    qrySOPS.Close;
    qrySOPS.ParamByName('WorkFlowStepID').AsInteger := qryWorkFlowSteps.FieldByName('ID').AsInteger;
    qrySOPS.Open();

    qrySOPs.First;
    while not qrySOPs.eof do
    begin
      sbPanel.Height := (qrySOPs.RecordCount * pnlSOPMainTemplate.Height);

      sopPanel := TPanel.Create(Self);
      sopPanel.Parent := sbPanel;
      sopPanel.Name := 'pnlSOP'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      sopPanel.Tag := qrySOPs.FieldByName('ID').AsInteger;
      sopPanel.Height := pnlSOPTemplate.Height;
      sopPanel.Width := pnlSOPTemplate.Width;
      sopPanel.Align := alTop;
      sopPanel.BevelOuter := bvNone;
      sopPanel.Hint := sopPanel.Name;
      sopPanel.ShowHint := True;

      edit := TcxTextEdit.Create(Self);
      edit.Parent := sopPanel;
      edit.Name := 'edtSOP'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      edit.Tag := qrySOPs.FieldByName('ID').AsInteger;
      edit.Text := qrySOPs.FieldByName('SOPName').AsString;
      edit.Width := edtSOPTemplate.Width;
      edit.Hint := edit.Name;
      edit.ShowHint := True;
      edit.Enabled := False;
      edit.StyleDisabled.TextColor := edtSOPTemplate.StyleDisabled.TextColor;

      SOPDocPanel := TPanel.Create(Self);
      SOPDocPanel.Parent := sopPanel;
      SOPDocPanel.Name := 'pnlSOPDoc'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      SOPDocPanel.Tag := qrySOPs.FieldByName('ID').AsInteger;
      SOPDocPanel.Width := pnlSOPDocTemplate.Width;
      SOPDocPanel.Align := pnlSOPDocTemplate.Align;
      SOPDocPanel.Hint := SOPDocPanel.Name;
      SOPDocPanel.Caption := ''; //qrySOPs.FieldByName('SOPDocument').AsString;
      SOPDocPanel.StyleElements := pnlSOPDocTemplate.StyleElements;
      SOPDocPanel.BevelKind := pnlSOPDocTemplate.BevelKind;
      SOPDocPanel.BevelOuter := pnlSOPDocTemplate.BevelOuter;
      SOPDocPanel.Color := pnlSOPDocTemplate.Color;
      SOPDocPanel.ShowHint := True;

      btnSOPDocDel := TButton.Create(Self);
      btnSOPDocDel.Parent := SOPDocPanel;
      btnSOPDocDel.Name := 'btnDelSOPDoc'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      btnSOPDocDel.Tag := qrySOPs.FieldByName('ID').AsInteger;
      btnSOPDocDel.Width := btnSOPDocTemplate.Width;
      btnSOPDocDel.Caption := 'X';
      btnSOPDocDel.Align := btnSOPDocTemplate.Align;
      btnSOPDocDel.OnClick := DelSOP;
      btnSOPDocDel.Hint := btnSOPDocDel.Name;
      btnSOPDocDel.ShowHint := True;

      SpacerPanel := TPanel.Create(Self);
      SpacerPanel.Parent := sopPanel;
      SpacerPanel.Width := pnlSpacerTemplate.Width;
      SpacerPanel.Align := pnlSpacerTemplate.Align;
      SpacerPanel.BevelOuter := bvNone;
      SpacerPanel.Hint := SpacerPanel.Name;
      SpacerPanel.Caption := '';
      SpacerPanel.ShowHint := True;

      GuidePanel := TPanel.Create(Self);
      GuidePanel.Parent := sopPanel;
      GuidePanel.Name := 'pnlGuideDoc'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      GuidePanel.Tag := qrySOPs.FieldByName('ID').AsInteger;
      GuidePanel.Width := pnlTrainingGuideTemplate.Width;
      GuidePanel.Align := pnlTrainingGuideTemplate.Align;
      GuidePanel.Hint := SOPDocPanel.Name;
      GuidePanel.Caption := ''; //qrySOPs.FieldByName('TrainingGuide').AsString;
      GuidePanel.StyleElements := pnlTrainingGuideTemplate.StyleElements;
      GuidePanel.BevelKind := pnlTrainingGuideTemplate.BevelKind;
      GuidePanel.Color := pnlTrainingGuideTemplate.Color;
      GuidePanel.ShowHint := True;

      btnGuideDel := TButton.Create(Self);
      btnGuideDel.Parent := GuidePanel;
      btnGuideDel.Name := 'btnDelGuideDoc'+qryWorkFlowSteps.FieldByName('ID').AsString+'_'+qrySOPs.FieldByName('ID').AsString;
      btnGuideDel.Tag := qrySOPs.FieldByName('ID').AsInteger;
      btnGuideDel.Caption := 'X';
      btnGuideDel.Width := btnDelTrainingGuideTemplate.Width;
      btnGuideDel.Align := btnDelTrainingGuideTemplate.Align;
      btnGuideDel.OnClick := DelGuide;
      btnGuideDel.Hint := btnGuideDel.Name;
      btnGuideDel.ShowHint := True;

      edit.Align := edtSOPTemplate.Align;
//      memSave.Insert;
//      memSave.FieldByName('SOPID').AsInteger := qrySOPs.FieldByName('ID').AsInteger;
//      memSave.FieldByName('SOPDocument').AsString := qrySOPs.FieldByName('SOPDocument').AsString;
//      memSave.FieldByName('TrainingGuide').AsString := qrySOPs.FieldByName('TrainingGuide').AsString;
//      memSave.Post;
      qrySOPs.Next;
    end;
    qryWorkFlowSteps.Next;
  end;
  pnlSB.Height := (qryWorkFlowSteps.RecordCount * pnlWorkFlowStepTemplate.Height) + 10;
end;

procedure TfrmWFDocsSubmission.datNewWorkFlowAfterPost(DataSet: TDataSet);
begin
  FWorkFlowID := DataSet.FieldByName('ID').AsInteger;
  datNewWorkFlowStep.Close;
  datNewWorkFlowStep.ParamByName('WorkFlowID').AsInteger := FWorkFlowID;
  datNewWorkFlowStep.Open;
  datNewWorkFlowStep.Insert;
  datNewWorkFlowStep.Post;
  datNewWorkFlowStep.Close;
end;

procedure TfrmWFDocsSubmission.datNewWorkFlowStepNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WorkFlowID').AsInteger := FWorkFlowID;
end;

procedure TfrmWFDocsSubmission.DelGuide(Sender: TObject);
var
  pnlName: String;
  pnl: TPanel;
begin
  pnlName := TButton(Sender).Name;
  pnlName := StringReplace(pnlName,'btnDel','pnl',[]);
  pnl := TPanel(FindComponent(pnlName));
  pnl.Caption := '';
  if memSave.Locate('SOPID',TPanel(FindComponent(pnlName)).Tag,[]) then
  begin
    memSave.Edit;
    memSave.FieldByName('TrainingGuide').Clear;
    memSave.Post;
    FInEditMode := True;
  end
  else
  begin
    memSave.Insert;
    memSave.FieldByName('SOPID').Asinteger := pnl.Tag;
    memSave.FieldByName('TrainingGuide').Clear;
    memSave.Post;
    FInEditMode := True;
  end;
end;

procedure TfrmWFDocsSubmission.DelSOP(Sender: TObject);
var
  pnlName: String;
  pnl: TPanel;
begin
  pnlName := TButton(Sender).Name;
  pnlName := StringReplace(pnlName,'btnDel','pnl',[]);
  pnl := TPanel(FindComponent(pnlName));
  pnl.Caption := '';
  if memSave.Locate('SOPID',pnl.Tag,[]) then
  begin
    memSave.Edit;
    memSave.FieldByName('SOPDocument').Clear;
    memSave.Post;
    FInEditMode := True;
  end
  else
  begin
    memSave.Insert;
    memSave.FieldByName('SOPID').Asinteger := pnl.Tag;
    memSave.FieldByName('SOPDocument').Clear;
    memSave.Post;
    FInEditMode := True;
  end;
end;

function TfrmWFDocsSubmission.FileNameDate: String;
begin
  Result := FormatDateTime('mm-dd-yy " - " hhmm"."AM/PM',Now);
end;

procedure TfrmWFDocsSubmission.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmWFDocsSubmission.FormShow(Sender: TObject);
begin
  iNewCount := 0;
  cxPageControl1.ActivePageIndex := 0;
  cxPageControl1.HideTabs := True;
  qryDepartments.Close;
  qryDepartments.Open();

  FApprovalDocsPath := gasBinder.WorkFlowDocs;
  GetWorkFlows(FWorkFlowID);
end;

function TfrmWFDocsSubmission.GetSOPName(const aSOPID: integer): String;
begin
  Result := 'Not Name';
  qryGetSOPName.Close;
  qryGetSOPName.ParamByName('SOPID').AsInteger := aSOPID;
  qryGetSOPName.Open();
  if qryGetSOPName.RecordCount = 1 then
  begin
    Result := qryGetSOPName.FieldByName('SOPName').AsString;
  end;
  qryGetSOPName.Close;
end;

procedure TfrmWFDocsSubmission.GetWorkFlows(const aWorkFlowID: integer);
begin
  qryWorkFlow.Close;
  qryWorkFlow.ParamByName('WorkFlowID').AsInteger := aWorkFlowID;
  qryWorkFlow.Open();

  if qryWorkFlow.RecordCount = 1 then
  begin
    sbWorkFlow.Visible := True;
    edtWorkFlowName.Visible := True;
    edtWorkFlowName.Text := qryWorkFlow.FieldByName('WorkFlowName').AsString;
    qryWorkFlowSteps.Close;
    qryWorkFlowSteps.ParamByName('WorkFlowID').AsInteger := aWorkFlowID;
    qryWorkFlowSteps.Open();
    CreatePanels;
  end;
end;

procedure TfrmWFDocsSubmission.RemoveControls(aControl: TControl);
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

procedure TfrmWFDocsSubmission.SaveData;
begin
  memSave.First;
  while not memSave.eof do
  begin
    if (Length(memSave.FieldByName('SOPDocument').AsString) =  0) and
         (Length(memSave.FieldByName('TrainingGuide').AsString) = 0) then continue;
    updWorkFlow.ParamByName('SOPID').AsInteger := memSave.FieldByName('SOPID').AsInteger;
    updWorkFlow.ParamByName('SOPDoc').AsString := memSave.FieldByName('SOPDocument').AsString;
    updWorkFlow.ParamByName('GuideDoc').AsString := memSave.FieldByName('TrainingGuide').AsString;
    updWorkFlow.ParamByName('UserID').AsString := FUserID;
    updWorkFlow.Execute();
    memSave.Next;
  end;
  memSave.Close;
  memSave.Open;
end;

procedure TfrmWFDocsSubmission.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, FileCount, NameLen: Integer;
  S, sFileName, RenamedFile: string;
  ctrl: TWinControl;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    ctrl := FindVCLWindow(Mouse.CursorPos);
    sFileName := Trim(ExtractFileName(s));
    RenamedFile := GetSOPName(ctrl.Tag)+' - '+FileNameDate+TPath.GetExtension(sFileName);
    sFileName := RenamedFile;

    if ContainsText(ctrl.Name,'pnlSOPDoc') then
    begin
      (ctrl AS TPanel).Caption := sFileName;
      if memSave.Locate('SOPID',ctrl.Tag,[]) then
      begin
        memSave.Edit;
        memSave.FieldByName('SOPDocument').AsString := FApprovalDocsPath+'SOP Documents\'+sFileName;
        memSave.Post;
        FInEditMode := True;
      end
      else
      begin
        memSave.Insert;
        memSave.FieldByName('SOPID').Asinteger := ctrl.Tag;
        memSave.FieldByName('SOPDocument').AsString := FApprovalDocsPath+'SOP Documents\'+sFileName;
        memSave.Post;
        FInEditMode := True;
      end;
      if not(TDirectory.Exists(FApprovalDocsPath)) then TDirectory.CreateDirectory(FApprovalDocsPath);
      if not(FileExists(FApprovalDocsPath+'SOP Documents\'+sFileName)) then
        TFile.Copy(Trim(s),FApprovalDocsPath+'SOP Documents\'+sFileName,True);
    end
    else
    if ContainsText(ctrl.Name,'pnlGuideDoc') then
    begin
      (ctrl AS TPanel).Caption := sFileName;
      if memSave.Locate('SOPID',ctrl.Tag,[]) then
      begin
        memSave.Edit;
        memSave.FieldByName('TrainingGuide').AsString := FApprovalDocsPath+'Training Guide Documents\'+sFileName;
        memSave.Post;
        FInEditMode := True;
      end
      else
      begin
        memSave.Insert;
        memSave.FieldByName('SOPID').Asinteger := ctrl.Tag;
        memSave.FieldByName('TrainingGuide').AsString := FApprovalDocsPath+'Training Guide Documents\'+sFileName;
        memSave.Post;
        FInEditMode := True;
      end;

      if not(TDirectory.Exists(FApprovalDocsPath)) then TDirectory.CreateDirectory(FApprovalDocsPath);
      if not(FileExists(FApprovalDocsPath+'Training Guide Documents\'+sFileName)) then
        TFile.Copy(Trim(s),FApprovalDocsPath+'Training Guide Documents\'+sFileName,True);
    end;
  end;
  DragFinish(hDrop);
end;

end.
