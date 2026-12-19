unit ufrmDocumentApproval;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, cxCalendar, cxTextEdit, cxImageComboBox, cxHyperLinkEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxDataUtils,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, System.Actions, Vcl.ActnList, Vcl.StdCtrls,
  PCTExpandAll, PCTCollapseAll, PCTRefreshButton, PCTResetGrid, ShellApi,
  System.StrUtils, cxContainer, cxMemo, cxEditRepositoryItems, cxDropDownEdit,
  System.UITypes, dxUIAClasses;

type
  TfrmDocumentApproval = class(TForm)
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvApproval: TcxGridDBTableView;
    lvApproval: TcxGridLevel;
    grdApproval: TcxGrid;
    qryApproval: TFDQuery;
    dsApproval: TDataSource;
    tvApprovalSOPID: TcxGridDBColumn;
    tvApprovalSubmissionDate: TcxGridDBColumn;
    tvApprovalSubmissionBy: TcxGridDBColumn;
    tvApprovalApprovalDate: TcxGridDBColumn;
    tvApprovalApprovalBy: TcxGridDBColumn;
    tvApprovalPublishedDate: TcxGridDBColumn;
    tvApprovalPublishedBy: TcxGridDBColumn;
    tvApprovalDepartment: TcxGridDBColumn;
    tvApprovalStepName: TcxGridDBColumn;
    tvApprovalWorkFlowName: TcxGridDBColumn;
    tvApprovalApprovalType: TcxGridDBColumn;
    tvApprovalWorkFlowStepID: TcxGridDBColumn;
    tvApprovalWorkFlowID: TcxGridDBColumn;
    tvApprovalSOPName: TcxGridDBColumn;
    tvApprovalDocument: TcxGridDBColumn;
    updApprovedPublished: TFDCommand;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvApprovalDiscontinuedDate: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnResetGrid: TPCTResetGrid;
    btnRefreshGrid: TPCTRefreshButton;
    tvApprovalDataPublishedDate: TcxGridDBColumn;
    tvApprovalUniqueID: TcxGridDBColumn;
    tvApprovalChanged: TcxGridDBColumn;
    tvApprovalApprovalID: TcxGridDBColumn;
    qryApprovalUniqueID: TStringField;
    qryApprovalApprovalID: TIntegerField;
    qryApprovalSOPID: TIntegerField;
    qryApprovalSubmissionDate: TSQLTimeStampField;
    qryApprovalSubmissionBy: TStringField;
    qryApprovalDeniedDate: TSQLTimeStampField;
    qryApprovalDeniedBy: TStringField;
    qryApprovalPublishedDate: TSQLTimeStampField;
    qryApprovalPublishedBy: TStringField;
    qryApprovalDepartment: TStringField;
    qryApprovalStepName: TStringField;
    qryApprovalWorkFlowName: TStringField;
    qryApprovalDiscontinuedDate: TSQLTimeStampField;
    qryApprovalApprovalType: TStringField;
    qryApprovalWorkFlowStepID: TIntegerField;
    qryApprovalWorkFlowID: TIntegerField;
    qryApprovalSOPName: TStringField;
    qryApprovalDocument: TStringField;
    qryApprovalChanged: TBooleanField;
    qryApprovalPublishedDenied: TStringField;
    tvApprovalPublishedDenied: TcxGridDBColumn;
    procedure tvApprovalCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvApprovalEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvApprovalDocumentPropertiesStartClick(Sender: TObject);
    procedure qryApprovalCalcFields(DataSet: TDataSet);
    procedure qryApprovalBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FUserID: String;
    FChanged: Boolean;
    procedure UpdateApprovalPublished;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmDocumentApproval: TfrmDocumentApproval;

implementation

{$R *.dfm}

uses udmWorkFlows, uGridOperations;

procedure TfrmDocumentApproval.acCancelExecute(Sender: TObject);
begin
  if qryApproval.State in [dsEdit] then qryApproval.Post;
  qryApproval.CancelUpdates;
end;

procedure TfrmDocumentApproval.acSaveExecute(Sender: TObject);
begin
  if qryApproval.State in [dsEdit] then qryApproval.Post;
  UpdateApprovalPublished;
  qryApproval.Close;
  qryapproval.Open();
  tvApproval.DataController.Groups.FullExpand;
  FChanged := False;
  MessageDlg('SOP/Training Guides have been Published/Denied.', mtConfirmation, [mbOK], 0);
end;

procedure TfrmDocumentApproval.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    qryApproval.Active and ((qryApproval.State in [dsInsert, dsEdit]) or (qryApproval.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmDocumentApproval.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if FChanged then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      UpdateApprovalPublished;
    end;
  end;
end;

procedure TfrmDocumentApproval.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmDocumentApproval.FormShow(Sender: TObject);
begin
  FChanged := False;
  tvApproval.DataController.Filter.BeginUpdate;
  try
    tvApproval.DataController.Filter.Root.Clear;
    tvApproval.DataController.Filter.Root.AddItem(tvApprovalPublishedDenied, foEqual, NULL ,'blank');
  finally
    tvApproval.DataController.Filter.Active := True;
    tvApproval.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvApproval);

  qryApproval.Close;
  qryapproval.Open();
  tvApproval.DataController.Groups.FullExpand;
end;

procedure TfrmDocumentApproval.qryApprovalBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('PublishedDenied').AsString = 'Published' then
  begin
    DataSet.FieldByName('PublishedDate').AsDateTime := Now;
    DataSet.FieldByName('PublishedBy').AsString := FUserID;
  end
  else
  if DataSet.FieldByName('PublishedDenied').AsString = 'Denied' then
  begin
    DataSet.FieldByName('DeniedDate').AsDateTime := Now;
    DataSet.FieldByName('DeniedBy').AsString := FUserID;
  end
  else
  if Length(DataSet.FieldByName('PublishedDenied').AsString) = 0 then
  begin
    DataSet.FieldByName('PublishedDate').Clear;
    DataSet.FieldByName('PublishedBy').Clear;
    DataSet.FieldByName('DeniedDate').Clear;
    DataSet.FieldByName('DeniedBy').Clear;
  end;
  DataSet.FieldByName('Changed').AsBoolean := True;
  FChanged := True;
end;

procedure TfrmDocumentApproval.qryApprovalCalcFields(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('PublishedDate').IsNull) then
    DataSet.FieldByName('PublishedDenied').AsString := 'Published';

  if not(DataSet.FieldByName('DeniedDate').IsNull) then
    DataSet.FieldByName('PublishedDenied').AsString := 'Denied';
end;

procedure TfrmDocumentApproval.tvApprovalCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmDocumentApproval.tvApprovalDocumentPropertiesStartClick(
  Sender: TObject);
var
  iRecordID : Integer;
  sFileName : String;
begin
  inherited;
  iRecordID := tvApproval.Controller.SelectedRecords[0].RecordIndex;
  sFileName := VarToStr(tvApproval.DataController.GetValue(iRecordID, tvApprovalDocument.Index));
  if (Length(sFileName) > 0) then
  begin
    ShellExecute(Handle, PChar('open'), PChar(sFileName),nil,nil,0);
  end;
end;

procedure TfrmDocumentApproval.tvApprovalEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvApprovalPublishedDenied) or (AItem = tvApprovalDocument) then AAllow := True;
end;

procedure TfrmDocumentApproval.UpdateApprovalPublished;
begin
  qryApproval.DisableControls;
  qryApproval.Filter := 'Changed = True';
  qryApproval.Filtered := True;

  while not qryApproval.eof do
  begin
    updApprovedPublished.ParamByName('ApprovalID').AsInteger := qryApproval.FieldByName('ApprovalID').AsInteger;
    updApprovedPublished.ParamByName('PublishedDenied').AsString := qryApproval.FieldByName('PublishedDenied').AsString;
    updApprovedPublished.ParamByName('IsTraining').AsBoolean := ContainsText(qryApproval.FieldByName('ApprovalType').AsString,'Training');
    updApprovedPublished.ParamByName('UserID').AsString := FUserID;
    updApprovedPublished.Execute();

    qryApproval.Next;
  end;
  qryApproval.Filtered := False;
  qryApproval.EnableControls;
end;

end.
