unit ufrmContractorLeadTime;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, Vcl.StdCtrls,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, cxClasses, cxGridLevel, cxGrid,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.AppEvnts, cxTextEdit,
  cxCalendar;

type
  TfrmContractorLeadTime = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datLeadTime: TADODataSet;
    dsLeadTime: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    datLeadTimeID: TAutoIncField;
    datLeadTimeRank: TIntegerField;
    datLeadTimeFinalizedFrom: TBCDField;
    datLeadTimeFinalizedTo: TBCDField;
    datLeadTimeLeadTimeFrom: TIntegerField;
    datLeadTimeLeadTimeTo: TIntegerField;
    lvLeadTime: TcxGridLevel;
    grdLeadTime: TcxGrid;
    btvLeadTime: TcxGridDBBandedTableView;
    btvLeadTimeID: TcxGridDBBandedColumn;
    btvLeadTimeRank: TcxGridDBBandedColumn;
    btvLeadTimeFinalizedFrom: TcxGridDBBandedColumn;
    btvLeadTimeFinalizedTo: TcxGridDBBandedColumn;
    btvLeadTimeLeadTimeFrom: TcxGridDBBandedColumn;
    btvLeadTimeLeadTimeTo: TcxGridDBBandedColumn;
    Label1: TLabel;
    updChanglog: TADOCommand;
    lvChangeLog: TcxGridLevel;
    qryChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    btvChangeLog: TcxGridDBBandedTableView;
    btvChangeLogID: TcxGridDBBandedColumn;
    btvChangeLogLeadTimeID: TcxGridDBBandedColumn;
    btvChangeLogRank: TcxGridDBBandedColumn;
    btvChangeLogFinalizedFrom: TcxGridDBBandedColumn;
    btvChangeLogFinalizedTo: TcxGridDBBandedColumn;
    btvChangeLogLeadTimeFrom: TcxGridDBBandedColumn;
    btvChangeLogLeadTimeTo: TcxGridDBBandedColumn;
    btvChangeLogLoggedBy: TcxGridDBBandedColumn;
    btvChangeLogLoggedDate: TcxGridDBBandedColumn;
    qryDupRank: TADODataSet;
    updContractorLeadTime: TADOCommand;
    cmdRanks: TADOCommand;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datLeadTimeAfterPost(DataSet: TDataSet);
    procedure btvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datLeadTimeBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    function IsDuplicateRank(const aRank: integer): boolean;
  public
    { Public declarations }
  end;

var
  frmContractorLeadTime: TfrmContractorLeadTime;

implementation

uses uGasBinder, udmContractorLeadTime;

{$R *.dfm}

procedure TfrmContractorLeadTime.acCancelExecute(Sender: TObject);
begin
  inherited;
  datLeadTime.Cancel;
end;

procedure TfrmContractorLeadTime.acNewExecute(Sender: TObject);
begin
  inherited;
  if datLeadTime.State in [dsEdit, dsInsert] then datLeadTime.Post;
  datLeadTime.Insert;
end;

procedure TfrmContractorLeadTime.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datLeadTime.State in [dsEdit, dsInsert] then datLeadTime.Post;
end;

procedure TfrmContractorLeadTime.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datLeadTime.Active and (datLeadTime.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmContractorLeadTime.btvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmContractorLeadTime.datLeadTimeAfterPost(DataSet: TDataSet);
begin
  inherited;
  updChanglog.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
  updChanglog.Parameters.ParamByName('RankID').Value := DataSet.FieldByName('ID').AsInteger;
  updChanglog.Parameters.ParamByName('Rank').Value := DataSet.FieldByName('Rank').AsInteger;
  updChanglog.Parameters.ParamByName('FinalFrom').Value := DataSet.FieldByName('FinalizedFrom').AsCurrency;
  updChanglog.Parameters.ParamByName('FinalTo').Value := DataSet.FieldByName('FinalizedTo').AsCurrency;
  updChanglog.Parameters.ParamByName('LeadFrom').Value := DataSet.FieldByName('LeadTimeFrom').AsCurrency;
  updChanglog.Parameters.ParamByName('LeadTo').Value := DataSet.FieldByName('LeadTimeTo').AsCurrency;
  updChanglog.Execute;

  qryChangeLog.Close;
  qryChangeLog.Open;
end;

procedure TfrmContractorLeadTime.datLeadTimeBeforePost(DataSet: TDataSet);
begin
  inherited;
//  if IsDuplicateRank(DataSet.FieldByName('Rank').AsInteger) then
//  begin
//    MessageDlg('The Rank# already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmContractorLeadTime.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datLeadTime.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datLeadTime.Post
    else
      datLeadTime.Cancel;
  end;
  updContractorLeadTime.Execute;
end;

procedure TfrmContractorLeadTime.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmContractorLeadTime.FormShow(Sender: TObject);
begin
  inherited;

  cmdRanks.Execute;

  datLeadTime.Close;
  datLeadTime.Open;

  qryChangeLog.Close;
  qryChangeLog.Open;
end;

function TfrmContractorLeadTime.IsDuplicateRank(const aRank: integer): boolean;
begin
  Result := True;
  qryDupRank.Close;
  qryDupRank.Parameters.ParamByName('Rank').Value := aRank;
  qryDupRank.Open;
  if qryDupRank.RecordCount = 1 then
  begin
    Result := qryDupRank.FieldByName('RankCount').AsInteger <> 0;
  end;
  qryDupRank.Close;
end;

end.


