unit ufrmAmendmentDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxMemo, cxTextEdit, cxCurrencyEdit, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ToolWin, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll, cxDBLookupComboBox,
  System.UITypes, dxUIAClasses;

type
  TfrmAmendmentDEF = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    alAmendment: TActionList;
    acSaveAmendment: TAction;
    acCancelAmendment: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    Label1: TLabel;
    datAmendment: TFDQuery;
    dsAmendment: TDataSource;
    edtVersion: TcxDBCurrencyEdit;
    mNotes: TcxDBMemo;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    cmdAdd: TFDCommand;
    qryVersionExists: TFDQuery;
    Label5: TLabel;
    edtBidRevision: TcxDBTextEdit;
    Label6: TLabel;
    edtReleasePhase: TcxDBTextEdit;
    qryNextVersion: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure alAmendmentUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveAmendmentExecute(Sender: TObject);
    procedure acCancelAmendmentExecute(Sender: TObject);
    procedure datAmendmentNewRecord(DataSet: TDataSet);
    procedure tvPlansAmendmentsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datAmendmentAfterPost(DataSet: TDataSet);
    procedure datAmendmentBeforePost(DataSet: TDataSet);
  private
    FProjectID: integer;
    FAmendmentID: integer;
    FUserID: String;
    function VersionAlreadyExists(const aProjectID, aVersion: integer): boolean;
    function GetNextVersion(const aProjectID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property AmendmentID: integer read FAmendmentID write FAmendmentID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmAmendmentDEF: TfrmAmendmentDEF;

implementation

{$R *.dfm}

uses udmProjectTimeline;

procedure TfrmAmendmentDEF.acCancelAmendmentExecute(Sender: TObject);
begin
  datAmendment.Cancel;
end;

procedure TfrmAmendmentDEF.acSaveAmendmentExecute(Sender: TObject);
begin
  if datAmendment.State in [dsEdit, dsInsert] then datAmendment.Post;
end;

procedure TfrmAmendmentDEF.alAmendmentUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSaveAmendment.Enabled := datAmendment.Active and (datAmendment.State in [dsEdit, dsinsert]);
  acCancelAmendment.Enabled := acSaveAmendment.Enabled;
end;

procedure TfrmAmendmentDEF.datAmendmentAfterPost(DataSet: TDataSet);
begin
  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('AmendmentID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdAdd.Execute();
end;

procedure TfrmAmendmentDEF.datAmendmentBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsInsert] then
  begin
    if VersionAlreadyExists(DataSet.FieldByName('ProjectID').AsInteger, DataSet.FieldByName('Version').AsInteger) then
    begin
      MessageDlg('This Version already exists.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmAmendmentDEF.datAmendmentNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('Version').AsInteger := GetNextVersion(FProjectID);
end;

procedure TfrmAmendmentDEF.FormShow(Sender: TObject);
begin
  datAmendment.Close;
  datAmendment.ParamByName('ProjectID').AsInteger := FProjectID;
  datAmendment.ParamByName('AmendmentID').AsInteger := FAmendmentID;
  datAmendment.Open();
end;

function TfrmAmendmentDEF.GetNextVersion(const aProjectID: integer): integer;
begin
  Result := -1;
  qryNextVersion.Close;
  qryNextVersion.ParamByName('ProjectID').AsInteger := aProjectID;
  qryNextVersion.Open();
  if qryNextVersion.RecordCount = 1 then
  begin
    Result := qryNextVersion.FieldByName('MaxVersion').AsInteger +1;
  end;
  qryNextVersion.Close;
end;

procedure TfrmAmendmentDEF.tvPlansAmendmentsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

function TfrmAmendmentDEF.VersionAlreadyExists(const aProjectID,
  aVersion: integer): boolean;
begin
  Result := False;
  qryVersionExists.Close;
  qryVersionExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryVersionExists.ParamByName('Version').AsInteger := aVersion;
  qryVersionExists.Open();
  if qryVersionExists.RecordCount = 1 then
  begin
    Result := qryVersionExists.FieldByName('AmendmentCount').AsInteger > 0;
  end;
  qryVersionExists.Close;
end;

end.
