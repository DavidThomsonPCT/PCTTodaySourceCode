unit ufrmUpdateFollowups;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ComCtrls, ToolWin, ExtCtrls,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxCheckBox, cxTextEdit, cxMemo, cxCalendar, cxRichEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, MidasLib,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Data.Win.ADODB, Datasnap.DBClient, Datasnap.Provider,
  System.UITypes, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmUpdateFollowups = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnUpdate: TToolButton;
    ToolButton4: TToolButton;
    tvFollowUps: TcxGridDBTableView;
    lvFollowUps: TcxGridLevel;
    grdFollowUps: TcxGrid;
    tvFollowUpswonum: TcxGridDBColumn;
    tvFollowUpswodescription: TcxGridDBColumn;
    tvFollowUpsCheckbox: TcxGridDBColumn;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpswoNextFollowupDate: TcxGridDBColumn;
    tvFollowUpsjobnum: TcxGridDBColumn;
    tvFollowUpspart: TcxGridDBColumn;
    qryCurrentNext: TADODataSet;
    datWorkOrder: TADODataSet;
    dsWorkOrder: TDataSource;
    dspWorkOrder: TDataSetProvider;
    cdsWorkOrder: TClientDataSet;
    insChangeLog: TADOCommand;
    tvFollowUpsStage: TcxGridDBColumn;
    tvFollowUpsClass: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FWONum: integer;
    FJobNum: integer;
    FWOID: integer;
    procedure SetWoNum(const Value: integer);
    procedure SetJobNum(const Value: integer);
    procedure SetWOID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobNum: integer read FJobNum write SetJobNum;
    property WONum: integer read FWONum write SetWoNum;
    property WOID: integer read FWOID write SetWOID;
  end;

var
  frmUpdateFollowups: TfrmUpdateFollowups;

implementation

uses udmWorkorder, ufrmWorkorder, uGasBinder;

{$R *.dfm}

procedure TfrmUpdateFollowups.btnUpdateClick(Sender: TObject);
var
  sJobNumPart: String;
  iCount: integer;
begin
  if datWorkOrder.State in [dsInsert, dsEdit] then datWorkOrder.Post;

  Toolbar1.SetFocus;

  qryCurrentNext.Close;
  qryCurrentNext.Parameters.ParamByName('WONum').Value := FWONum;
  qryCurrentNext.Open;

  Screen.Cursor := crHourglass;
  iCount := 0;
  cdsWorkOrder.DisableControls;
  cdsWorkOrder.First;
  while not cdsWorkOrder.eof do
  begin
    if (cdsWorkOrder.FieldByName('UpdateFollowups').AsBoolean) then
    begin
      if Length(cdsWorkOrder.FieldByName('Part').AsString) > 0 then
        sJobNumPart :=
          cdsWorkOrder.FieldByName('JobNum').AsString+'-'+
            cdsWorkOrder.FieldByName('Part').AsString
      else
        sJobNumPart := cdsWorkOrder.FieldByName('JobNum').AsString;

        insChangeLog.Parameters.ParamByName('JobID').Value := sJobNumPart;
        insChangeLog.Parameters.ParamByName('LoginDate').Value := Now;
        insChangeLog.Parameters.ParamByName('LoginBy').Value := gasBinder.UserID;
        insChangeLog.Parameters.ParamByName('Contact').Value := qryCurrentNext.FieldByName('Contact').AsString;
        insChangeLog.Parameters.ParamByName('Comment').Value := qryCurrentNext.FieldByName('Comment').AsString;
        insChangeLog.Parameters.ParamByName('WODate').Value := qryCurrentNext.FieldByName('NewWorkOrderDate').AsDateTime;
        insChangeLog.Parameters.ParamByName('WONum').Value := cdsWorkOrder.FieldByName('WONum').AsString;
        insChangeLog.Parameters.ParamByName('WOID').Value := FWOID;
        insChangeLog.Parameters.ParamByName('ActionTaken').Value := qryCurrentNext.FieldByName('ActionTaken').AsString;
        insChangeLog.Execute;
//        sSQL :=
//          'INSERT into ChangeLog_Workorder ( '+
//          '  JobID, '+
//          '  LogInDate, '+
//          '  LoggedInBy, '+
//          '  Contact, '+
//          '  Comment, '+
//          '  NewWorkorderDate, '+
//          '  wonum, '+
//          '  woid, '+
//          '  ActionTaken ) '+
//          ' VALUES ('''+
//            sJobNumPart+''', '''+
//            DateToStr(Now)+''', '''+
//            gasBinder.UserID+''', '''+
//            qryCurrentNext.FieldByName('Contact').AsString+''','''+
//            QuotedSTr(qryCurrentNext.FieldByName('Comment').AsString)+''','''+
//            qryCurrentNext.FieldByName('NewWorkOrderDate').AsString+''', '''+
//            cdsWorkOrder.FieldByName('WONum').AsString+''', '''+
//            IntToStr(FWOID)+''', '''+
//            QuotedStr(qryCurrentNext.FieldByName('ActionTaken').AsString)+''' ) ';
//        dmWorkorder.ADOCommand1.CommandText := sSQL;
//        dmWorkorder.ADOCommand1.Execute;
        Inc(iCount);
    end;
    cdsWorkOrder.Next;
  end;
  cdsWorkOrder.First;
  cdsWorkOrder.EnableControls;
  qryCurrentNext.Close;

  Screen.Cursor := crDefault;
  if iCount > 0 then
    MessageDlg('Your Follow-up Information has been copied.', mtError, [mbOk], 0);

  cdsWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('JobNum').Value := FJobNum;
  cdsWorkOrder.Open;
end;

procedure TfrmUpdateFollowups.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  cdsWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('JobNum').Value := FJobNum;
  cdsWorkOrder.Open;
end;

procedure TfrmUpdateFollowups.SetJobNum(const Value: integer);
begin
  FJobNum := Value;
end;

procedure TfrmUpdateFollowups.SetWOID(const Value: integer);
begin
  FWOID := Value;
end;

procedure TfrmUpdateFollowups.SetWoNum(const Value: integer);
begin
  FWONum := Value;
end;

procedure TfrmUpdateFollowups.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvFollowupsCheckbox then AAllow := True;
end;

end.
