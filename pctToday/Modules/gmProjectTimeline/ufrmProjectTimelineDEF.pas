                                                                  unit ufrmProjectTimelineDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCurrencyEdit;

type
  TfrmProjectTimelineDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsTimeline: TDataSource;
    ToolButton1: TToolButton;
    pnlProjectTimeline: TJvCaptionPanel;
    qryTimeline: TFDQuery;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    qryProjectInfoID: TFDAutoIncField;
    qryProjectInfoBuilderID: TIntegerField;
    qryProjectInfoName: TWideStringField;
    qryProjectInfoProjectName: TStringField;
    qryProjectInfoProjectType: TStringField;
    Label1: TLabel;
    edtName: TcxDBTextEdit;
    Label2: TLabel;
    edtProjectName: TcxDBTextEdit;
    Label3: TLabel;
    edtProjectType: TcxDBTextEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    tvTimeline: TcxGridDBTableView;
    lvTimeline: TcxGridLevel;
    grdTimeline: TcxGrid;
    tvTimelineProductLineID: TcxGridDBColumn;
    tvTimelineProductLine: TcxGridDBColumn;
    tvTimelineTimelineID: TcxGridDBColumn;
    tvTimelineProjectID: TcxGridDBColumn;
    tvTimelineMaterialDelivery: TcxGridDBColumn;
    tvTimelineInstallStart: TcxGridDBColumn;
    tvTimelineInstallComplete: TcxGridDBColumn;
    updTimeline: TFDCommand;
    tvTimelineMaterialReceived: TcxGridDBColumn;
    updJobScheduleProjectID: TFDStoredProc;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure tvTimelineProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelineEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FProjectID: integer;
    FUserID: String;
    procedure SetUserID(const Value: String);
    procedure GetTimeline(const aProjectID: integer);
    procedure SaveTimeline;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProjectTimelineDEF: TfrmProjectTimelineDEF;

implementation

uses udmProjectTimeline, ugasBinder, ufrmUpdating;

{$R *.dfm}

procedure TfrmProjectTimelineDEF.acCancelExecute(Sender: TObject);
begin
  if qryTimeline.State in [dsEdit, dsInsert] then qryTimeline.Post;
  if qryTimeline.ChangeCount > 0 then qryTimeline.CancelUpdates;
  GetTimeline(FProjectID);
end;

procedure TfrmProjectTimelineDEF.acSaveExecute(Sender: TObject);
begin
  if qryTimeline.State in [dsEdit, dsInsert] then qryTimeline.Post;
  if qryTimeline.ChangeCount > 0 then SaveTimeline;
  GetTimeline(FProjectID);
end;

procedure TfrmProjectTimelineDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    qryTimeline.Active and
      ((qryTimeline.State in [dsEdit, dsInsert]) or (qryTimeline.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectTimelineDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if qryTimeline.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      qryTimeline.Post;
      if qryTimeline.ChangeCount > 0 then SaveTimeline;
    end
    else
      qryTimeline.Cancel;
  end;
end;

procedure TfrmProjectTimelineDEF.FormShow(Sender: TObject);
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open;
  GetTimeline(FProjectID);
end;

procedure TfrmProjectTimelineDEF.GetTimeline(const aProjectID: integer);
begin
  qryTimeline.Close;
  qryTimeline.ParamByName('ProjectID').Value := aProjectID;
  qryTimeline.Open;
end;

procedure TfrmProjectTimelineDEF.SaveTimeline;
var
  frmUpdating: TfrmUpdating;
begin
  qryTimeline.DisableControls;
  qryTimeline.First;
  while not qryTimeline.eof do
  begin
    updTimeline.ParamByName('ProjectID').AsInteger := qryTimeline.FieldByName('ProjectID').AsInteger;
    updTimeline.ParamByName('ProductLineID').AsInteger := qryTimeline.FieldByName('ProductLineID').AsInteger;
    updTimeline.ParamByName('MaterialReceived').AsInteger := qryTimeline.FieldByName('MaterialReceived').AsInteger;
    updTimeline.ParamByName('MaterialDelivery').AsInteger := qryTimeline.FieldByName('MaterialDelivery').AsInteger;
    updTimeline.ParamByName('InstallStart').AsInteger := qryTimeline.FieldByName('InstallStart').AsInteger;
    updTimeline.ParamByName('InstallComplete').AsInteger := qryTimeline.FieldByName('InstallComplete').AsInteger;
    updTimeline.Execute();
    qryTimeline.Next;
  end;
  qryTimeline.First;
  qryTimeline.EnableControls;

  frmUpdating := TfrmUpdating.Create(Application);
  frmUpdating.Show;
  frmUpdating.Update;

  dmProjectTimeline.updJobSchedule.execProc;
  updJobScheduleProjectID.Params[1].AsInteger := FProjectID;
  updJobScheduleProjectID.ExecProc;

  frmUpdating.Hide;
  frmUpdating.Free;
end;

procedure TfrmProjectTimelineDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmProjectTimelineDEF.tvTimelineEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvTimelineMaterialReceived) or
      (AItem = tvTimelineMaterialDelivery) or
       (AItem = tvTimelineInstallStart) or
        (AItem = tvTimelineInstallComplete) then
    AAllow := True;
end;

procedure TfrmProjectTimelineDEF.tvTimelineProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.
