unit ufrmCustomFinishesDEF2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ToolWin,
  Data.DB, Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxTextEdit, cxMemo, Vcl.StdCtrls, Vcl.Buttons, cxCalendar,
  cxCurrencyEdit, Vcl.DBCtrls, cxCheckBox, System.Actions, Vcl.ActnList,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, System.UITypes, dxUIAClasses;

type
  TfrmCustomFinishesDEF2 = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TToolButton;
    ToolButton3: TToolButton;
    btnAdmin: TToolButton;
    pnlFinishInfo: TJvCaptionPanel;
    datCCMain: TADODataSet;
    dsCCMain: TDataSource;
    pnlFollowUp: TJvCaptionPanel;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label9: TLabel;
    Label34: TLabel;
    edColorDescription: TcxDBMemo;
    lcWoodTypeNew: TcxDBLookupComboBox;
    cbFinishType: TcxDBComboBox;
    cbSheen: TcxDBComboBox;
    cbFinishCategory: TcxDBComboBox;
    GroupBox2: TGroupBox;
    Label38: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    dbPrelimApproved: TcxDBDateEdit;
    cbSampleDescription: TcxDBComboBox;
    dbMfgSprayOutBoard: TcxDBDateEdit;
    rgSpecialProcess: TDBRadioGroup;
    edCCNum: TcxDBCurrencyEdit;
    lblApproval: TLabel;
    dbApproval: TcxDBDateEdit;
    gbDistressing: TGroupBox;
    cbDistressingWH: TcxDBCheckBox;
    cbDistressingGouge: TcxDBCheckBox;
    cbDistressingDent: TcxDBCheckBox;
    cbDistressingRub: TcxDBCheckBox;
    cbDistressingKO: TcxDBCheckBox;
    cbDistressingCracks: TcxDBCheckBox;
    cbDistressingHoned: TcxDBCheckBox;
    cbDistressingWB: TcxDBCheckBox;
    gbGlazingColor: TDBRadioGroup;
    gbGlazingType: TDBRadioGroup;
    dsWoodType: TDataSource;
    qryWoodType: TADODataSet;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsLoggedInDate: TcxGridDBColumn;
    tvFollowUpLoggedInBy: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsNextFollowUp: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    datFollowUp: TADODataSet;
    dsFollowUp: TDataSource;
    Label4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure btnAdminClick(Sender: TObject);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    FCCID: integer;
    FUserID: string;
    procedure SetCCID(const Value: integer);
    procedure SetUserID(const Value: string);
  public
    { Public declarations }
    property CCID: integer read FCCID write SetCCID;
    property UserID: string read FUserID write SetUserID;
  end;

var
  frmCustomFinishesDEF2: TfrmCustomFinishesDEF2;

implementation

{$R *.dfm}

uses udmCustomFinishes, ufrmCustomFinishesImages;

procedure TfrmCustomFinishesDEF2.acCancelExecute(Sender: TObject);
begin
  datCCMain.Cancel;
  datFollowUp.Cancel;
end;

procedure TfrmCustomFinishesDEF2.acSaveExecute(Sender: TObject);
begin
  if datCCMain.State in [dsInsert, dsEdit] then datCCMain.Post;
  if datFollowUp.State in [dsInsert, dsEdit] then datFollowUp.Post;
end;

procedure TfrmCustomFinishesDEF2.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCCMain.Active and (datCCMain.State in [dsInsert, dsEdit])) or
     (datFollowUp.Active and (datFollowUp.State in [dsInsert, dsEdit]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCustomFinishesDEF2.btnAdminClick(Sender: TObject);
begin
  if btnAdmin.Down = True then
  begin
    pnlFinishInfo.CaptionColor := clActiveCaption;
    pnlFinishInfo.CaptionColor := clActiveCaption;

    pnlFinishInfo.Enabled := True;
    edCCNum.Enabled := True;
  end;
end;

procedure TfrmCustomFinishesDEF2.datFollowUpBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('NextFollowUp').IsNull then
  begin
    MessageDlg('Please enter a Next FollowUp Date', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCustomFinishesDEF2.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('CCID').AsInteger := FCCID;
end;

procedure TfrmCustomFinishesDEF2.FormShow(Sender: TObject);
begin
  qryWoodType.Close;
  qryWoodType.Open;

  datCCMain.Close;
  datCCMain.Parameters.ParamByName('CCID').Value := FCCID;
  datCCMain.Open;

//  datFollowUp.Close;
//  datFollowUp.Parameters.ParamByName('CCID').Value := FCCID;
//  datFollowUp.Open;

  if FCCID = -1 then
  begin
    datCCMain.Insert;
    edColorDescription.SetFocus;
  end;

  if edCCNum.Text <> '' then edCCNum.Enabled := False;
end;

procedure TfrmCustomFinishesDEF2.SetCCID(const Value: integer);
begin
  FCCID := Value;
end;

procedure TfrmCustomFinishesDEF2.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

procedure TfrmCustomFinishesDEF2.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmCustomFinishesDEF2.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmCustomFinishesDEF2.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomFinishesDEF2.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  begin
    if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
         (AItem <> tvFollowUpsLoggedInDate) and
          (AItem <> tvFollowUpLoggedInBy)) then
      AAllow := True
    else
      AAllow := False;
  end;
end;

procedure TfrmCustomFinishesDEF2.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

end.
