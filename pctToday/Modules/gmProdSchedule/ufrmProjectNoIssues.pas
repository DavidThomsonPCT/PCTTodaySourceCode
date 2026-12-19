unit ufrmProjectNoIssues;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, cxClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxCheckBox, cxCalendar,
  FireDAC.Comp.Client, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid,
  FireDAC.Comp.DataSet, System.Actions, Vcl.ActnList, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxContainer, cxDBEdit, cxLabel, Vcl.ActnMan,
  Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls, System.UITypes;

type
  TfrmProjectNoIssues = class(TForm)
    datProjectNoIssues: TFDQuery;
    dsProjectNoIssues: TDataSource;
    updProjectNoIssues: TFDCommand;
    JvCaptionPanel1: TJvCaptionPanel;
    grdProjectNoIssues: TcxGrid;
    tvProjectNoIssues: TcxGridDBTableView;
    tvProjectNoIssuesID: TcxGridDBColumn;
    tvProjectNoIssuesProjectID: TcxGridDBColumn;
    tvProjectNoIssuesBuilder: TcxGridDBColumn;
    tvProjectNoIssuesProjectName: TcxGridDBColumn;
    tvProjectNoIssuesDescription: TcxGridDBColumn;
    tvProjectNoIssuesLoggedDate: TcxGridDBColumn;
    tvProjectNoIssuesLoggedBy: TcxGridDBColumn;
    lvProjectNoIssues: TcxGridLevel;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    edtBuilder: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtProgramName: TcxDBTextEdit;
    datProjectNoIssuesNoIssueID: TFDAutoIncField;
    datProjectNoIssuesDescription: TStringField;
    datProjectNoIssuesProjectID: TIntegerField;
    datProjectNoIssuesProjectName: TStringField;
    datProjectNoIssuesProgramName: TStringField;
    datProjectNoIssuesBuilder: TWideStringField;
    datProjectNoIssuesLoggedBy: TStringField;
    datProjectNoIssuesLoggedDate: TSQLTimeStampField;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acCancel: TAction;
    acSave: TAction;
    tvProjectNoIssuesSelected: TcxGridDBColumn;
    tvProjectNoIssuesProgramName: TcxGridDBColumn;
    datProjectNoIssuesSelected: TBooleanField;
    procedure FormShow(Sender: TObject);
    procedure tvProjectNoIssuesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datProjectNoIssuesAfterOpen(DataSet: TDataSet);
    procedure datProjectNoIssuesBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProjectID: integer;
    FUserID: string;
    procedure GetData;
    procedure SaveData;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmProjectNoIssues: TfrmProjectNoIssues;

implementation

{$R *.dfm}

uses udmProjectTimeline;

procedure TfrmProjectNoIssues.acCancelExecute(Sender: TObject);
begin
  datProjectNoIssues.Cancel;
  datProjectNoIssues.CancelUpdates;
  GetData;
end;

procedure TfrmProjectNoIssues.acSaveExecute(Sender: TObject);
begin
  SaveData;
  GetData;
end;

procedure TfrmProjectNoIssues.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datProjectNoIssues.Active and ((datProjectNoIssues.State in dsEditModes) or (datProjectNoIssues.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectNoIssues.datProjectNoIssuesAfterOpen(
  DataSet: TDataSet);
begin
//  Dataset.DisableControls;
//  DataSet.First;
//  while not DataSet.eof do
//  begin
//    DataSet.Edit;
//    DataSet.FieldByName('CalcSelected').AsBoolean := DataSet.FieldByName('Selected').AsBoolean;
//    DataSet.Post;
//    DataSet.Next;
//  end;
//  DataSet.First;
//  Dataset.EnableControls;
end;

procedure TfrmProjectNoIssues.datProjectNoIssuesBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('Selected').AsBoolean then
  begin
    DataSet.FieldByName('LoggedBy').AsString := FUserID;
    DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  end
  else
  begin
    DataSet.FieldByName('LoggedBy').Clear;
    DataSet.FieldByName('LoggedDate').Clear;
  end;
end;

procedure TfrmProjectNoIssues.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProjectNoIssues.State in dsEditModes then datProjectNoIssues.Post;

  if datProjectNoIssues.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveData
  else
    datProjectNoIssues.CancelUpdates;
  end;
end;

procedure TfrmProjectNoIssues.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmProjectNoIssues.GetData;
begin
  datProjectNoIssues.Close;
  datProjectNoIssues.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectNoIssues.Open();
  tvProjectNoIssues.DataController.Groups.FullExpand;
end;

procedure TfrmProjectNoIssues.SaveData;
begin
  Screen.Cursor := crSQLWait;
  if datProjectNoIssues.State in dsEditModes then datProjectNoIssues.Post;
  datProjectNoIssues.DisableControls;
  datProjectNoIssues.First;
  while not datProjectNoIssues.eof do
  begin
    updProjectNoIssues.ParamByName('ProjectID').AsInteger := datProjectNoIssues.FieldByName('ProjectID').AsInteger;
    updProjectNoIssues.ParamByName('NoIssueID').AsInteger := datProjectNoIssues.FieldByName('NoIssueID').AsInteger;
    updProjectNoIssues.ParamByName('LoggedBy').AsString := datProjectNoIssues.FieldByName('LoggedBy').AsString;
    updProjectNoIssues.ParamByName('LoggedDate').AsDateTime := datProjectNoIssues.FieldByName('LoggedDate').AsDateTime;
    updProjectNoIssues.ParamByName('Selected').AsBoolean := datProjectNoIssues.FieldByName('Selected').AsBoolean;
    updProjectNoIssues.Execute();
    datProjectNoIssues.Next;
  end;
  datProjectNoIssues.First;
  datProjectNoIssues.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectNoIssues.tvProjectNoIssuesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow:= False;
  if AItem = tvProjectNoIssuesSelected then AAllow := True;
end;

end.
